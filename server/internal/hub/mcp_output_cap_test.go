package hub

import (
	"strings"
	"testing"

	v1 "github.com/Mahaveer86619/tether/server/gen/tether/v1"
)

func TestMCPOutputIsCapped(t *testing.T) {
	h, srv := newTestHubWith(t)
	big := strings.Repeat("x", 4096)
	for i := 0; i < 300; i++ {
		h.putSession(&v1.SessionInfo{Id: "s" + strings.Repeat("n", 8) + string(rune(i)), Node: "laptop", Title: big, State: v1.SessionState_SESSION_STATE_IDLE})
	}
	_, m := rpc(t, srv, "secret", `{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"list_sessions","arguments":{"limit":1000}}}`)
	text := toolText(t, m)
	if len(text) > mcpMaxOutput+64 {
		t.Fatalf("output not capped: %d bytes", len(text))
	}
	if !strings.Contains(text, "[truncated]") {
		t.Fatalf("no truncation marker: %.200s", text)
	}
}
