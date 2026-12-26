package hub

import (
	"fmt"
	"regexp"
	"strings"
	"time"

	"github.com/google/uuid"

	v1 "github.com/Mahaveer86619/tether/server/gen/tether/v1"
)

// The direct tools: run a command and get its output, read and write a
// file, wait for a condition on a device. Each is one call and leaves no
// job behind. start_job stays for work that outlives the call.

const (
	execMaxBytes     = 64 << 10
	execMaxBytesCap  = 256 << 10
	execDefaultSecs  = 60
	waitForDefault   = 300
	waitForInterval  = 5
	readFileMaxLines = 2000
)

var runTools = []mcpTool{
	{
		Name: "run",
		Description: "Run a short command on a device and get its output back in this one call: reading a file, grepping a log, curling a local port, checking git status, installing a package. " +
			"It blocks until the command ends, returns the exit code with stdout and stderr apart, and leaves no job behind — use it, not start_job, for anything that finishes on its own. " +
			"start_job is only for work that must outlive the call: a server, a long build, a training run. " +
			"Pass steps instead of command to run several commands in order: each one's exit code and output come back separately, and by default the rest are skipped once one fails, so a failure in the middle is never hidden. " +
			"Output over max_bytes per stream is dropped and truncated is set; a command that passes timeout_seconds is killed and timed_out is set. " +
			"Nothing survives the call: when the command ends, whatever it left running ends with it, so backgrounding something with & does not work here — use start_job for that. " +
			"To use a secret, name its file in secrets_from and its keys in env: the values are put in the command's environment and never appear in the result.",
		InputSchema: map[string]any{
			"type": "object",
			"properties": map[string]any{
				"node":              map[string]any{"type": "string", "description": "the machine, as list_nodes names it"},
				"command":           map[string]any{"type": "string", "description": "one command, run by the machine's shell"},
				"steps":             map[string]any{"type": "array", "items": map[string]any{"type": "string"}, "description": "several commands, run in order instead of command"},
				"cwd":               map[string]any{"type": "string", "description": "the folder to run in; the device user's home by default"},
				"timeout_seconds":   map[string]any{"type": "integer", "description": "kill it after this long (default 60, at most 900)"},
				"continue_on_error": map[string]any{"type": "boolean", "description": "keep running the later steps after one fails (default false)"},
				"pipefail":          map[string]any{"type": "boolean", "description": "a pipeline fails when any stage of it did (default true)"},
				"stdin":             map[string]any{"type": "string", "description": "text fed to the command's standard input"},
				"max_bytes":         map[string]any{"type": "integer", "description": "bytes kept per stream (default 65536, at most 262144)"},
				"secrets_from":      map[string]any{"type": "string", "description": "a sealed setup file of the project in cwd (e.g. .env) to take secrets from"},
				"env":               map[string]any{"type": "array", "items": map[string]any{"type": "string"}, "description": "which keys of secrets_from to put in the environment; all of them by default"},
			},
			"required": []string{"node"},
		},
		Example: `{"node":"desk","cwd":"/work/app","command":"cat config.json"}`,
		call:    (*Hub).mcpRun,
	},
	{
		Name: "wait_for",
		Description: "Wait until a command on a device succeeds, or its output matches, and return how it went. The hub does the checking, so never write a polling loop of your own: this is how to wait for work Tether did not start — an existing server, a build someone else kicked off, a port coming up, a file appearing. " +
			"It checks every interval_seconds until expect_exit_code (0 by default) or match is met. A timeout is a result, not an error: call it again to keep waiting. At most 900 seconds, like the other wait tools.",
		InputSchema: schema([]string{"node", "command"}, map[string]string{
			"node":             "string: the machine",
			"command":          "string: the check, run by the machine's shell; its exit code and output decide",
			"cwd":              "string: the folder to run it in",
			"expect_exit_code": "integer: the code that means done (default 0); ignored when match is given",
			"match":            "string: a regular expression; done when stdout or stderr matches it",
			"interval_seconds": "integer: how long between checks (default 5, at least 1)",
			"timeout_seconds":  "integer: give up after this long (default 300, at most 900)",
		}),
		Example: `{"node":"desk","cwd":"/work/app","command":"curl -fsS localhost:3000/health","timeout_seconds":600}`,
		call:    (*Hub).mcpWaitFor,
	},
	{
		Name: "read_file",
		Description: "Read a text file on a device in one call, without making a job or shelling out to cat. Returns the lines with the file's size and line count; offset and limit page through a long one, and truncated says when there is more. " +
			"A file the vault keeps secrets in (.env and the like) is refused: use run with secrets_from to use a secret without seeing it.",
		InputSchema: schema([]string{"node", "path"}, map[string]string{
			"node":   "string: the machine",
			"path":   "string: the file, absolute or with ~, $VAR or %VAR%",
			"offset": "integer: the first line to return (1-based, default 1)",
			"limit":  "integer: how many lines (default 2000)",
		}),
		Example: `{"node":"desk","path":"/work/app/package.json"}`,
		call:    (*Hub).mcpReadFile,
	},
	{
		Name: "write_file",
		Description: "Write a text file on a device in one call: content goes across as it is, so there is no heredoc to quote and nothing for a shell to mangle. Makes the parent folders it needs. Replaces the file unless append is true. " +
			"A file the vault keeps secrets in (.env and the like) is refused.",
		InputSchema: schema([]string{"node", "path", "content"}, map[string]string{
			"node":    "string: the machine",
			"path":    "string: the file, absolute or with ~, $VAR or %VAR%",
			"content": "string: the whole new content",
			"append":  "boolean: add to the end instead of replacing it",
			"mode":    "string: the file's octal mode, e.g. 755 (default 644)",
		}),
		Example: `{"node":"desk","path":"/work/app/NOTES.md","content":"# Notes\n\nWhat changed today.\n"}`,
		call:    (*Hub).mcpWriteFile,
	},
	{
		Name: "edit_file",
		Description: "Change part of a text file on a device: old_string is found exactly, whitespace included, and replaced by new_string. Use this instead of sed, which needs hand-escaping and fails quietly. " +
			"The match must be unique: if old_string appears more than once the edit is refused and says so, so include enough surrounding lines, or pass replace_all. read_file first and copy the text from it. " +
			"A file the vault keeps secrets in (.env and the like) is refused.",
		InputSchema: schema([]string{"node", "path", "old_string", "new_string"}, map[string]string{
			"node":        "string: the machine",
			"path":        "string: the file",
			"old_string":  "string: the text to find, exactly as read_file shows it",
			"new_string":  "string: what replaces it; empty deletes it",
			"replace_all": "boolean: replace every occurrence instead of refusing an ambiguous match",
		}),
		Example: `{"node":"desk","path":"/work/app/Dockerfile","old_string":"FROM node:18","new_string":"FROM node:22"}`,
		call:    (*Hub).mcpEditFile,
	},
	{
		Name: "delete_job",
		Description: "Forget a finished job: its record here and its log on the device go away. Use it to clear one-off jobs so job_status stays readable. A running job must be stopped first. " +
			"Short jobs that ended well are forgotten by themselves after a while, so this is for the rest.",
		InputSchema: schema([]string{"id"}, map[string]string{"id": "string: the job"}),
		Example:     `{"id":"a1b2c3"}`,
		call:        (*Hub).mcpDeleteJob,
	},
}

func (h *Hub) mcpRun(caller identity, args map[string]any) (string, error) {
	node := str(args, "node")
	if node == "" {
		return "", fmt.Errorf("run needs the machine; list_nodes shows them")
	}
	steps := stepList(args["steps"])
	if len(steps) == 0 {
		if cmd := str(args, "command"); cmd != "" {
			steps = []string{cmd}
		}
	}
	if len(steps) == 0 {
		return "", fmt.Errorf("run needs command, or steps as an array of commands")
	}
	timeout := time.Duration(min(num(args, "timeout_seconds", execDefaultSecs), mcpWaitMax)) * time.Second
	res, err := h.execOnNode(caller, node, str(args, "cwd"), steps, args, timeout)
	if err != nil {
		return "", opErr(err)
	}
	return execText(node, res, len(steps) > 1), nil
}

// stepList reads steps given as an array of commands, or one as text. It
// never splits a command: a shell line holds commas and spaces of its own.
func stepList(v any) []string {
	var out []string
	switch t := v.(type) {
	case string:
		if strings.TrimSpace(t) != "" {
			out = append(out, t)
		}
	case []any:
		for _, s := range t {
			if c, ok := s.(string); ok && strings.TrimSpace(c) != "" {
				out = append(out, c)
			}
		}
	}
	return out
}

// execText is what run returns: the result a model needs to decide, with
// every cut flagged.
func execText(node string, res *v1.ExecResult, perStep bool) string {
	var b strings.Builder
	fmt.Fprintf(&b, "exit_code: %d on %s after %dms", res.ExitCode, node, res.DurationMs)
	if res.TimedOut {
		b.WriteString("\ntimed_out: true — the command was killed; nothing after that ran")
	}
	if res.Truncated {
		b.WriteString("\ntruncated: true — output was cut at max_bytes; narrow it with grep, head or tail, or raise max_bytes")
	}
	if res.Error != "" {
		fmt.Fprintf(&b, "\nerror: %s", res.Error)
	}
	if perStep {
		for i, s := range res.Steps {
			fmt.Fprintf(&b, "\n\n--- step %d: %s\n", i+1, s.Command)
			// A skipped step never ran, so it has no exit code; printing 0
			// would read as success.
			if s.Skipped {
				b.WriteString("skipped: it did not run")
			} else {
				fmt.Fprintf(&b, "exit_code: %d", s.ExitCode)
			}
			if s.TimedOut {
				b.WriteString("\ntimed_out: true")
			}
			if s.Truncated {
				b.WriteString("\ntruncated: true")
			}
			if s.Error != "" {
				fmt.Fprintf(&b, "\nerror: %s", s.Error)
			}
			writeStream(&b, "stdout", s.Stdout)
			writeStream(&b, "stderr", s.Stderr)
		}
		return b.String()
	}
	writeStream(&b, "stdout", res.Stdout)
	writeStream(&b, "stderr", res.Stderr)
	if res.Stdout == "" && res.Stderr == "" && res.Error == "" {
		b.WriteString("\n(no output)")
	}
	return b.String()
}

func writeStream(b *strings.Builder, name, text string) {
	if text == "" {
		return
	}
	fmt.Fprintf(b, "\n\n%s:\n%s", name, text)
}

func (h *Hub) mcpWaitFor(caller identity, args map[string]any) (string, error) {
	node, cmd := str(args, "node"), str(args, "command")
	if node == "" || cmd == "" {
		return "", fmt.Errorf("wait_for needs the machine and the command that decides")
	}
	var re *regexp.Regexp
	if m := str(args, "match"); m != "" {
		r, err := regexp.Compile(m)
		if err != nil {
			return "", fmt.Errorf("match is not a regular expression: %w", err)
		}
		re = r
	}
	want := 0
	if n := optNum(args, "expect_exit_code"); n != nil {
		want = int(*n)
	}
	interval := time.Duration(max(num(args, "interval_seconds", waitForInterval), 1)) * time.Second
	timeout := time.Duration(min(num(args, "timeout_seconds", waitForDefault), mcpWaitMax)) * time.Second
	deadline := time.Now().Add(timeout)

	// Each check gets what is left, so one hanging command cannot outlast
	// the wait the caller asked for.
	attempts := 0
	var last *v1.ExecResult
	for {
		remain := time.Until(deadline)
		if remain <= 0 {
			break
		}
		res, err := h.execOnNode(caller, node, str(args, "cwd"), []string{cmd}, args, min(remain, interval+nodeAskSlack))
		if err != nil {
			return "", opErr(err)
		}
		attempts++
		last = res
		if re != nil && (re.MatchString(res.Stdout) || re.MatchString(res.Stderr)) || re == nil && int(res.ExitCode) == want {
			return waitForText(node, cmd, true, attempts, timeout, res), nil
		}
		if left := time.Until(deadline); left > 0 {
			time.Sleep(min(left, interval))
		}
	}
	return waitForText(node, cmd, false, attempts, timeout, last), nil
}

func waitForText(node, cmd string, matched bool, attempts int, timeout time.Duration, res *v1.ExecResult) string {
	var b strings.Builder
	fmt.Fprintf(&b, "matched: %t\nattempts: %d\ncommand: %s on %s\n", matched, attempts, cmd, node)
	if matched {
		b.WriteString("The condition was met.")
	} else {
		fmt.Fprintf(&b, "The wait ran out after %s; the condition was not met. Nothing was stopped. Call wait_for again to keep waiting.", timeout)
	}
	if res != nil {
		fmt.Fprintf(&b, "\n\nlast check: exit_code %d", res.ExitCode)
		if res.Truncated {
			b.WriteString(", truncated")
		}
		writeStream(&b, "stdout", res.Stdout)
		writeStream(&b, "stderr", res.Stderr)
	}
	return b.String()
}

func (h *Hub) mcpReadFile(caller identity, args map[string]any) (string, error) {
	res, err := h.fileOnNode(caller, args, &v1.AgentCommand_FileOp{
		Op: "read", Offset: int32(num(args, "offset", 0)), Limit: int32(min(num(args, "limit", readFileMaxLines), readFileMaxLines)),
	})
	if err != nil {
		return "", err
	}
	var b strings.Builder
	shown := countLines(res.Content)
	fmt.Fprintf(&b, "%s on %s: %d bytes, %d lines; showing %d from line %d", res.Path, str(args, "node"), res.Size, res.Lines, shown, res.FirstLine)
	if res.Truncated {
		fmt.Fprintf(&b, "\ntruncated: true — read on with offset %d", int(res.FirstLine)+shown)
	}
	fmt.Fprintf(&b, "\n\n%s", res.Content)
	return b.String(), nil
}

func countLines(s string) int {
	if s == "" {
		return 0
	}
	return strings.Count(s, "\n") + 1
}

func (h *Hub) mcpWriteFile(caller identity, args map[string]any) (string, error) {
	content, ok := args["content"].(string)
	if !ok {
		return "", fmt.Errorf("write_file needs content")
	}
	mode := uint32(0)
	if m := str(args, "mode"); m != "" {
		var parsed uint32
		if _, err := fmt.Sscanf(m, "%o", &parsed); err != nil {
			return "", fmt.Errorf("mode must be an octal number like 644")
		}
		mode = parsed
	}
	res, err := h.fileOnNode(caller, args, &v1.AgentCommand_FileOp{
		Op: "write", Content: content, Mode: mode, Append: args["append"] == true,
	})
	if err != nil {
		return "", err
	}
	verb := "Wrote"
	if args["append"] == true {
		verb = "Appended to"
	}
	return fmt.Sprintf("%s %s on %s: %d bytes, %d lines.", verb, res.Path, str(args, "node"), res.Size, res.Lines), nil
}

func (h *Hub) mcpEditFile(caller identity, args map[string]any) (string, error) {
	// Both sides go across untouched: str() trims, and a trimmed old_string
	// matches inside the line's own indentation, so the replacement lands
	// after it and the indent is doubled.
	oldString, _ := args["old_string"].(string)
	newString, _ := args["new_string"].(string)
	res, err := h.fileOnNode(caller, args, &v1.AgentCommand_FileOp{
		Op: "edit", OldString: oldString, NewString: newString, ReplaceAll: args["replace_all"] == true,
	})
	if err != nil {
		return "", err
	}
	return fmt.Sprintf("Edited %s on %s: %d replacement(s), %d bytes, %d lines.", res.Path, str(args, "node"), res.Replacements, res.Size, res.Lines), nil
}

// fileOnNode fills in the parts every file tool shares, refuses a secret
// file, and turns the node's answer into an error a model can act on.
func (h *Hub) fileOnNode(caller identity, args map[string]any, op *v1.AgentCommand_FileOp) (*v1.FileResult, error) {
	node, p := str(args, "node"), str(args, "path")
	switch {
	case node == "":
		return nil, fmt.Errorf("%s needs the machine; list_nodes shows them", op.Op+"_file")
	case p == "":
		return nil, fmt.Errorf("%s needs the path", op.Op+"_file")
	case secretFile(p):
		return nil, fmt.Errorf("%s holds secrets and is kept in the vault; read_file and edit_file never touch it. To use a value from it, pass secrets_from to run or start_job", p)
	}
	h.mu.Lock()
	allowed := h.can(caller, actRunJob, objNode, node)
	h.mu.Unlock()
	if !allowed {
		return nil, opErr(errForbidden)
	}
	op.Id, op.Path = uuid.NewString(), p
	v, aerr := h.askNode(node, op.Id, op, time.Minute)
	if aerr != nil {
		return nil, opErr(aerr)
	}
	res, ok := v.(*v1.FileResult)
	if !ok {
		return nil, fmt.Errorf("%s answered with something unexpected", node)
	}
	if !res.Ok {
		return nil, fmt.Errorf("%s", res.Error)
	}
	return res, nil
}

func (h *Hub) mcpDeleteJob(caller identity, args map[string]any) (string, error) {
	h.mu.Lock()
	defer h.mu.Unlock()
	id := str(args, "id")
	if !h.can(caller, actManage, objJob, id) {
		return "", fmt.Errorf("unknown job %s", id)
	}
	if err := h.forgetJob(id); err != nil {
		return "", opErr(err)
	}
	return "Forgot job " + id + " and its log.", nil
}
