package hub

import (
	"encoding/json"
	"io"
	"net/http"
	"net/http/httptest"
	"strings"
	"testing"
	"time"

	v1 "github.com/Mahaveer86619/tether/server/gen/tether/v1"
	"github.com/Mahaveer86619/tether/server/internal/store"
)

type polled struct {
	Items []store.Notification `json:"items"`
	Last  int64                `json:"last"`
}

func poll(t *testing.T, base, token, query string) (int, polled) {
	t.Helper()
	req, _ := http.NewRequest("GET", base+"/n/poll"+query, nil)
	if token != "" {
		req.Header.Set("Authorization", "Bearer "+token)
	}
	res, err := http.DefaultClient.Do(req)
	if err != nil {
		t.Fatal(err)
	}
	defer res.Body.Close()
	b, _ := io.ReadAll(res.Body)
	var p polled
	_ = json.Unmarshal(b, &p)
	return res.StatusCode, p
}

func notifyToken(t *testing.T, srv *httptest.Server) string {
	t.Helper()
	return notifyTokenFor(t, srv, "")
}

func notifyTokenFor(t *testing.T, srv *httptest.Server, label string) string {
	t.Helper()
	body0 := ""
	if label != "" {
		body0 = `{"label":"` + label + `"}`
	}
	status, body := call(t, srv, "POST", "/api/v1/notify-token", "secret", body0)
	var got struct{ Token, Tunnel string }
	if status != 200 || json.Unmarshal([]byte(body), &got) != nil || len(got.Token) < 32 {
		t.Fatalf("token: %d %s", status, body)
	}
	return got.Token
}

func TestAFinishedTurnReachesAPollerHoldingTheNotificationToken(t *testing.T) {
	h, srv := newTestHubWith(t)
	token := notifyToken(t, srv)

	// A first poll only says where the log stands.
	if status, p := poll(t, srv.URL, token, ""); status != 200 || len(p.Items) != 0 || p.Last != 0 {
		t.Fatalf("first poll: %d %+v", status, p)
	}

	h.mu.Lock()
	chatWithSession(h, "c1", "s9", "Fix the retries", boolPtr(true))
	say(h, "s9", "I fixed the retries.")
	h.notifyTurnEnded("s9")
	h.mu.Unlock()

	status, p := poll(t, srv.URL, token, "?since=0&wait=1")
	if status != 200 || len(p.Items) != 1 {
		t.Fatalf("poll: %d %+v", status, p)
	}
	n := p.Items[0]
	if n.Kind != "finished" || n.Title != "Fix the retries" || n.Body != "I fixed the retries." || n.Session != "s9" || n.Chat != "c1" {
		t.Errorf("notification: %+v", n)
	}
	if _, again := poll(t, srv.URL, token, "?since="+jsonNum(p.Last)+"&wait=0"); len(again.Items) != 0 {
		t.Errorf("seen already, got %+v", again.Items)
	}
}

func TestAPollWaitsForNewsAndWakesWhenItArrives(t *testing.T) {
	h, srv := newTestHubWith(t)
	token := notifyToken(t, srv)
	done := make(chan polled, 1)
	go func() {
		_, p := poll(t, srv.URL, token, "?since=0&wait=10")
		done <- p
	}()
	time.Sleep(200 * time.Millisecond)
	h.mu.Lock()
	h.notify("approval", "Allow Bash?", "rm -rf build in the repo", "", "s1")
	h.mu.Unlock()
	select {
	case p := <-done:
		if len(p.Items) != 1 || p.Items[0].Kind != "approval" {
			t.Errorf("woke with %+v", p)
		}
	case <-time.After(5 * time.Second):
		t.Fatal("the poll did not wake when a notification arrived")
	}

	start := time.Now()
	_, idle := poll(t, srv.URL, token, "?since="+jsonNum(1)+"&wait=1")
	if len(idle.Items) != 0 || time.Since(start) < 900*time.Millisecond {
		t.Errorf("an idle poll waits out its time: %+v after %v", idle, time.Since(start))
	}
}

func TestOnlyANotificationTokenOpensThePollAndItOpensNothingElse(t *testing.T) {
	_, srv := newTestHubWith(t)
	token := notifyToken(t, srv)
	if status, _ := poll(t, srv.URL, "", "?since=0&wait=0"); status != 401 {
		t.Errorf("no token: %d", status)
	}
	if status, _ := poll(t, srv.URL, "secret", "?since=0&wait=0"); status != 401 {
		t.Errorf("the hub's own token is not a notification token: %d", status)
	}
	if status, _ := call(t, srv, "GET", "/api/v1/state", token, ""); status != 401 {
		t.Errorf("a notification token must not open the API: %d", status)
	}
	if status, _ := poll(t, srv.URL, token, "?since=0&wait=0"); status != 200 {
		t.Errorf("the token should work: %d", status)
	}
	// A new token replaces the old one for the same caller.
	fresh := notifyToken(t, srv)
	if status, _ := poll(t, srv.URL, token, "?since=0&wait=0"); status != 401 {
		t.Errorf("the replaced token still works: %d", status)
	}
	if status, _ := poll(t, srv.URL, fresh, "?since=0&wait=0"); status != 200 {
		t.Errorf("the new token: %d", status)
	}
}

func TestTwoInstallsOfOneKindDoNotTakeEachOthersToken(t *testing.T) {
	_, srv := newTestHubWith(t)
	phone, laptop := notifyTokenFor(t, srv, "phone"), notifyTokenFor(t, srv, "laptop")
	for name, token := range map[string]string{"phone": phone, "laptop": laptop} {
		if status, _ := poll(t, srv.URL, token, "?since=0&wait=0"); status != 200 {
			t.Errorf("%s's token: %d", name, status)
		}
	}
	again := notifyTokenFor(t, srv, "phone")
	if status, _ := poll(t, srv.URL, phone, "?since=0&wait=0"); status != 401 {
		t.Errorf("the phone's old token still works: %d", status)
	}
	if status, _ := poll(t, srv.URL, again, "?since=0&wait=0"); status != 200 {
		t.Errorf("the phone's new token: %d", status)
	}
	if status, _ := poll(t, srv.URL, laptop, "?since=0&wait=0"); status != 200 {
		t.Errorf("the laptop's token was taken: %d", status)
	}
}

func TestTheTunnelListenerLeavesOutTheTextAndServesNothingElse(t *testing.T) {
	h, srv := newTestHubWith(t)
	token := notifyToken(t, srv)
	h.mu.Lock()
	h.notify("finished", "Fix the retries", "the secret details", "", "s1")
	h.mu.Unlock()

	public := httptest.NewServer(h.scopedHandler(true))
	defer public.Close()
	if status, p := poll(t, public.URL, token, "?since=0&wait=0"); status != 200 || len(p.Items) != 1 || p.Items[0].Title != "Fix the retries" || p.Items[0].Body != "" {
		t.Errorf("through the tunnel: %d %+v", status, p)
	}
	for _, path := range []string{"/api/v1/state", "/ws", "/healthz", "/api/v1/hello", "/api/v1/artifacts"} {
		res, err := http.Get(public.URL + path)
		if err != nil {
			t.Fatal(err)
		}
		res.Body.Close()
		if res.StatusCode != 404 && res.StatusCode != 405 {
			t.Errorf("%s answered %d through the tunnel listener", path, res.StatusCode)
		}
	}

	h.cfg.NotifyBodiesOnTunnel = true
	if _, p := poll(t, public.URL, token, "?since=0&wait=0"); len(p.Items) != 1 || p.Items[0].Body != "the secret details" {
		t.Errorf("with bodies on: %+v", p)
	}
}

func TestATaskSessionOfAChatStaysQuiet(t *testing.T) {
	h, srv := newTestHubWith(t)
	token := notifyToken(t, srv)
	agent, ctx := dialAgent(t, h, srv.URL)
	c := postChat(t, srv, "/api/v1/chats", `{"prompt":"lead the work","target":{"node":"laptop","cwd":"/src/tether"}}`)
	nextCommand(t, agent, ctx, isStart)

	h.mu.Lock()
	h.chats[c.Id].Notify = boolPtr(true)
	h.sessions["task1"] = &v1.SessionInfo{Id: "task1", Title: "a task", Node: "laptop"}
	h.link(h.chats[c.Id], "task1", linkStarted)
	h.notifyTurnEnded("task1")
	h.notifyTurnEnded(c.ActiveSession)
	h.mu.Unlock()

	_, p := poll(t, srv.URL, token, "?since=0&wait=0")
	if len(p.Items) != 1 || p.Items[0].Chat != c.Id {
		t.Fatalf("only the lead's turn should notify: %+v", p.Items)
	}
}

func TestAnApprovalNotifiesAndRevokingADropsItsToken(t *testing.T) {
	h, srv := newTestHubWith(t)
	token := notifyToken(t, srv)
	h.mu.Lock()
	chatWithSession(h, "c1", "s9", "Deploy it", nil)
	h.notifyApproval(&v1.ApprovalRequest{ApprovalId: "a1", Session: "s9", ToolName: "Bash"})
	h.notifyApproval(&v1.ApprovalRequest{ApprovalId: "a2", Session: "s9", ToolName: "AskUserQuestion"})
	h.mu.Unlock()
	_, p := poll(t, srv.URL, token, "?since=0&wait=0")
	if len(p.Items) != 2 || p.Items[0].Title != "Allow Bash?" || p.Items[1].Title != "Claude has a question" || p.Items[0].Body != "Deploy it" {
		t.Errorf("approvals: %+v", p.Items)
	}

	h.mu.Lock()
	h.dropNotifyTokens("client:admin")
	h.dropNotifyTokens(strings.Repeat("x", 3))
	h.mu.Unlock()
	if status, _ := poll(t, srv.URL, token, "?since=0&wait=0"); status != 401 {
		t.Errorf("a dropped token still works: %d", status)
	}
}

func TestTheTunnelAddressIsFoundInCloudflaredsOutput(t *testing.T) {
	for line, want := range map[string]string{
		"2026-11-08T05:00:00Z INF |  https://quiet-lake-1234.trycloudflare.com                                     |": "https://quiet-lake-1234.trycloudflare.com",
		"2026-11-08T05:00:00Z INF Requesting new quick Tunnel on trycloudflare.com...":                                "",
		"https://example.com/not-a-tunnel": "",
	} {
		if got := tunnelURLIn(line); got != want {
			t.Errorf("tunnelURLIn(%q) = %q, want %q", line, got, want)
		}
	}
}

func boolPtr(b bool) *bool { return &b }

// chatWithSession puts a chat with one main session in the hub, with no
// agent and no real session behind it. Caller holds h.mu.
func chatWithSession(h *Hub, chat, session, title string, notify *bool) *v1.Chat {
	c := &v1.Chat{Id: chat, Title: title, ActiveSession: session, Notify: notify}
	h.putSession(&v1.SessionInfo{Id: session, Title: title, Node: "laptop", State: v1.SessionState_SESSION_STATE_IDLE})
	_ = h.store.SetTranscriptOffset(session, 0)
	h.chats[chat] = c
	h.link(c, session, linkMain)
	return c
}

// say stores one assistant reply in a session's timeline.
func say(h *Hub, session, text string) {
	h.commit(session, []*v1.TimelineItem{replyItem("m-"+text, 1, text)})
}

func notifications(t *testing.T, h *Hub) []store.Notification {
	t.Helper()
	h.mu.Lock()
	defer h.mu.Unlock()
	list, err := h.store.NotificationsAfter("", 0, 100)
	if err != nil {
		t.Fatal(err)
	}
	return list
}

func TestOnlyAChatWithNotifyOnNotifiesWhenATurnEnds(t *testing.T) {
	h, _ := newTestHubWith(t)
	h.mu.Lock()
	chatWithSession(h, "off", "s-off", "Quiet", boolPtr(false))
	chatWithSession(h, "unset", "s-unset", "Undecided", nil)
	chatWithSession(h, "on", "s-on", "Loud", boolPtr(true))
	h.sessions["loose"] = &v1.SessionInfo{Id: "loose", Title: "Not in a chat", LastPrompt: "go"}
	for _, s := range []string{"s-off", "s-unset", "s-on", "loose"} {
		h.notifyTurnEnded(s)
	}
	h.mu.Unlock()
	got := notifications(t, h)
	if len(got) != 1 || got[0].Chat != "on" {
		t.Fatalf("only the chat with notify on should notify: %+v", got)
	}
}

func TestASessionOutsideAnyChatNeverNotifiesNotEvenForAnApproval(t *testing.T) {
	h, _ := newTestHubWith(t)
	h.mu.Lock()
	h.sessions["loose"] = &v1.SessionInfo{Id: "loose", Title: "run base"}
	h.notifyTurnEnded("loose")
	h.notifyApproval(&v1.ApprovalRequest{ApprovalId: "a1", Session: "loose", ToolName: "Bash"})
	h.mu.Unlock()
	if got := notifications(t, h); len(got) != 0 {
		t.Fatalf("a session in no chat notified: %+v", got)
	}
}

func TestApprovalsAndQuestionsNotifyEvenWhenTheChatIsOff(t *testing.T) {
	h, _ := newTestHubWith(t)
	h.mu.Lock()
	chatWithSession(h, "off", "s-off", "Quiet", boolPtr(false))
	h.notifyApproval(&v1.ApprovalRequest{ApprovalId: "a1", Session: "s-off", ToolName: "Bash"})
	h.notifyApproval(&v1.ApprovalRequest{ApprovalId: "a2", Session: "s-off", ToolName: "AskUserQuestion"})
	h.mu.Unlock()
	got := notifications(t, h)
	if len(got) != 2 || got[0].Kind != "approval" || got[0].Chat != "off" || got[1].Title != "Claude has a question" {
		t.Fatalf("approvals in a chat with notify off: %+v", got)
	}
}

func TestRepeatsFromOneChatFoldIntoOneNotificationWithACount(t *testing.T) {
	h, _ := newTestHubWith(t)
	h.mu.Lock()
	chatWithSession(h, "c1", "s1c", "Run base", boolPtr(true))
	chatWithSession(h, "c2", "s2c", "Other", boolPtr(true))
	for i, text := range []string{"one", "two", "three"} {
		say(h, "s1c", text)
		h.notifyTurnEnded("s1c")
		if i == 0 {
			say(h, "s2c", "elsewhere")
			h.notifyTurnEnded("s2c")
		}
	}
	// An approval in the same chat is its own, never folded.
	h.notifyApproval(&v1.ApprovalRequest{ApprovalId: "a1", Session: "s1c", ToolName: "Bash"})
	h.mu.Unlock()
	byChat := map[string][]store.Notification{}
	for _, n := range notifications(t, h) {
		byChat[n.Chat] = append(byChat[n.Chat], n)
	}
	if len(byChat["c2"]) != 1 || byChat["c2"][0].Count != 1 {
		t.Errorf("another chat is not folded in: %+v", byChat["c2"])
	}
	c1 := byChat["c1"]
	if len(c1) != 2 || c1[0].Kind != "finished" || c1[0].Count != 3 || c1[0].Body != "three" || c1[0].Title != "Run base (3)" || c1[1].Kind != "approval" {
		t.Errorf("c1 should hold one folded notification and the approval: %+v", c1)
	}
}

func TestRepeatsOutsideTheWindowAreNotFolded(t *testing.T) {
	h, _ := newTestHubWith(t)
	h.mu.Lock()
	h.store.AddNotification(store.Notification{AtMs: time.Now().Add(-2 * notifyRepeatWindow).UnixMilli(), Kind: "finished", Title: "Old", Chat: "c1", User: h.ownerID}, notifyKeep)
	h.notifyUser(h.ownerID, "finished", "New", "now", "c1", "s1")
	h.mu.Unlock()
	if got := notifications(t, h); len(got) != 2 || got[1].Count != 1 {
		t.Fatalf("an old one should stay: %+v", got)
	}
}

func TestTheBodyIsTheTurnsFinalReplyNotTextBeforeAToolOrThePrompt(t *testing.T) {
	h, _ := newTestHubWith(t)
	h.mu.Lock()
	chatWithSession(h, "c1", "s1c", "Run base", boolPtr(true))
	h.sessions["s1c"].LastPrompt = "the last prompt"
	h.commit("s1c", []*v1.TimelineItem{
		{ItemId: "u", Kind: &v1.TimelineItem_User{User: &v1.UserText{Text: "the last prompt"}}},
		replyItem("pre", 2, "Let me look at the logs."),
		{ItemId: "tool", Kind: &v1.TimelineItem_Tool{Tool: &v1.ToolCard{ToolUseId: "t1", Name: "Bash"}}},
	})
	// Turn ended on a tool call: no text to show, and not the earlier text or prompt.
	h.notifyTurnEnded("s1c")
	h.commit("s1c", []*v1.TimelineItem{
		replyItem("final", 3, "Found it: the loop never sleeps."),
		{ItemId: "res", Kind: &v1.TimelineItem_Result{Result: &v1.ResultSummary{}}},
	})
	h.notifyTurnEnded("s1c")
	h.mu.Unlock()
	got := notifications(t, h)
	// The first turn ended on a tool, so it had no reply to show; the second
	// folds it in and shows its own final reply.
	if len(got) != 1 || got[0].Count != 2 || got[0].Body != "Found it: the loop never sleeps." {
		t.Fatalf("body: %+v", got)
	}
	if strings.Contains(got[0].Body, "last prompt") || strings.Contains(got[0].Body, "logs") {
		t.Errorf("body leaked the prompt or pre-tool text: %q", got[0].Body)
	}
}

func TestAChatWhoseFlagWasNeverSetIsAskedOnceInTheChat(t *testing.T) {
	h, srv := newTestHubWith(t)
	h.mu.Lock()
	chatWithSession(h, "c1", "s1c", "Run base", nil)
	say(h, "s1c", "done")
	h.notifyTurnEnded("s1c")
	h.notifyTurnEnded("s1c")
	h.mu.Unlock()
	if got := notifications(t, h); len(got) != 0 {
		t.Fatalf("asking is not a notification: %+v", got)
	}
	items, _, err := h.store.ItemsAfter("s1c", 0)
	if err != nil {
		t.Fatal(err)
	}
	asked := 0
	for _, it := range items {
		if p := it.GetNotifyPrompt(); p != nil {
			asked++
			if p.Text != "Turn on notifications for this chat?" {
				t.Errorf("prompt text: %q", p.Text)
			}
		}
	}
	if asked != 1 || h.chats["c1"].Notify != nil || !h.chats["c1"].NotifyAsked {
		t.Fatalf("asked %d times; chat %+v", asked, h.chats["c1"])
	}

	// Answering is the same PATCH the header toggle sends; a later turn notifies.
	if status, body := call(t, srv, "PATCH", "/api/v1/chats/c1", "secret", `{"notify":true}`); status != 200 {
		t.Fatalf("patch: %d %s", status, body)
	}
	h.mu.Lock()
	h.notifyTurnEnded("s1c")
	on := h.chats["c1"].Notify
	h.mu.Unlock()
	if on == nil || !*on || len(notifications(t, h)) != 1 {
		t.Errorf("after turning it on: %v %+v", on, notifications(t, h))
	}
}

func TestANotifyFlagTurnedOffStaysOffAndTheNotifyToolSetsIt(t *testing.T) {
	h, srv := newTestHubWith(t)
	h.mu.Lock()
	chatWithSession(h, "c1", "s1c", "Run base", boolPtr(true))
	h.mu.Unlock()
	_, m := rpc(t, srv, "secret", `{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"set_chat_notify","arguments":{"chat":"c1","on":false}}}`)
	if text := toolText(t, m); !strings.Contains(text, "off") {
		t.Fatalf("set_chat_notify: %s", text)
	}
	h.mu.Lock()
	h.notifyTurnEnded("s1c")
	flag := h.chats["c1"].Notify
	h.mu.Unlock()
	if flag == nil || *flag || len(notifications(t, h)) != 0 {
		t.Errorf("flag %v, notifications %+v", flag, notifications(t, h))
	}
}
