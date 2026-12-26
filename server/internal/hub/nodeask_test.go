package hub

import (
	"context"
	"strings"
	"sync"
	"testing"
	"time"

	v1 "github.com/Mahaveer86619/tether/server/gen/tether/v1"
	"github.com/Mahaveer86619/tether/server/internal/wire"
)

// fakeExecNode is an agent that answers exec, file and log-page commands
// with whatever the test says, and keeps what it was asked.
type fakeExecNode struct {
	conn *wire.Conn
	ctx  context.Context

	mu    sync.Mutex
	execs []*v1.AgentCommand_Exec
	files []*v1.AgentCommand_FileOp
	// answer decides each exec result; the index is the call count.
	answer func(n int, c *v1.AgentCommand_Exec) *v1.ExecResult
	file   func(c *v1.AgentCommand_FileOp) *v1.FileResult
	page   func(c *v1.AgentCommand_JobLogQuery) *v1.JobLogPage
}

func newFakeExecNode(t *testing.T, h *Hub, url, name string) *fakeExecNode {
	t.Helper()
	ctx, cancel := context.WithCancel(context.Background())
	t.Cleanup(cancel)
	conn, err := wire.Dial(ctx, "ws"+strings.TrimPrefix(url, "http")+"/ws", "")
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { conn.Close(nil) })
	status := &v1.NodeStatus{Node: name, Os: "linux", AgentVersion: execAgentVersion}
	_ = conn.WriteNow(ctx, &v1.Frame{Body: &v1.Frame_AgentHello{AgentHello: &v1.AgentHello{Token: "secret", Status: status}}})
	n := &fakeExecNode{conn: conn, ctx: ctx}
	waitUntil(t, name+" to connect", func() bool {
		h.mu.Lock()
		defer h.mu.Unlock()
		return h.agents[name] != nil && h.nodes[name] != nil
	})
	go n.serve()
	return n
}

func (n *fakeExecNode) serve() {
	for {
		f, err := n.conn.Read(n.ctx)
		if err != nil {
			return
		}
		cmd := f.GetAgentCommand()
		switch {
		case cmd.GetExec() != nil:
			c := cmd.GetExec()
			n.mu.Lock()
			n.execs = append(n.execs, c)
			count, answer := len(n.execs), n.answer
			n.mu.Unlock()
			res := &v1.ExecResult{}
			if answer != nil {
				res = answer(count, c)
			}
			res.Id = c.Id
			_ = n.conn.WriteNow(n.ctx, &v1.Frame{Body: &v1.Frame_ExecResult{ExecResult: res}})
		case cmd.GetFile() != nil:
			c := cmd.GetFile()
			n.mu.Lock()
			n.files = append(n.files, c)
			file := n.file
			n.mu.Unlock()
			res := &v1.FileResult{Ok: true}
			if file != nil {
				res = file(c)
			}
			res.Id = c.Id
			_ = n.conn.WriteNow(n.ctx, &v1.Frame{Body: &v1.Frame_FileResult{FileResult: res}})
		case cmd.GetLogQuery() != nil:
			c := cmd.GetLogQuery()
			n.mu.Lock()
			page := n.page
			n.mu.Unlock()
			res := &v1.JobLogPage{}
			if page != nil {
				res = page(c)
			}
			res.Id = c.Id
			_ = n.conn.WriteNow(n.ctx, &v1.Frame{Body: &v1.Frame_JobLogPage{JobLogPage: res}})
		}
	}
}

func (n *fakeExecNode) answers(f func(int, *v1.AgentCommand_Exec) *v1.ExecResult) {
	n.mu.Lock()
	defer n.mu.Unlock()
	n.answer = f
}

func (n *fakeExecNode) asked() []*v1.AgentCommand_Exec {
	n.mu.Lock()
	defer n.mu.Unlock()
	return append([]*v1.AgentCommand_Exec(nil), n.execs...)
}

func callTool(t *testing.T, h *Hub, name string, args map[string]any) (string, error) {
	t.Helper()
	for _, tool := range mcpTools {
		if tool.Name == name {
			return tool.call(h, rootID, args)
		}
	}
	t.Fatalf("no tool called %s", name)
	return "", nil
}

func TestRunIsOneCallAndGivesBackTheCodeAndBothStreams(t *testing.T) {
	h, srv := newTestHubWith(t)
	node := newFakeExecNode(t, h, srv.URL, "desk")
	node.answers(func(_ int, c *v1.AgentCommand_Exec) *v1.ExecResult {
		return &v1.ExecResult{ExitCode: 0, Stdout: "{\"name\":\"app\"}", Stderr: "a warning", DurationMs: 12}
	})
	text, err := callTool(t, h, "run", map[string]any{"node": "desk", "cwd": "/work/app", "command": "cat package.json"})
	if err != nil {
		t.Fatal(err)
	}
	for _, want := range []string{"exit_code: 0", `{"name":"app"}`, "stderr:", "a warning"} {
		if !strings.Contains(text, want) {
			t.Errorf("run said %q, which does not hold %q", text, want)
		}
	}
	asked := node.asked()
	if len(asked) != 1 {
		t.Fatalf("%d commands sent to the device, want exactly one", len(asked))
	}
	if asked[0].Cwd != "/work/app" || len(asked[0].Steps) != 1 || asked[0].Steps[0] != "cat package.json" {
		t.Errorf("the device was asked for %+v", asked[0])
	}
	if !asked[0].Pipefail {
		t.Error("pipefail should be on unless the caller turned it off")
	}
}

func TestRunSaysWhenOutputWasCutAndWhenTheCommandWasKilled(t *testing.T) {
	h, srv := newTestHubWith(t)
	node := newFakeExecNode(t, h, srv.URL, "desk")
	node.answers(func(_ int, _ *v1.AgentCommand_Exec) *v1.ExecResult {
		return &v1.ExecResult{ExitCode: -1, Stdout: "half of it", Truncated: true, TimedOut: true}
	})
	text, err := callTool(t, h, "run", map[string]any{"node": "desk", "command": "tail -f app.log"})
	if err != nil {
		t.Fatal(err)
	}
	if !strings.Contains(text, "truncated: true") {
		t.Errorf("a cut result must say so: %q", text)
	}
	if !strings.Contains(text, "timed_out: true") {
		t.Errorf("a killed command must say so: %q", text)
	}
}

func TestEveryStepsExitCodeAndOutputComeBackApart(t *testing.T) {
	h, srv := newTestHubWith(t)
	node := newFakeExecNode(t, h, srv.URL, "desk")
	node.answers(func(_ int, c *v1.AgentCommand_Exec) *v1.ExecResult {
		return &v1.ExecResult{ExitCode: 3, Steps: []*v1.ExecStep{
			{Command: c.Steps[0], ExitCode: 0, Stdout: "ok"},
			{Command: c.Steps[1], ExitCode: 3, Stderr: "boom"},
			{Command: c.Steps[2], Skipped: true},
		}}
	})
	text, err := callTool(t, h, "run", map[string]any{"node": "desk", "steps": []any{"a", "b", "c"}})
	if err != nil {
		t.Fatal(err)
	}
	for _, want := range []string{"step 1", "step 2", "exit_code: 3", "boom", "skipped: it did not run"} {
		if !strings.Contains(text, want) {
			t.Errorf("the per-step result %q does not hold %q", text, want)
		}
	}
	// A step that never ran must not read as one that succeeded.
	_, third, _ := strings.Cut(text, "--- step 3")
	if strings.Contains(third, "exit_code") {
		t.Errorf("a skipped step was given an exit code: %q", third)
	}
	if asked := node.asked(); len(asked) != 1 || len(asked[0].Steps) != 3 {
		t.Errorf("three steps should go across in one command, got %+v", asked)
	}
}

func TestASecretReachesTheCommandAndNeverTheResult(t *testing.T) {
	h, srv := newTestHubWith(t)
	node := newFakeExecNode(t, h, srv.URL, "desk")
	cwd := "/work/app"
	repo := repoName("desk", cwd)
	if code, body := call(t, srv, "PUT", "/api/v1/projects/"+repo+"/files", "secret",
		`{"path":".env","content":"API_TOKEN=\"sk-live-abcdef\"\n"}`); code != 200 {
		t.Fatalf("vault put: %d %s", code, body)
	}
	node.answers(func(_ int, _ *v1.AgentCommand_Exec) *v1.ExecResult {
		// A careless command prints the token; the hub must take it out.
		return &v1.ExecResult{ExitCode: 0, Stdout: "Authorization: Bearer sk-live-abcdef", Stderr: "token sk-live-abcdef rejected"}
	})
	text, err := callTool(t, h, "run", map[string]any{
		"node": "desk", "cwd": cwd, "command": "curl -H \"Authorization: Bearer $API_TOKEN\" localhost:8080",
		"secrets_from": ".env", "env": []any{"API_TOKEN"},
	})
	if err != nil {
		t.Fatal(err)
	}
	if strings.Contains(text, "sk-live-abcdef") {
		t.Fatalf("the secret reached the model: %q", text)
	}
	if !strings.Contains(text, "[redacted:API_TOKEN]") {
		t.Errorf("the redaction should be visible, got %q", text)
	}
	asked := node.asked()
	if len(asked) != 1 || asked[0].SecretEnv["API_TOKEN"] != "sk-live-abcdef" {
		t.Fatalf("the command should get the real value in its environment, got %+v", asked)
	}
}

func TestAJobsSecretIsKeptOutOfItsLog(t *testing.T) {
	h, _ := newTestHubWith(t)
	h.mu.Lock()
	h.jobs["j1"] = &v1.Job{Id: "j1", Spec: &v1.JobSpec{Node: "desk"}}
	h.jobSecretVals["j1"] = map[string]string{"API_TOKEN": "sk-live-abcdef"}
	h.noteJobLog("desk", &v1.JobLog{Job: "j1", Lines: []string{"using sk-live-abcdef now"}})
	lines := h.jobLogs["j1"]
	h.mu.Unlock()
	if len(lines) != 1 || strings.Contains(lines[0], "sk-live-abcdef") {
		t.Fatalf("the job's log still holds the secret: %v", lines)
	}
	if !strings.Contains(lines[0], "[redacted:API_TOKEN]") {
		t.Errorf("the line should say what was taken out: %q", lines[0])
	}
}

func TestTheFileToolsRefuseAVaultFileWithoutAskingTheDevice(t *testing.T) {
	h, srv := newTestHubWith(t)
	node := newFakeExecNode(t, h, srv.URL, "desk")
	for _, path := range []string{"/work/app/.env", `C:\work\app\.env.production`} {
		_, err := callTool(t, h, "read_file", map[string]any{"node": "desk", "path": path})
		if err == nil || !strings.Contains(err.Error(), "vault") {
			t.Errorf("read_file %s: want a refusal naming the vault, got %v", path, err)
		}
	}
	_, err := callTool(t, h, "edit_file", map[string]any{"node": "desk", "path": "/work/app/.env", "old_string": "a", "new_string": "b"})
	if err == nil {
		t.Error("edit_file should refuse a vault file")
	}
	node.mu.Lock()
	defer node.mu.Unlock()
	if len(node.files) != 0 {
		t.Errorf("a refused path must never reach the device, got %d file commands", len(node.files))
	}
}

func TestReadingARemoteFileIsOneCallAndSaysWhenThereIsMore(t *testing.T) {
	h, srv := newTestHubWith(t)
	node := newFakeExecNode(t, h, srv.URL, "desk")
	node.mu.Lock()
	node.file = func(c *v1.AgentCommand_FileOp) *v1.FileResult {
		return &v1.FileResult{Ok: true, Path: c.Path, Content: "one\ntwo", Lines: 500, Size: 4096, FirstLine: 1, Truncated: true}
	}
	node.mu.Unlock()
	text, err := callTool(t, h, "read_file", map[string]any{"node": "desk", "path": "~/app/notes.md"})
	if err != nil {
		t.Fatal(err)
	}
	for _, want := range []string{"500 lines", "truncated: true", "offset 3", "one\ntwo"} {
		if !strings.Contains(text, want) {
			t.Errorf("read_file said %q, which does not hold %q", text, want)
		}
	}
}

// An indented old_string used to be trimmed on the way out, so it matched
// inside the line's own indentation and the replacement landed after it:
// `    a = 1` became `        a = 11`.
func TestAnEditKeepsTheWhitespaceOnBothSidesOfIt(t *testing.T) {
	h, srv := newTestHubWith(t)
	node := newFakeExecNode(t, h, srv.URL, "desk")
	var got *v1.AgentCommand_FileOp
	node.mu.Lock()
	node.file = func(c *v1.AgentCommand_FileOp) *v1.FileResult {
		got = c
		return &v1.FileResult{Ok: true, Path: c.Path, Replacements: 1, Size: 34, Lines: 3}
	}
	node.mu.Unlock()
	if _, err := callTool(t, h, "edit_file", map[string]any{
		"node": "desk", "path": "/tmp/d.py", "old_string": "    a = 1", "new_string": "    a = 11",
	}); err != nil {
		t.Fatal(err)
	}
	h.mu.Lock()
	defer h.mu.Unlock()
	if got == nil {
		t.Fatal("the edit never reached the device")
	}
	if got.OldString != "    a = 1" {
		t.Errorf("old_string reached the device as %q, want it untouched", got.OldString)
	}
	if got.NewString != "    a = 11" {
		t.Errorf("new_string reached the device as %q, want it untouched", got.NewString)
	}
}

func TestAFailedEditComesBackAsAnErrorAModelCanAct0n(t *testing.T) {
	h, srv := newTestHubWith(t)
	node := newFakeExecNode(t, h, srv.URL, "desk")
	node.mu.Lock()
	node.file = func(c *v1.AgentCommand_FileOp) *v1.FileResult {
		return &v1.FileResult{Ok: false, Path: c.Path, Error: "old_string appears 3 times in " + c.Path}
	}
	node.mu.Unlock()
	_, err := callTool(t, h, "edit_file", map[string]any{"node": "desk", "path": "/a", "old_string": "x", "new_string": "y"})
	if err == nil || !strings.Contains(err.Error(), "3 times") {
		t.Fatalf("want the node's reason back, got %v", err)
	}
}

func TestWaitForBlocksAtTheHubUntilTheCheckPassesAndCountsItsTries(t *testing.T) {
	h, srv := newTestHubWith(t)
	node := newFakeExecNode(t, h, srv.URL, "desk")
	node.answers(func(n int, _ *v1.AgentCommand_Exec) *v1.ExecResult {
		if n < 3 {
			return &v1.ExecResult{ExitCode: 7, Stderr: "connection refused"}
		}
		return &v1.ExecResult{ExitCode: 0, Stdout: "healthy"}
	})
	text, err := callTool(t, h, "wait_for", map[string]any{
		"node": "desk", "command": "curl -fsS localhost:3000/health",
		"interval_seconds": float64(1), "timeout_seconds": float64(30),
	})
	if err != nil {
		t.Fatal(err)
	}
	if !strings.Contains(text, "matched: true") || !strings.Contains(text, "attempts: 3") {
		t.Fatalf("wait_for said %q, want it matched on the third try", text)
	}
	if !strings.Contains(text, "healthy") {
		t.Errorf("the last check's output should come back: %q", text)
	}
}

func TestWaitForCanWaitForOutputRatherThanAnExitCode(t *testing.T) {
	h, srv := newTestHubWith(t)
	node := newFakeExecNode(t, h, srv.URL, "desk")
	node.answers(func(n int, _ *v1.AgentCommand_Exec) *v1.ExecResult {
		if n < 2 {
			return &v1.ExecResult{ExitCode: 0, Stdout: "BUILD RUNNING"}
		}
		return &v1.ExecResult{ExitCode: 0, Stdout: "BUILD SUCCESSFUL in 3m"}
	})
	text, err := callTool(t, h, "wait_for", map[string]any{
		"node": "desk", "command": "tail -5 build.log", "match": "BUILD (SUCCESSFUL|FAILED)",
		"interval_seconds": float64(1), "timeout_seconds": float64(30),
	})
	if err != nil {
		t.Fatal(err)
	}
	if !strings.Contains(text, "matched: true") || !strings.Contains(text, "attempts: 2") {
		t.Fatalf("wait_for said %q", text)
	}
}

func TestARunningOutWaitForIsAResultThatSaysToCallAgain(t *testing.T) {
	h, srv := newTestHubWith(t)
	node := newFakeExecNode(t, h, srv.URL, "desk")
	node.answers(func(_ int, _ *v1.AgentCommand_Exec) *v1.ExecResult {
		return &v1.ExecResult{ExitCode: 1, Stderr: "not yet"}
	})
	text, err := callTool(t, h, "wait_for", map[string]any{
		"node": "desk", "command": "test -f done", "interval_seconds": float64(1), "timeout_seconds": float64(2),
	})
	if err != nil {
		t.Fatalf("a timeout is a result, not an error: %v", err)
	}
	if !strings.Contains(text, "matched: false") || !strings.Contains(text, "Call wait_for again") {
		t.Fatalf("want a timeout that says what to do next, got %q", text)
	}
}

func TestJobLogsPagesAndFiltersOnTheDevice(t *testing.T) {
	h, srv := newTestHubWith(t)
	node := newFakeExecNode(t, h, srv.URL, "desk")
	h.mu.Lock()
	h.jobs["j1"] = &v1.Job{Id: "j1", Spec: &v1.JobSpec{Node: "desk"}}
	h.jobLogs["j1"] = []string{"the hub's tail only"}
	h.mu.Unlock()
	var got *v1.AgentCommand_JobLogQuery
	node.mu.Lock()
	node.page = func(c *v1.AgentCommand_JobLogQuery) *v1.JobLogPage {
		got = c
		return &v1.JobLogPage{Lines: []string{"ERROR one", "ERROR two"}, TotalLines: 90000, Matched: 2, FirstLine: 1, NextOffset: 52 << 20, Truncated: true}
	}
	node.mu.Unlock()

	text, err := callTool(t, h, "job_logs", map[string]any{"id": "j1", "match": "^ERROR", "limit": float64(50)})
	if err != nil {
		t.Fatal(err)
	}
	if got == nil || got.Match != "^ERROR" || got.Limit != 50 {
		t.Fatalf("the device was asked for %+v", got)
	}
	for _, want := range []string{"90000 lines", "2 matching", "truncated: true", "ERROR two", "next_offset"} {
		if !strings.Contains(text, want) {
			t.Errorf("job_logs said %q, which does not hold %q", text, want)
		}
	}

	// Without a paging argument it stays on the hub's tail, as before.
	plain, err := callTool(t, h, "job_logs", map[string]any{"id": "j1"})
	if err != nil || plain != "the hub's tail only" {
		t.Fatalf("plain job_logs: %q %v", plain, err)
	}
}

func TestADeviceWhoseAgentIsTooOldIsToldSoRatherThanLeftWaiting(t *testing.T) {
	h, srv := newTestHubWith(t)
	newFakeExecNode(t, h, srv.URL, "old")
	h.mu.Lock()
	h.nodes["old"].AgentVersion = "1.0.0"
	h.mu.Unlock()
	start := time.Now()
	_, err := callTool(t, h, "run", map[string]any{"node": "old", "command": "ls"})
	if err == nil || !strings.Contains(err.Error(), "too old") {
		t.Fatalf("want a clear refusal, got %v", err)
	}
	if time.Since(start) > 5*time.Second {
		t.Errorf("the refusal took %s; it should be immediate", time.Since(start))
	}
}

func TestShortSuccessfulJobsAreForgottenAndRealOnesAreKept(t *testing.T) {
	h, _ := newTestHubWith(t)
	now := time.Now()
	old := now.Add(-time.Hour).UnixMilli()
	h.mu.Lock()
	defer h.mu.Unlock()
	h.jobs["quick"] = &v1.Job{Id: "quick", Spec: &v1.JobSpec{Node: "desk"}, State: v1.JobState_JOB_STATE_EXITED,
		StartedMs: old, EndedMs: old + 300, ExitCode: 0}
	h.jobs["failed"] = &v1.Job{Id: "failed", Spec: &v1.JobSpec{Node: "desk"}, State: v1.JobState_JOB_STATE_FAILED,
		StartedMs: old, EndedMs: old + 300, ExitCode: 1}
	h.jobs["long"] = &v1.Job{Id: "long", Spec: &v1.JobSpec{Node: "desk"}, State: v1.JobState_JOB_STATE_EXITED,
		StartedMs: old, EndedMs: old + (10 * time.Minute).Milliseconds(), ExitCode: 0}
	h.jobs["running"] = &v1.Job{Id: "running", Spec: &v1.JobSpec{Node: "desk"}, State: v1.JobState_JOB_STATE_RUNNING, StartedMs: old}
	h.jobs["recent"] = &v1.Job{Id: "recent", Spec: &v1.JobSpec{Node: "desk"}, State: v1.JobState_JOB_STATE_EXITED,
		StartedMs: now.UnixMilli() - 300, EndedMs: now.UnixMilli(), ExitCode: 0}

	h.reapJobs(now)
	if h.jobs["quick"] != nil {
		t.Error("a one-off read that ended well an hour ago should be gone")
	}
	for _, keep := range []string{"failed", "long", "running", "recent"} {
		if h.jobs[keep] == nil {
			t.Errorf("%s should have been kept", keep)
		}
	}
}
