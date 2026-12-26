package hub

import (
	"encoding/json"
	"strings"
	"testing"
)

// A tool that makes something must hand back its id as a field, not inside a
// sentence: callers were regexing ids out of English and passing the whole
// sentence to wait_for_job.
func TestStartJobGivesBackAnIdAToolCanUse(t *testing.T) {
	h, srv := newTestHubWith(t)
	newFakeJobNode(t, h, srv.URL, "desk", nil)

	text, err := callTool(t, h, "start_job", map[string]any{"node": "desk", "cwd": "/w", "command": "sleep 1", "name": "probe"})
	if err != nil {
		t.Fatal(err)
	}
	var out map[string]any
	if err := json.Unmarshal([]byte(text), &out); err != nil {
		t.Fatalf("start_job did not answer with fields: %q", text)
	}
	id, _ := out["id"].(string)
	if id == "" {
		t.Fatalf("no id in %q", text)
	}
	if out["node"] != "desk" || out["name"] != "probe" {
		t.Errorf("node and name should come back too: %q", text)
	}

	// The id as given must be what the following tools take.
	status, err := callTool(t, h, "job_status", map[string]any{"id": id})
	if err != nil {
		t.Fatalf("job_status with the id start_job gave: %s", err)
	}
	if !strings.Contains(status, id) {
		t.Errorf("job_status did not find job %s: %q", id, status)
	}
}

func TestCreateChatGivesBackItsIdsAsFields(t *testing.T) {
	h, srv := newTestHubWith(t)
	newFakeExecNode(t, h, srv.URL, "desk")

	text, err := callTool(t, h, "create_chat", map[string]any{"node": "desk", "cwd": "/w", "prompt": "hi", "title": "probe"})
	if err != nil {
		t.Fatal(err)
	}
	var out map[string]any
	if err := json.Unmarshal([]byte(text), &out); err != nil {
		t.Fatalf("create_chat did not answer with fields: %q", text)
	}
	if out["chat"] == "" || out["session"] == "" {
		t.Errorf("chat and session ids should come back: %q", text)
	}
}
