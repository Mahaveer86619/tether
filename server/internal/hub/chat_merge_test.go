package hub

import (
	"encoding/json"
	"net/http/httptest"
	"os"
	"strings"
	"testing"

	v1 "github.com/Mahaveer86619/tether/server/gen/tether/v1"
	"github.com/Mahaveer86619/tether/server/internal/store"
)

func TestRestartAndHandoffAddSessionsToTheSameChat(t *testing.T) {
	h, srv := newTestHubWith(t)
	dialAgent(t, h, srv.URL)
	c := postChat(t, srv, "/api/v1/chats", `{"prompt":"fix the importer","target":{"node":"laptop","cwd":"/src/imp"}}`)

	// The active session is gone (cleaned up), so the next message restarts the chat.
	h.mu.Lock()
	delete(h.sessions, c.ActiveSession)
	h.mu.Unlock()
	if status, body := call(t, srv, "POST", "/api/v1/chats/"+c.Id+"/messages", "secret", `{"text":"carry on"}`); status != 200 {
		t.Fatalf("send: %d %s", status, body)
	}
	if status, body := call(t, srv, "POST", "/api/v1/chats/"+c.Id+"/handoff", "secret", `{}`); status != 200 {
		t.Fatalf("handoff: %d %s", status, body)
	}

	h.mu.Lock()
	defer h.mu.Unlock()
	if len(h.chats) != 1 {
		t.Fatalf("%d chats after a restart and a handoff", len(h.chats))
	}
	got := h.chats[c.Id]
	if len(got.Sessions) != 3 || got.Sessions[1].Role != linkMoved || got.Sessions[2].Role != linkHandoff || got.ActiveSession != got.Sessions[2].Session {
		t.Fatalf("sessions %v active %s", got.Sessions, got.ActiveSession)
	}

	// The agent reports the hub's own preamble as the title; the chat's name stays.
	active := got.ActiveSession
	h.mergeSession(&v1.SessionInfo{Id: active, Node: "laptop", Title: longNotePrefix + " message-20261201-101010.md"})
	if title := h.sessions[active].Title; title != got.Title {
		t.Fatalf("session title %q, want the chat's %q", title, got.Title)
	}
	h.mergeSession(&v1.SessionInfo{Id: active, Node: "laptop", Title: "Importer retries"})
	if title := h.sessions[active].Title; title != "Importer retries" {
		t.Fatalf("a real title from Claude was kept out: %q", title)
	}
}

func TestChatNamesAreUniquePerOwner(t *testing.T) {
	h, srv := newTestHubWith(t)
	dialAgent(t, h, srv.URL)
	a := postChat(t, srv, "/api/v1/chats", `{"prompt":"add dark mode","target":{"node":"laptop"}}`)
	b := postChat(t, srv, "/api/v1/chats", `{"prompt":"Add dark mode","target":{"node":"laptop"}}`)
	if a.Title != "Add dark mode" || b.Title != "Add dark mode (2)" {
		t.Fatalf("titles %q and %q", a.Title, b.Title)
	}
	if status, body := call(t, srv, "PATCH", "/api/v1/chats/"+b.Id, "secret", `{"title":"add DARK mode"}`); status != 409 {
		t.Fatalf("renaming onto a taken name: %d %s", status, body)
	}
	if status, body := call(t, srv, "POST", "/api/v1/chats", "secret", `{"prompt":"x","title":"Add dark mode","target":{"node":"laptop"}}`); status != 409 {
		t.Fatalf("creating with a taken name: %d %s", status, body)
	}
	if status, _ := call(t, srv, "PATCH", "/api/v1/chats/"+a.Id, "secret", `{"title":"Add dark mode"}`); status != 200 {
		t.Fatalf("keeping its own name was refused: %d", status)
	}
}

// seedDuplicates makes three chats named "Importer" in one folder, the way
// an older hub left them, plus a scratch chat of the same name.
func seedDuplicates(t *testing.T, h *Hub) {
	t.Helper()
	h.mu.Lock()
	defer h.mu.Unlock()
	sess := func(id string, state v1.SessionState, updated int64, title string) {
		h.putSession(&v1.SessionInfo{Id: id, Node: "laptop", Cwd: "/src/imp", State: state, UpdatedMs: updated, Title: title})
	}
	sess("a1", v1.SessionState_SESSION_STATE_IDLE, 10, "Importer")
	sess("b1", v1.SessionState_SESSION_STATE_RUNNING, 20, longNotePrefix+" message-20261201-101010.md")
	sess("c1", v1.SessionState_SESSION_STATE_IDLE, 30, carryMoved+", which ran")
	for i, id := range []string{"A", "B", "C"} {
		c := &v1.Chat{Id: id, Title: "Importer", CreatedMs: int64(i + 1), UpdatedMs: int64(i + 1), Owner: h.ownerID,
			Target: &v1.ChatTarget{Node: "laptop", Cwd: "/src/imp"}, ActiveSession: map[string]string{"A": "a1", "B": "b1", "C": "c1"}[id]}
		h.chats[c.Id] = c
		h.link(c, c.ActiveSession, linkMain)
		h.putChat(c)
		if err := h.store.PutChatNote(id, &v1.ChatNote{Kind: "recap", Value: id, UpdatedMs: 1}); err != nil {
			t.Fatal(err)
		}
	}
	if _, err := h.store.AddNotification(store.Notification{Kind: "turn", Title: "done", Chat: "C", Session: "c1", User: h.ownerID}, 100); err != nil {
		t.Fatal(err)
	}
	if err := h.putJSON(chatProjectsKey, map[string]string{"B": "p1"}); err != nil {
		t.Fatal(err)
	}
	note, _, err := h.fileLongText("t1", "Rebuild the CSV parser so quoted commas survive.\n"+strings.Repeat("detail ", 300))
	if err != nil {
		t.Fatal(err)
	}
	sess("t1", v1.SessionState_SESSION_STATE_IDLE, 5, clip(note, 80))
	h.link(h.chats["A"], "t1", linkStarted)
	h.putChat(h.chats["A"])
	scratch := &v1.Chat{Id: "S", Title: "Importer", CreatedMs: 9, Owner: h.ownerID, Target: &v1.ChatTarget{Node: "laptop", Scratch: true}}
	h.chats[scratch.Id] = scratch
	h.putChat(scratch)
}

func mergeCall(t *testing.T, srv *httptest.Server, apply bool, token string) (int, chatMerge) {
	t.Helper()
	path := "/api/v1/chats/merge"
	if apply {
		path += "?apply=true"
	}
	status, body := call(t, srv, "POST", path, token, "")
	var m chatMerge
	if status == 200 {
		if err := json.Unmarshal([]byte(body), &m); err != nil {
			t.Fatalf("%s: %v", body, err)
		}
	}
	return status, m
}

func TestMergeFoldsDuplicateChatsOnceAndBacksUpFirst(t *testing.T) {
	h, srv := newTestHubWith(t)
	seedDuplicates(t, h)

	status, plan := mergeCall(t, srv, false, "secret")
	if status != 200 || plan.Applied || len(plan.Groups) != 1 {
		t.Fatalf("dry run: %d %+v", status, plan)
	}
	g := plan.Groups[0]
	if g.Keep != "A" || len(g.Fold) != 2 || g.Active != "b1" || g.Sessions != 4 {
		t.Fatalf("plan %+v", g)
	}
	if len(plan.Titles) != 3 {
		t.Fatalf("titles %+v", plan.Titles)
	}
	h.mu.Lock()
	n := len(h.chats)
	h.mu.Unlock()
	if n != 4 {
		t.Fatalf("a dry run changed the chats: %d", n)
	}

	status, done := mergeCall(t, srv, true, "secret")
	if status != 200 || !done.Applied {
		t.Fatalf("apply: %d %+v", status, done)
	}
	if _, err := os.Stat(done.Backup); err != nil {
		t.Fatalf("no backup: %v", err)
	}

	h.mu.Lock()
	keep := h.chats["A"]
	_, foldedB := h.chats["B"]
	_, scratchKept := h.chats["S"]
	titles := []string{h.sessions["b1"].Title, h.sessions["c1"].Title, h.sessions["t1"].Title}
	projects := h.chatProjects()
	h.mu.Unlock()
	if keep == nil || foldedB || !scratchKept || len(keep.Sessions) != 4 || keep.ActiveSession != "b1" {
		t.Fatalf("after merge: %v folded B %v scratch %v", keep, !foldedB, scratchKept)
	}
	if titles[0] != "Importer" || titles[1] != "Importer" || titles[2] != "Rebuild the CSV parser so quoted commas survive" {
		t.Fatalf("session titles %q", titles)
	}
	if projects["A"] != "p1" || projects["B"] != "" {
		t.Fatalf("project filing %v", projects)
	}
	notes, _ := h.store.ChatNotes("A")
	if len(notes) != 1 || notes[0].Value != "A" {
		t.Fatalf("the kept chat's own note should win: %v", notes)
	}
	list, _ := h.store.NotificationsAfter(h.ownerID, 0, 10)
	if len(list) != 1 || list[0].Chat != "A" {
		t.Fatalf("notification not moved: %+v", list)
	}
	chats, _ := h.store.Chats()
	if len(chats) != 2 {
		t.Fatalf("%d chats stored", len(chats))
	}

	if _, again := mergeCall(t, srv, true, "secret"); again.Applied || len(again.Groups) != 0 || len(again.Titles) != 0 {
		t.Fatalf("a second run changed something: %+v", again)
	}
}
