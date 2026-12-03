package hub

import (
	"fmt"
	"strings"

	"github.com/google/uuid"

	v1 "github.com/Mahaveer86619/tether/server/gen/tether/v1"
	"github.com/Mahaveer86619/tether/server/internal/smoke"
)

// mcpSmoke runs a short harmless scratch job on a device, waits for it,
// returns state and logs, and removes it. Never starts a Claude session.
func (h *Hub) mcpSmoke(caller identity, args map[string]any) (string, error) {
	node := str(args, "node")
	if node == "" {
		return "", fmt.Errorf("smoke needs a node")
	}
	timeoutSec := min(num(args, "timeout_seconds", 60), mcpWaitMax)
	cwd := firstNonEmpty(str(args, "cwd"), ".")
	nonce := strings.ReplaceAll(uuid.NewString()[:8], "-", "")
	scratch := "tether-smoke-" + nonce

	h.mu.Lock()
	goos := ""
	if n := h.nodes[node]; n != nil {
		goos = n.Os
	}
	spec := &v1.JobSpec{Node: node, Cwd: cwd, Command: smoke.Command(goos, scratch, nonce), Name: "smoke", Restart: "never"}
	j, oerr := h.startJob(caller, spec, mcpSource)
	h.mu.Unlock()
	if oerr != nil {
		return "", opErr(oerr)
	}
	id := j.Id

	h.waitJobs(caller, []string{id}, "all", map[string]any{"timeout_seconds": timeoutSec, "tail": 200})

	h.mu.Lock()
	defer h.mu.Unlock()
	state := v1.JobState_JOB_STATE_UNSPECIFIED
	exit := int32(0)
	if final := h.jobs[id]; final != nil {
		state = final.State
		exit = final.ExitCode
	}
	var lines []string
	if tail, err := h.jobTail(id, 200); err == nil {
		lines = tail.Lines
	}
	logs := strings.Join(lines, "\n")
	ok := state == v1.JobState_JOB_STATE_EXITED && exit == 0 && strings.Contains(logs, smoke.OK+" "+nonce)

	// stop a still-running job, then remove it from the hub; scratch is removed on the device.
	if jobLive(state) {
		_, _ = h.jobAction(id, "stop", mcpSource)
	}
	_ = h.forgetJob(id)

	var b strings.Builder
	fmt.Fprintf(&b, "smoke on %s: %s", node, strings.ToLower(strings.TrimPrefix(state.String(), "JOB_STATE_")))
	if state == v1.JobState_JOB_STATE_EXITED {
		fmt.Fprintf(&b, " (exit %d)", exit)
	}
	if ok {
		b.WriteString(" — ok, scratch cleaned up")
	} else {
		b.WriteString(" — not ok")
	}
	b.WriteString("\n--- logs ---\n")
	b.WriteString(logs)
	return b.String(), nil
}
