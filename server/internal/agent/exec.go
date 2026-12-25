package agent

import (
	"context"
	"os"
	"time"

	v1 "github.com/Mahaveer86619/tether/server/gen/tether/v1"
	"github.com/Mahaveer86619/tether/server/internal/jobs"
	"github.com/Mahaveer86619/tether/server/internal/nodefs"
)

// What the hub asks a device for without making a job: a short command, one
// file, or a page of a job's log. Each answers exactly one frame, echoing
// the command's id, so the hub's caller can block on it.

func (a *Agent) exec(c *v1.AgentCommand_Exec) {
	res := jobs.Run(context.Background(), jobs.ExecSpec{
		Cwd:             c.Cwd,
		Steps:           c.Steps,
		ContinueOnError: c.ContinueOnError,
		Timeout:         time.Duration(c.TimeoutSeconds) * time.Second,
		Stdin:           c.Stdin,
		Env:             c.Env,
		Secret:          c.SecretEnv,
		MaxBytes:        c.MaxBytes,
		Pipefail:        c.Pipefail,
	})
	out := &v1.ExecResult{Id: c.Id, ExitCode: int32(res.ExitCode), Stdout: res.Stdout, Stderr: res.Stderr,
		Truncated: res.Truncated, TimedOut: res.TimedOut, DurationMs: res.DurationMs, Error: res.Err}
	for _, s := range res.Steps {
		out.Steps = append(out.Steps, &v1.ExecStep{Command: s.Command, ExitCode: int32(s.ExitCode), Stdout: s.Stdout,
			Stderr: s.Stderr, Truncated: s.Truncated, TimedOut: s.TimedOut, DurationMs: s.DurationMs, Skipped: s.Skipped, Error: s.Err})
	}
	a.send(&v1.Frame{Body: &v1.Frame_ExecResult{ExecResult: out}})
}

func (a *Agent) fileOp(c *v1.AgentCommand_FileOp) {
	path := jobs.ExpandPath(c.Path)
	var res nodefs.Result
	switch c.Op {
	case "read":
		res = nodefs.Read(path, int(c.Offset), int(c.Limit), c.MaxBytes)
	case "write":
		res = nodefs.Write(path, c.Content, os.FileMode(c.Mode), c.Append)
	case "edit":
		res = nodefs.Edit(path, c.OldString, c.NewString, c.ReplaceAll)
	default:
		res = nodefs.Result{Path: path, Error: "unknown file operation " + c.Op}
	}
	a.send(&v1.Frame{Body: &v1.Frame_FileResult{FileResult: &v1.FileResult{
		Id: c.Id, Ok: res.OK, Error: res.Error, Content: res.Content, Truncated: res.Truncated,
		Size: res.Size, Lines: int32(res.Lines), FirstLine: int32(res.FirstLine),
		Replacements: int32(res.Replacements), Path: res.Path,
	}}})
}

func (a *Agent) jobLogPage(c *v1.AgentCommand_JobLogQuery) {
	page := jobs.LogPage{Err: "this device runs no jobs"}
	if a.jobs != nil {
		page = a.jobs.Page(c.Job, jobs.LogQuery{
			Head: int(c.Head), Tail: int(c.Tail), Offset: int(c.Offset), Limit: int(c.Limit),
			SinceOffset: c.SinceOffset, Match: c.Match, MaxBytes: c.MaxBytes,
		})
	}
	a.send(&v1.Frame{Body: &v1.Frame_JobLogPage{JobLogPage: &v1.JobLogPage{
		Id: c.Id, Lines: page.Lines, FirstLine: int32(page.FirstLine), TotalLines: int32(page.TotalLines),
		NextOffset: page.NextOffset, Truncated: page.Truncated, Matched: int32(page.Matched), Error: page.Err,
	}}})
}
