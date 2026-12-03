package hub

import (
	"encoding/json"
	"strconv"
	"strings"
	"testing"

	v1 "github.com/Mahaveer86619/tether/server/gen/tether/v1"
)

func TestUnlinkedSessionsListAndAttach(t *testing.T) {
	h, srv := newTestHubWith(t)
	h.putSession(&v1.SessionInfo{Id: "s2", Node: "laptop", Title: "second", State: v1.SessionState_SESSION_STATE_IDLE})

	c := postChat(t, srv, "/api/v1/chats", `{"session":"s1"}`)

	callMCP := func(id int, name, args string) string {
		t.Helper()
		_, m := rpc(t, srv, "secret", `{"jsonrpc":"2.0","id":`+strconv.Itoa(id)+`,"method":"tools/call","params":{"name":"`+name+`","arguments":`+args+`}}`)
		return toolText(t, m)
	}

	// list_sessions reports the chat and filters unlinked.
	var out []map[string]any
	text := callMCP(1, "list_sessions", `{}`)
	if err := json.Unmarshal([]byte(text), &out); err != nil {
		t.Fatalf("list_sessions: %v", err)
	}
	chatOf := map[string]string{}
	for _, s := range out {
		chatOf[s["id"].(string)] = s["chat"].(string)
	}
	if chatOf["s1"] != c.Id {
		t.Fatalf("s1 should report chat %s: %v", c.Id, out)
	}
	if chatOf["s2"] != "" {
		t.Fatalf("s2 should have no chat: %v", out)
	}

	text = callMCP(2, "list_sessions", `{"unlinked_only":true}`)
	out = nil
	if err := json.Unmarshal([]byte(text), &out); err != nil {
		t.Fatalf("list_sessions unlinked_only: %v", err)
	}
	if len(out) != 1 || out[0]["id"] != "s2" {
		t.Fatalf("unlinked_only should list only s2: %v", out)
	}

	// attach_session links an unlinked session.
	text = callMCP(3, "attach_session", `{"chat":"`+c.Id+`","session":"s2"}`)
	if !strings.Contains(text, `"s2"`) {
		t.Fatalf("attach_session: %s", text)
	}
	text = callMCP(4, "list_sessions", `{"unlinked_only":true}`)
	if strings.Contains(text, "s2") {
		t.Fatalf("s2 should no longer be unlinked: %s", text)
	}

	// ...and detaches it again.
	text = callMCP(5, "attach_session", `{"chat":"`+c.Id+`","session":"s2","unlink":true}`)
	if text == "" {
		t.Fatalf("attach_session unlink returned nothing")
	}
	text = callMCP(6, "list_sessions", `{"unlinked_only":true}`)
	if !strings.Contains(text, "s2") {
		t.Fatalf("s2 should be unlinked again: %s", text)
	}

	// Unknown chat / session are errors.
	if text := callMCP(7, "attach_session", `{"chat":"nope","session":"s2"}`); !strings.Contains(text, "unknown chat") {
		t.Fatalf("unknown chat: %s", text)
	}
	if text := callMCP(8, "attach_session", `{"chat":"`+c.Id+`","session":"nope"}`); !strings.Contains(text, "unknown session") {
		t.Fatalf("unknown session: %s", text)
	}
}
