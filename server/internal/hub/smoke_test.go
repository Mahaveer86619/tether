package hub

import (
	"context"
	"strings"
	"testing"
	"time"

	v1 "github.com/Mahaveer86619/tether/server/gen/tether/v1"
	"github.com/Mahaveer86619/tether/server/internal/smoke"
	"github.com/Mahaveer86619/tether/server/internal/wire"
)

func TestSmokeRunsScratchJobAndCleansUp(t *testing.T) {
	h, srv := newTestHubWith(t)
	ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
	t.Cleanup(cancel)
	agent, err := wire.Dial(ctx, "ws"+strings.TrimPrefix(srv.URL, "http")+"/ws", "")
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { agent.Close(nil) })
	_ = agent.WriteNow(ctx, &v1.Frame{Body: &v1.Frame_AgentHello{AgentHello: &v1.AgentHello{Token: "secret", Status: &v1.NodeStatus{Node: "laptop"}}}})
	_ = agent.WriteNow(ctx, &v1.Frame{Body: &v1.Frame_JobReport{JobReport: &v1.JobReport{Full: true}}})
	waitUntil(t, "laptop to run jobs", func() bool {
		h.mu.Lock()
		defer h.mu.Unlock()
		return h.jobNodes["laptop"]
	})

	gotCmd := make(chan string, 1)
	go func() {
		for {
			f, err := agent.Read(ctx)
			if err != nil {
				return
			}
			c := f.GetAgentCommand().GetJob()
			if c == nil || c.Action != "start" {
				continue
			}
			select {
			case gotCmd <- c.Spec.Command:
			default:
			}
			nonce := smokeNonce(c.Spec.Command)
			_ = agent.WriteNow(ctx, &v1.Frame{Body: &v1.Frame_JobLog{JobLog: &v1.JobLog{Job: c.Id, Lines: []string{"SMOKE_MARKER " + nonce, "os: linux", "readback: ok", smoke.OK + " " + nonce}}}})
			_ = agent.WriteNow(ctx, &v1.Frame{Body: &v1.Frame_JobReport{JobReport: &v1.JobReport{Jobs: []*v1.Job{{Id: c.Id, Spec: c.Spec, State: v1.JobState_JOB_STATE_EXITED, ExitCode: 0, EndedMs: time.Now().UnixMilli()}}}}})
		}
	}()

	done := make(chan string, 1)
	go func() {
		text, err := h.mcpSmoke(rootID, map[string]any{"node": "laptop"})
		if err != nil {
			done <- "ERR: " + err.Error()
			return
		}
		done <- text
	}()

	var cmd string
	select {
	case cmd = <-gotCmd:
	case text := <-done:
		t.Fatalf("smoke returned before any job: %s", text)
	case <-time.After(5 * time.Second):
		t.Fatal("no smoke job reached the agent")
	}
	for _, want := range []string{"tether-smoke-", "mkdir", "readback"} {
		if !strings.Contains(cmd, want) {
			t.Fatalf("smoke command missing %q: %s", want, cmd)
		}
	}
	if strings.Contains(strings.ToLower(cmd), "claude") {
		t.Fatalf("smoke must not start Claude: %s", cmd)
	}
	if !strings.Contains(cmd, "rm -rf") && !strings.Contains(cmd, "rmdir") {
		t.Fatalf("smoke command does not clean up scratch: %s", cmd)
	}

	select {
	case text := <-done:
		if strings.HasPrefix(text, "ERR:") {
			t.Fatal(text)
		}
		if !strings.Contains(text, "ok") || !strings.Contains(text, "scratch cleaned up") {
			t.Fatalf("smoke result: %s", text)
		}
		if !strings.Contains(text, smoke.OK) {
			t.Fatalf("smoke logs missing %s: %s", smoke.OK, text)
		}
	case <-time.After(5 * time.Second):
		t.Fatal("smoke did not return")
	}

	// the hub job is removed afterwards
	h.mu.Lock()
	n := len(h.jobs)
	h.mu.Unlock()
	if n != 0 {
		t.Fatalf("smoke job not cleaned up from hub: %d jobs", n)
	}
}

func smokeNonce(cmd string) string {
	i := strings.Index(cmd, smoke.OK+" ")
	if i < 0 {
		return ""
	}
	rest := cmd[i+len(smoke.OK)+1:]
	j := 0
	for j < len(rest) && isAlnum(rest[j]) {
		j++
	}
	return rest[:j]
}

func isAlnum(b byte) bool {
	return b >= 'a' && b <= 'z' || b >= 'A' && b <= 'Z' || b >= '0' && b <= '9'
}
