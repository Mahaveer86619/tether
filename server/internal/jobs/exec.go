package jobs

import (
	"bytes"
	"context"
	"fmt"
	"os"
	"strings"
	"time"
)

// Short commands run for the hub without making a job: reading a file,
// a curl against localhost, a status check. Unlike a job this blocks until
// the command ends, captures stdout and stderr apart, and leaves nothing
// behind. See docs/architecture/jobs.md.

const (
	DefaultExecTimeout = 60 * time.Second
	// Per stream, per step. What is over it is dropped and flagged.
	DefaultExecBytes = 64 << 10
	// How long a killed process gets to actually go away.
	execReapGrace = 5 * time.Second
)

type ExecSpec struct {
	Cwd string
	// Run in order, each in its own shell.
	Steps []string
	// Keep going after a step fails; by default the rest are skipped.
	ContinueOnError bool
	// The whole run's limit, not each step's.
	Timeout time.Duration
	Stdin   string
	Env     map[string]string
	// Values from the project's sealed files; never written to disk.
	Secret   map[string]string
	MaxBytes int64
	Pipefail bool
}

type ExecStepResult struct {
	Command    string
	ExitCode   int
	Stdout     string
	Stderr     string
	Truncated  bool
	TimedOut   bool
	DurationMs int64
	Skipped    bool
	Err        string
}

type ExecResult struct {
	ExitCode   int
	Stdout     string
	Stderr     string
	Truncated  bool
	TimedOut   bool
	DurationMs int64
	Err        string
	Steps      []ExecStepResult
}

// Run carries out spec and returns once every step has ended, been skipped
// or been killed for passing the timeout. It never returns an error: a
// failure is part of the result.
func Run(ctx context.Context, spec ExecSpec) ExecResult {
	start := time.Now()
	res := ExecResult{}
	dir := expandPath(spec.Cwd)
	if strings.TrimSpace(spec.Cwd) == "" {
		dir, _ = os.UserHomeDir()
	}
	if st, err := os.Stat(dir); err != nil || !st.IsDir() {
		res.ExitCode, res.Err = -1, fmt.Sprintf("the folder %q does not exist on this device", dir)
		return res
	}
	steps := make([]string, 0, len(spec.Steps))
	for _, s := range spec.Steps {
		if strings.TrimSpace(s) != "" {
			steps = append(steps, s)
		}
	}
	if len(steps) == 0 {
		res.ExitCode, res.Err = -1, "nothing to run"
		return res
	}
	timeout := spec.Timeout
	if timeout <= 0 {
		timeout = DefaultExecTimeout
	}
	maxBytes := spec.MaxBytes
	if maxBytes <= 0 {
		maxBytes = DefaultExecBytes
	}
	env := os.Environ()
	for k, v := range spec.Env {
		env = append(env, k+"="+v)
	}
	for k, v := range spec.Secret {
		env = append(env, k+"="+v)
	}

	deadline := start.Add(timeout)
	var outs, errs []string
	failed := false
	for _, step := range steps {
		sr := ExecStepResult{Command: step}
		switch remain := time.Until(deadline); {
		case failed && !spec.ContinueOnError:
			sr.Skipped, sr.Err = true, "skipped: an earlier step failed"
		case remain <= 0:
			sr.Skipped, sr.TimedOut, sr.ExitCode = true, true, -1
			sr.Err = "skipped: the run had already passed its timeout"
			res.TimedOut = true
		default:
			runStep(ctx, &sr, dir, env, spec, min(remain, timeout), maxBytes)
		}
		if sr.Stdout != "" {
			outs = append(outs, sr.Stdout)
		}
		if sr.Stderr != "" {
			errs = append(errs, sr.Stderr)
		}
		res.Truncated = res.Truncated || sr.Truncated
		res.TimedOut = res.TimedOut || sr.TimedOut
		if sr.ExitCode != 0 && !sr.Skipped {
			failed = true
		}
		if failed && res.ExitCode == 0 {
			res.ExitCode = sr.ExitCode
		}
		res.Steps = append(res.Steps, sr)
	}
	last := res.Steps[len(res.Steps)-1]
	if !failed {
		res.ExitCode = last.ExitCode
	}
	for _, s := range res.Steps {
		if s.Err != "" && !s.Skipped {
			res.Err = s.Err
			break
		}
	}
	res.Stdout, res.Stderr = strings.Join(outs, "\n"), strings.Join(errs, "\n")
	res.DurationMs = time.Since(start).Milliseconds()
	return res
}

// runStep runs one command and fills sr. A step that outlasts timeout has
// its whole process group killed, which is said in the result.
func runStep(ctx context.Context, sr *ExecStepResult, dir string, env []string, spec ExecSpec, timeout time.Duration, maxBytes int64) {
	start := time.Now()
	defer func() { sr.DurationMs = time.Since(start).Milliseconds() }()

	cmd := shellCommand(ctx, sr.Command)
	if spec.Pipefail {
		cmd = pipefailCommand(ctx, sr.Command)
	}
	cmd.Dir, cmd.Env = dir, env
	out, errOut := &capped{limit: maxBytes}, &capped{limit: maxBytes}
	cmd.Stdout, cmd.Stderr = out, errOut
	if spec.Stdin != "" {
		cmd.Stdin = strings.NewReader(spec.Stdin)
	}
	g, err := startGroup(cmd)
	if err != nil {
		sr.ExitCode, sr.Err = -1, "could not start: "+err.Error()
		return
	}
	defer g.close()
	done := make(chan error, 1)
	go func() { done <- cmd.Wait() }()
	timer := time.NewTimer(timeout)
	defer timer.Stop()
	select {
	case werr := <-done:
		sr.ExitCode = -1
		if cmd.ProcessState != nil {
			sr.ExitCode = cmd.ProcessState.ExitCode()
		}
		if sr.ExitCode < 0 && werr != nil {
			sr.Err = werr.Error()
		}
		g.kill()
	case <-timer.C:
		g.kill()
		sr.TimedOut, sr.ExitCode = true, -1
		sr.Err = fmt.Sprintf("killed after %s: the command passed its timeout", timeout.Round(time.Millisecond))
		select {
		case <-done:
		case <-time.After(execReapGrace):
			sr.Err += "; some of its processes did not end"
		}
	}
	sr.Stdout, sr.Stderr = out.String(), errOut.String()
	sr.Truncated = out.over || errOut.over
}

// capped collects up to limit bytes and remembers that there were more.
// Each stream has its own, written by one goroutine.
type capped struct {
	b     bytes.Buffer
	limit int64
	over  bool
}

func (c *capped) Write(p []byte) (int, error) {
	switch room := c.limit - int64(c.b.Len()); {
	case room <= 0:
		c.over = true
	case int64(len(p)) > room:
		c.b.Write(p[:room])
		c.over = true
	default:
		c.b.Write(p)
	}
	return len(p), nil
}

func (c *capped) String() string {
	return strings.TrimRight(strings.ReplaceAll(c.b.String(), "\r\n", "\n"), "\n")
}

// ExpandPath resolves ~, $VAR and %VAR% in a path on this device, the same
// way a job's folder is resolved.
func ExpandPath(path string) string { return expandPath(path) }
