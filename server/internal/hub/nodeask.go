package hub

import (
	"net/http"
	"path"
	"strings"
	"time"

	"github.com/google/uuid"

	v1 "github.com/Mahaveer86619/tether/server/gen/tether/v1"
)

// Asking a device for something and waiting for its one answer: a short
// command (run, wait_for), one file (read_file, write_file, edit_file), or
// a page of a job's log. Jobs are for work that outlives the call; these
// are for the reads and checks that used to be jobs.
//
// Every answer carries the id of what was asked, so the waiting caller gets
// its own. See docs/architecture/jobs.md.

// The first agent release that answers exec, file and log-page commands.
const execAgentVersion = "1.1.0"

// Longer than any wait a tool allows, so a slow answer is still delivered.
const nodeAskSlack = 30 * time.Second

// askNode sends one command to a node and waits for the answer that echoes
// its id. The caller must not hold h.mu.
func (h *Hub) askNode(node string, id string, op any, timeout time.Duration) (any, *opError) {
	h.mu.Lock()
	conn, known := h.agents[node], h.nodes[node] != nil
	if conn == nil {
		h.mu.Unlock()
		if !known {
			return nil, invalid("there is no device called " + node + "; list_nodes shows the ones you have")
		}
		return nil, errNodeOffline
	}
	if err := h.checkExecAgent(node); err != nil {
		h.mu.Unlock()
		return nil, err
	}
	ch := make(chan any, 1)
	h.nodeWait[id] = ch
	cmd := &v1.AgentCommand{}
	switch o := op.(type) {
	case *v1.AgentCommand_Exec:
		cmd.Op = &v1.AgentCommand_Exec_{Exec: o}
	case *v1.AgentCommand_FileOp:
		cmd.Op = &v1.AgentCommand_File{File: o}
	case *v1.AgentCommand_JobLogQuery:
		cmd.Op = &v1.AgentCommand_LogQuery{LogQuery: o}
	}
	conn.Send(command(cmd))
	h.mu.Unlock()

	timer := time.NewTimer(timeout + nodeAskSlack)
	defer timer.Stop()
	select {
	case v := <-ch:
		return v, nil
	case <-timer.C:
		h.mu.Lock()
		delete(h.nodeWait, id)
		h.mu.Unlock()
		return nil, &opError{"timeout", node + " did not answer in time; it may have gone offline", http.StatusGatewayTimeout}
	}
}

// checkExecAgent refuses a node whose agent is too old to answer, instead
// of waiting out the timeout. An unreadable version is let through: a
// development build is current. Caller holds h.mu.
func (h *Hub) checkExecAgent(node string) *opError {
	n := h.nodes[node]
	if n == nil {
		return nil
	}
	have, ok := parseVersion(n.AgentVersion)
	if !ok {
		return nil
	}
	if want, _ := parseVersion(execAgentVersion); !versionBefore(have, want) {
		return nil
	}
	return &opError{"unsupported", node + "'s agent is " + n.AgentVersion + ", too old for run, read_file and the other direct tools; it updates itself when idle, or start_job still works", http.StatusConflict}
}

func versionBefore(a, b [3]int) bool {
	for i := range a {
		if a[i] != b[i] {
			return a[i] < b[i]
		}
	}
	return false
}

// noteNodeAnswer hands a node's answer to whoever asked. Caller holds h.mu.
func (h *Hub) noteNodeAnswer(id string, v any) {
	if ch, ok := h.nodeWait[id]; ok {
		delete(h.nodeWait, id)
		ch <- v
	}
}

// execOnNode runs steps on a node and returns its result, with every secret
// value redacted. The caller must not hold h.mu.
func (h *Hub) execOnNode(caller identity, node, cwd string, steps []string, args map[string]any, timeout time.Duration) (*v1.ExecResult, *opError) {
	h.mu.Lock()
	if !h.can(caller, actRunJob, objNode, node) {
		h.mu.Unlock()
		return nil, errForbidden
	}
	secret, err := h.execSecrets(node, cwd, args)
	h.mu.Unlock()
	if err != nil {
		return nil, err
	}
	cmd := &v1.AgentCommand_Exec{
		Id: uuid.NewString(), Cwd: cwd, Steps: steps,
		ContinueOnError: args["continue_on_error"] == true,
		TimeoutSeconds:  int32(timeout / time.Second),
		Stdin:           str(args, "stdin"), SecretEnv: secret,
		MaxBytes: int64(min(num(args, "max_bytes", execMaxBytes), execMaxBytesCap)),
		Pipefail: args["pipefail"] != false,
	}
	v, aerr := h.askNode(node, cmd.Id, cmd, timeout)
	if aerr != nil {
		return nil, aerr
	}
	res, ok := v.(*v1.ExecResult)
	if !ok {
		return nil, &opError{"internal", node + " answered with something unexpected", http.StatusInternalServerError}
	}
	redactExec(res, secret)
	return res, nil
}

// execSecrets resolves the secret references an exec asked for, the same
// way a job's are resolved. Caller holds h.mu.
func (h *Hub) execSecrets(node, cwd string, args map[string]any) (map[string]string, *opError) {
	file := str(args, "secrets_from")
	if file == "" {
		return nil, nil
	}
	ref := &v1.EnvRef{File: file, Repo: str(args, "secrets_repo"), Keys: strList(args, "env")}
	if ref.Repo == "" {
		ref.Repo = repoName(node, cwd)
	}
	return h.jobSecrets(&v1.JobSpec{Node: node, Cwd: cwd, EnvFrom: []*v1.EnvRef{ref}})
}

// redactExec takes every secret value out of what a model will see. A
// value short enough to be a word is left alone: redacting "1" would eat
// the output.
func redactExec(res *v1.ExecResult, secret map[string]string) {
	if res == nil || len(secret) == 0 {
		return
	}
	res.Stdout, res.Stderr = redact(res.Stdout, secret), redact(res.Stderr, secret)
	res.Error = redact(res.Error, secret)
	for _, s := range res.Steps {
		s.Stdout, s.Stderr, s.Error = redact(s.Stdout, secret), redact(s.Stderr, secret), redact(s.Error, secret)
	}
}

const minRedactable = 4

func redact(text string, secret map[string]string) string {
	if text == "" {
		return text
	}
	for k, v := range secret {
		if len(v) < minRedactable {
			continue
		}
		text = strings.ReplaceAll(text, v, "[redacted:"+k+"]")
	}
	return text
}

// redactLines is redact over a job's output.
func redactLines(lines []string, secret map[string]string) []string {
	if len(secret) == 0 {
		return lines
	}
	for i, l := range lines {
		lines[i] = redact(l, secret)
	}
	return lines
}

// secretFile says whether a path is one of the files the vault keeps, which
// the file tools refuse to touch: the point of a secret reference is that
// the value never reaches a model. secretPaths lists the patterns.
func secretFile(p string) bool {
	base := strings.ToLower(baseOf(strings.ReplaceAll(p, `\`, "/")))
	for _, pat := range secretPaths {
		if ok, _ := path.Match(pat, base); ok {
			return true
		}
	}
	return false
}
