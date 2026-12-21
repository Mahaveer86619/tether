package hub

import (
	"net/http"
	"path"
	"sort"
	"strconv"
	"strings"
	"time"
	"unicode"

	"github.com/google/uuid"
	"google.golang.org/protobuf/proto"

	v1 "github.com/Mahaveer86619/tether/server/gen/tether/v1"
	"github.com/Mahaveer86619/tether/server/internal/updates"
)

// Chats are the conversations the app shows; sessions do the work behind
// them. See docs/architecture/chats.md.

const (
	linkMain     = "main"
	linkMoved    = "moved"
	linkFork     = "fork"
	linkStarted  = "started"
	linkLinked   = "linked"
	linkSubagent = "subagent"

	targetAuto   = "auto"
	targetManual = "manual"
	targetClaude = "claude"

	targetResolved  = "resolved"
	targetDetecting = "detecting"

	// The first agent that passes StartRun.system_prompt to Claude Code.
	systemPromptVersion = "0.16.0"

	// How much of the conversation a moved session gets, newest kept.
	handoffBudget = 40_000
	handoffEach   = 4_000
)

// loadChats reads the chats into memory. Caller holds h.mu or is New.
func (h *Hub) loadChats() error {
	chats, err := h.store.Chats()
	if err != nil {
		return err
	}
	for _, c := range chats {
		h.chats[c.Id] = c
		for _, l := range c.Sessions {
			h.chatOf[l.Session] = c.Id
		}
	}
	return nil
}

// chatList is the chats id may see, newest first.
func (h *Hub) chatList(id identity) []*v1.Chat {
	out := make([]*v1.Chat, 0, len(h.chats))
	for _, c := range h.chats {
		if h.can(id, actView, objChat, c.Id) {
			out = append(out, h.chatFor(id, c))
		}
	}
	sort.Slice(out, func(i, j int) bool { return out[i].UpdatedMs > out[j].UpdatedMs })
	return out
}

// putChat stores a chat and tells every client. Caller holds h.mu.
func (h *Hub) putChat(c *v1.Chat) {
	h.chats[c.Id] = c
	if err := h.store.PutChat(c); err != nil {
		h.log.Error("store chat", "chat", c.Id, "err", err)
	}
	h.broadcast(&v1.Frame{Body: &v1.Frame_Chat{Chat: proto.Clone(c).(*v1.Chat)}})
}

// link adds a session to a chat without storing the chat itself; callers
// follow with putChat. Caller holds h.mu.
func (h *Hub) link(c *v1.Chat, session, role string) {
	if h.chatOf[session] == c.Id {
		return
	}
	if other := h.chats[h.chatOf[session]]; other != nil {
		h.unlink(other, session)
		h.putChat(other)
	}
	l := &v1.ChatLink{Session: session, Role: role, LinkedMs: time.Now().UnixMilli()}
	if err := h.store.LinkSession(c.Id, l); err != nil {
		h.log.Error("link session", "chat", c.Id, "session", session, "err", err)
	}
	c.Sessions = append(c.Sessions, l)
	h.chatOf[session] = c.Id
	h.captureMessages(c.Id, session)
}

func (h *Hub) unlink(c *v1.Chat, session string) {
	if err := h.store.UnlinkSession(c.Id, session); err != nil {
		h.log.Error("unlink session", "chat", c.Id, "session", session, "err", err)
	}
	kept := c.Sessions[:0]
	for _, l := range c.Sessions {
		if l.Session != session {
			kept = append(kept, l)
		}
	}
	c.Sessions = kept
	delete(h.chatOf, session)
	if c.ActiveSession == session {
		c.ActiveSession = ""
		if n := len(c.Sessions); n > 0 {
			c.ActiveSession = c.Sessions[n-1].Session
		}
	}
}

// createChat starts a chat of who's with its first session, or makes a chat
// of an existing session. Caller holds h.mu.
func (h *Hub) createChat(who identity, cc *v1.CreateChat, from string) (*v1.Chat, *opError) {
	now := time.Now().UnixMilli()
	c := &v1.Chat{Id: uuid.NewString(), CreatedMs: now, UpdatedMs: now, Owner: firstNonEmpty(who.userID(), h.ownerID)}
	if cc.Session != "" {
		s := h.sessions[cc.Session]
		if s == nil {
			return nil, errNotFound
		}
		if !h.can(who, actUse, objSession, s.Id) {
			return nil, errForbidden
		}
		if existing := h.chats[h.chatOf[cc.Session]]; existing != nil {
			return proto.Clone(existing).(*v1.Chat), nil
		}
		c.Title, c.TitleByUser = firstNonEmpty(strings.TrimSpace(cc.Title), s.Title), cc.Title != ""
		if err := h.nameChat(c); err != nil {
			return nil, err
		}
		c.Profile = firstNonEmpty(s.Profile, cc.Profile, mainProfileID)
		c.Mode = firstNonEmpty(cc.Mode, s.TaskRole, "main")
		c.Target = &v1.ChatTarget{Mode: targetManual, Node: s.Node, Cwd: s.Cwd, Scratch: s.Scratch, State: targetResolved, Reason: "where the session ran"}
		c.ActiveSession = s.Id
		h.link(c, s.Id, linkMain)
		h.putChat(c)
		h.runChatJobs(c)
		return proto.Clone(c).(*v1.Chat), nil
	}
	if strings.TrimSpace(cc.Prompt) == "" {
		return nil, invalid("prompt is empty")
	}
	c.Mode = firstNonEmpty(cc.Mode, "main")
	profile, err := h.resolveProfile(cc.Profile, c.Mode)
	if err != nil {
		return nil, err
	}
	c.Profile = profile.Id
	target, err := h.resolveTarget(h.asUser(c.Owner), cc.Prompt, cc.Target)
	if err != nil {
		return nil, err
	}
	c.Target = target
	c.Title, c.TitleByUser = strings.TrimSpace(cc.Title), strings.TrimSpace(cc.Title) != ""
	if c.Title == "" {
		c.Title = autoTitle(cc.Prompt)
	}
	if err := h.nameChat(c); err != nil {
		return nil, err
	}
	cs := &v1.CreateSession{Node: target.Node, Cwd: target.Cwd, Scratch: target.Scratch, Prompt: cc.Prompt,
		Model: cc.Model, Capability: cc.Capability, PermissionMode: cc.PermissionMode, Attachments: cc.Attachments,
		Profile: profile.Id, TaskRole: c.Mode}
	// The chat must exist before the session so the system prompt can name it.
	h.chats[c.Id] = c
	system := h.chatPromptWith(c, cs.Node, false, cc.Prompt)
	if system == "" && target.State == targetDetecting {
		// An agent too old for a system prompt gets the instructions inline.
		cs.Prompt = detectPrompt(c.Id) + "\n\n---\n\n" + cs.Prompt
	}
	id, err := h.startSession(cs, from, startExtra{systemPrompt: system, clientID: cc.ClientId, as: h.asUser(c.Owner)})
	if err != nil {
		delete(h.chats, c.Id)
		return nil, err
	}
	if s := h.sessions[id]; s != nil {
		c.Profile = firstNonEmpty(s.Profile, c.Profile)
		if s.Title != c.Title {
			next := proto.Clone(s).(*v1.SessionInfo)
			next.Title = c.Title
			h.putSession(next)
		}
	}
	if !c.TitleByUser {
		h.noteTitle(c.Id, c.Title)
	}
	c.ActiveSession = id
	h.link(c, id, linkMain)
	h.putChat(c)
	h.runChatJobs(c)
	return proto.Clone(c).(*v1.Chat), nil
}

// updateChat renames or archives a chat, or sets its notify flag. An empty title hands naming back
// to the title job. Caller holds h.mu.
func (h *Hub) updateChat(id string, u *v1.UpdateChat) (*v1.Chat, *opError) {
	c := h.chats[id]
	if c == nil {
		return nil, errChatNotFound
	}
	if u.Title != nil {
		title := clip(strings.TrimSpace(*u.Title), 120)
		if h.titleTaken(h.chatOwner(c), title, c.Id) {
			return nil, errChatNameTaken
		}
		c.TitleByUser = title != ""
		c.Title = title
	}
	if u.Archived != nil {
		c.Archived = *u.Archived
	}
	if u.Notify != nil {
		on := *u.Notify
		c.Notify = &on
	}
	c.UpdatedMs = max(c.UpdatedMs, time.Now().UnixMilli())
	if u.Title != nil && !c.TitleByUser {
		h.runChatJobs(c)
	}
	h.putChat(c)
	return proto.Clone(c).(*v1.Chat), nil
}

// deleteChat removes a chat and tells every client. Its sessions stay: they
// are listed on their own again. Caller holds h.mu.
func (h *Hub) deleteChat(id string) *opError {
	c := h.chats[id]
	if c == nil {
		return errChatNotFound
	}
	if err := h.store.DeleteChat(id); err != nil {
		return internalError(err)
	}
	for _, l := range c.Sessions {
		if h.chatOf[l.Session] == id {
			delete(h.chatOf, l.Session)
		}
	}
	delete(h.chats, id)
	h.forgetChatProject(id)
	gone := proto.Clone(c).(*v1.Chat)
	gone.Deleted = true
	h.broadcast(&v1.Frame{Body: &v1.Frame_Chat{Chat: gone}})
	return nil
}

var errChatNotFound = &opError{"not_found", "unknown chat", http.StatusNotFound}

// chatSend sends a message to the chat's active session. When that session
// is gone (its folder was cleaned up, say), the chat carries on in a new
// one at its target. Caller holds h.mu.
func (h *Hub) chatSend(id string, m *v1.SendMessage, from string) (string, *opError) {
	c := h.chats[id]
	if c == nil {
		return "", errChatNotFound
	}
	if strings.TrimSpace(m.Text) == "" {
		return "", invalid("message is empty")
	}
	var session string
	var err *opError
	if h.sessions[c.ActiveSession] == nil {
		session, err = h.moveChat(c, c.Target, m.Text, m.Attachments, from, m.ClientId)
	} else {
		m.Session = c.ActiveSession
		session, err = h.sendMessage(m, from)
	}
	if err != nil {
		return "", err
	}
	c.UpdatedMs, c.Archived = time.Now().UnixMilli(), false
	h.putChat(c)
	return session, nil
}

// setChatTarget records where a chat should work and, with move, carries
// the conversation over to a new session there. Caller holds h.mu.
func (h *Hub) setChatTarget(id string, st *v1.SetChatTarget, from string) (*v1.Chat, *opError) {
	c := h.chats[id]
	if c == nil {
		return nil, errChatNotFound
	}
	t := proto.Clone(st.GetTarget()).(*v1.ChatTarget)
	if t == nil || t.Node == "" && !t.Scratch {
		return nil, invalid("a node, or scratch, is required")
	}
	t.Mode = firstNonEmpty(t.Mode, targetManual)
	t.State = targetResolved
	if t.Reason == "" && t.Mode == targetManual {
		t.Reason = "picked by you"
	}
	prev := c.Target
	c.Target = t
	if st.Move {
		if _, err := h.moveChat(c, t, st.Text, nil, from, ""); err != nil {
			c.Target = prev
			return nil, err
		}
	}
	c.UpdatedMs = time.Now().UnixMilli()
	h.putChat(c)
	return proto.Clone(c).(*v1.Chat), nil
}

// moveChat starts a session at target that carries on the conversation,
// and makes it the active one. Caller holds h.mu and saves c.
func (h *Hub) moveChat(c *v1.Chat, t *v1.ChatTarget, text string, attachments []string, from, clientID string) (string, *opError) {
	if t == nil {
		return "", invalid("the chat has no target")
	}
	text = strings.TrimSpace(text)
	if text == "" {
		text = "Carry on with the task from where the conversation above left off."
	}
	prompt := text
	if history := h.handoff(c); history != "" {
		prompt = "This continues an earlier conversation from another Claude Code session, which ran somewhere else. " +
			"Here it is, oldest first:\n\n" + history + "\n\n---\n\n" + text
	}
	cs := &v1.CreateSession{Node: t.Node, Cwd: t.Cwd, Scratch: t.Scratch, Prompt: prompt, Attachments: attachments}
	if s := h.sessions[c.ActiveSession]; s != nil {
		cs.Model = s.Model
	}
	id, err := h.startSession(cs, from, startExtra{systemPrompt: h.chatPromptWith(c, cs.Node, false, text), clientID: clientID, as: h.asUser(h.chatOwner(c))})
	if err != nil {
		return "", err
	}
	if s := h.sessions[id]; s != nil {
		next := proto.Clone(s).(*v1.SessionInfo)
		next.Title, next.LastPrompt = c.Title, text
		if prev := h.sessions[c.ActiveSession]; prev != nil {
			next.Parent, next.Lineage = prev.Id, "move"
		}
		h.putSession(next)
		h.recordLineage(&v1.LineageEvent{Session: id, Parent: c.ActiveSession, Kind: "move", By: from, AtMs: next.CreatedMs, Detail: "chat " + c.Id})
	}
	h.link(c, id, linkMoved)
	c.ActiveSession = id
	return id, nil
}

// handoff is the chat so far as text, trimmed to fit a first message.
func (h *Hub) handoff(c *v1.Chat) string {
	return carryText(h.conversation(c))
}

// linkToChat adds or removes a session by hand. Caller holds h.mu.
func (h *Hub) linkToChat(id string, ls *v1.LinkSession) (*v1.Chat, *opError) {
	c := h.chats[id]
	if c == nil {
		return nil, errChatNotFound
	}
	if ls.Unlink {
		if h.chatOf[ls.Session] != id {
			return nil, errNotFound
		}
		h.unlink(c, ls.Session)
	} else {
		if h.sessions[ls.Session] == nil {
			return nil, errNotFound
		}
		// A session joins a chat only when both are its owner's.
		if h.sessionOwner(h.sessions[ls.Session]) != h.chatOwner(c) {
			return nil, errForbidden
		}
		h.link(c, ls.Session, firstNonEmpty(ls.Role, linkLinked))
	}
	c.UpdatedMs = time.Now().UnixMilli()
	h.putChat(c)
	return proto.Clone(c).(*v1.Chat), nil
}

// chatContext is what was said in a chat plus what jobs made of it.
// Caller holds h.mu.
func (h *Hub) chatContext(id string) (*v1.ChatContext, *opError) {
	c := h.chats[id]
	if c == nil {
		return nil, errChatNotFound
	}
	msgs, err := h.store.ChatMessages(id)
	if err != nil {
		return nil, &opError{"internal", err.Error(), http.StatusInternalServerError}
	}
	notes, err := h.store.ChatNotes(id)
	if err != nil {
		return nil, &opError{"internal", err.Error(), http.StatusInternalServerError}
	}
	return &v1.ChatContext{Chat: proto.Clone(c).(*v1.Chat), Messages: msgs, Notes: notes}, nil
}

// ---- following sessions ----

// noteNewSession links a session that split off from one in a chat: a fork
// or a continue on the hub. Splitting off the active session moves the
// chat along with it. Caller holds h.mu.
func (h *Hub) noteNewSession(s *v1.SessionInfo) {
	if s.Parent == "" || h.chatOf[s.Id] != "" {
		return
	}
	c := h.chats[h.chatOf[s.Parent]]
	if c == nil {
		return
	}
	h.link(c, s.Id, linkFork)
	if c.ActiveSession == s.Parent {
		c.ActiveSession = s.Id
	}
	c.UpdatedMs = time.Now().UnixMilli()
	h.putChat(c)
}

// noteTurnEnded runs a chat's jobs when one of its sessions finishes a
// turn. Caller holds h.mu.
func (h *Hub) noteTurnEnded(session string) {
	h.notifyTurnEnded(session)
	c := h.chats[h.chatOf[session]]
	if c == nil {
		return
	}
	if s := h.sessions[session]; s != nil && s.UpdatedMs > c.UpdatedMs {
		c.UpdatedMs = s.UpdatedMs
	}
	h.runChatJobs(c)
	h.putChat(c)
	if session == c.ActiveSession {
		h.flushLeadWake(c)
	}
	h.reportTask(c, session)
	h.syncAfterTurn(c.Id)
}

// reportTask adds a note to the chat's lead session when a task it started
// finishes a turn: what the task did, in its own last words, so the chat
// shows the result without the lead having to go and read it. The note is
// keyed by the task's last item, so one turn is reported once. Caller holds
// h.mu.
func (h *Hub) reportTask(c *v1.Chat, task string) {
	if !h.workerOf(c, task) || c.ActiveSession == "" || c.ActiveSession == task {
		return
	}
	s := h.sessions[task]
	if s == nil {
		return
	}
	last, err := h.store.LastItemID(task)
	if err != nil || last == "" {
		return
	}
	id := "task:" + task + ":" + last
	if it, _ := h.store.Item(c.ActiveSession, id); it != nil {
		return
	}
	folder := ""
	if s.Cwd != "" {
		folder = path.Base(strings.ReplaceAll(s.Cwd, `\`, "/"))
	}
	rep := &v1.TaskReport{
		Failed:  s.State == v1.SessionState_SESSION_STATE_ERROR,
		Title:   clip(firstNonEmpty(s.Title, "a task"), 120),
		Node:    s.Node,
		Folder:  folder,
		Session: task,
	}
	if rep.Failed {
		rep.Detail = clip(s.Error, 300)
	}
	rep.Blocks, rep.Clipped = h.lastReply(task)
	if reset, hit := h.limitHit(task, s, time.Now()); hit {
		h.recordLimitHit(s.Node, task, reset, time.Now())
		rep.Blocks, rep.Clipped = nil, false
		h.waitForLimit(c, task, rep, id, reset)
	}
	h.commit(c.ActiveSession, []*v1.TimelineItem{{
		ItemId: id, TsMs: time.Now().UnixMilli(), Kind: &v1.TimelineItem_TaskReport{TaskReport: rep},
	}})
	if !rep.Waiting {
		h.wakeLead(c, leadWakeText(rep))
	}
}

// leadWakeText is the message that tells a lead a task it started has ended
// a turn, so it carries on and tells the user without being asked.
func leadWakeText(rep *v1.TaskReport) string {
	state := "finished"
	if rep.Failed {
		state = "failed: " + rep.Detail
	}
	text := "[Tether] A task you started has " + state + ": " + rep.Title + " (" + rep.Node + ", " + rep.Folder + ", session " + rep.Session + ")."
	if body := strings.TrimSpace(blocksText(rep.Blocks)); body != "" {
		text += "\n\nIts last reply:\n" + clip(body, 1500)
	}
	return text + "\n\nTell the user in plain words what it did and what is left."
}

// wakeLead tells the chat's lead a task has ended. A lead in the middle of a
// turn is told when that turn ends. Caller holds h.mu.
func (h *Hub) wakeLead(c *v1.Chat, text string) {
	lead := h.sessions[c.ActiveSession]
	if lead == nil {
		return
	}
	switch lead.State {
	case v1.SessionState_SESSION_STATE_IDLE, v1.SessionState_SESSION_STATE_READY:
		if _, err := h.sendMessage(&v1.SendMessage{Session: lead.Id, Text: text}, "hub"); err != nil {
			h.log.Warn("tell lead about a task", "chat", c.Id, "err", err.Message)
		}
	case v1.SessionState_SESSION_STATE_RUNNING, v1.SessionState_SESSION_STATE_AWAITING_APPROVAL:
		h.leadWake[c.Id] = append(h.leadWake[c.Id], text)
	}
}

// flushLeadWake sends a lead the reports that arrived during its turn, as
// one message. Caller holds h.mu.
func (h *Hub) flushLeadWake(c *v1.Chat) {
	pending := h.leadWake[c.Id]
	if len(pending) == 0 {
		return
	}
	delete(h.leadWake, c.Id)
	text := strings.Join(pending, "\n\n---\n\n")
	if _, err := h.sendMessage(&v1.SendMessage{Session: c.ActiveSession, Text: text}, "hub"); err != nil {
		h.log.Warn("tell lead about tasks", "chat", c.Id, "err", err.Message)
	}
}

// reportLimit is how much of a task's last reply goes into its report, in
// characters of text; the rest is a tap away in the task's own session.
const reportLimit = 6000

// lastReply is a task's last reply as it was drawn (paragraphs, lists, tables,
// code), cut at reportLimit characters between blocks, and whether it was cut.
func (h *Hub) lastReply(task string) ([]*v1.Block, bool) {
	items, err := h.store.RecentItems(task, 40)
	if err != nil {
		return nil, false
	}
	for _, it := range items {
		md, ok := it.Kind.(*v1.TimelineItem_Markdown)
		if !ok || it.ParentToolUseId != "" || len(md.Markdown.Blocks) == 0 {
			continue
		}
		var out []*v1.Block
		used := 0
		for _, bl := range md.Markdown.Blocks {
			n := len(blocksText([]*v1.Block{bl}))
			if used+n > reportLimit && len(out) > 0 {
				return out, true
			}
			out = append(out, bl)
			used += n
		}
		return out, false
	}
	return nil, false
}

// lastAssistantText is what a session last said in a chat's stored context.
func (h *Hub) lastAssistantText(chat, session string) string {
	msgs, err := h.store.ChatMessages(chat)
	if err != nil {
		return ""
	}
	for i := len(msgs) - 1; i >= 0; i-- {
		if m := msgs[i]; m.Session == session && m.Role == "assistant" && strings.TrimSpace(m.Text) != "" {
			return strings.TrimSpace(m.Text)
		}
	}
	return ""
}

// keepMessages stores the user and assistant messages among items, if
// their session is in a chat. Caller holds h.mu.
func (h *Hub) keepMessages(session string, items []*v1.TimelineItem) {
	chat := h.chatOf[session]
	if chat == "" {
		return
	}
	if err := h.store.PutChatMessages(chat, chatMessages(session, items)); err != nil {
		h.log.Error("store chat messages", "chat", chat, "err", err)
	}
}

// captureMessages stores what a session said before it joined a chat.
func (h *Hub) captureMessages(chat, session string) {
	items, _, err := h.store.ItemsAfter(session, 0)
	if err != nil {
		h.log.Error("items", "session", session, "err", err)
		return
	}
	sort.Slice(items, func(i, j int) bool { return items[i].Ord < items[j].Ord })
	if err := h.store.PutChatMessages(chat, chatMessages(session, items)); err != nil {
		h.log.Error("store chat messages", "chat", chat, "err", err)
	}
}

func chatMessages(session string, items []*v1.TimelineItem) []*v1.ChatMessage {
	var out []*v1.ChatMessage
	for _, it := range items {
		// Sub-agents' chatter isn't part of the conversation.
		if it.ParentToolUseId != "" {
			continue
		}
		m := &v1.ChatMessage{Session: session, ItemId: it.ItemId, TsMs: it.TsMs}
		switch k := it.Kind.(type) {
		case *v1.TimelineItem_User:
			if k.User.Queued {
				continue
			}
			m.Role, m.Text = "user", k.User.Text
		case *v1.TimelineItem_Markdown:
			m.Role, m.Text = "assistant", blocksText(k.Markdown.Blocks)
		default:
			continue
		}
		if strings.TrimSpace(m.Text) != "" {
			out = append(out, m)
		}
	}
	return out
}

// ---- system prompt ----

// chatPromptFor is the system prompt for a new session of chat c on node,
// or "" when the node's agent can't pass one on. Caller holds h.mu.
func (h *Hub) chatPromptFor(c *v1.Chat, node string, worker bool) string {
	return h.chatPromptWith(c, node, worker, "")
}

// chatPromptWith is chatPromptFor for a session started by request, so the
// skills it is offered are the ones that fit it.
func (h *Hub) chatPromptWith(c *v1.Chat, node string, worker bool, request string) string {
	if !h.agentAtLeast(node, systemPromptVersion) {
		return ""
	}
	rules := h.rulesPrompt(node, c.Target.GetCwd()) + guidePrompt
	if worker {
		return workerPrompt(c.Id) + " " + filesPrompt + rules
	}
	p := "You are working in a Tether chat (id " + c.Id + "): the user talks to you from the Tether app.\n\n" + h.leadPrompt(c.Id, request) + rules
	if c.Target.GetState() == targetDetecting {
		p += "\n\n" + detectPrompt(c.Id)
	}
	return p
}

// leadPrompt tells the session the user talks to that it leads the chat:
// it can hand work to sessions on the connected machines and answer for
// them. Caller holds h.mu.
func (h *Hub) leadPrompt(chat, request string) string {
	hub := h.hubNode()
	var machines []string
	for _, n := range h.nodes {
		if !n.Online {
			continue
		}
		m := n.Node + " (" + n.Os + ")"
		var with []string
		for _, c := range n.Capabilities {
			if c != "gpu" {
				with = append(with, c)
			}
		}
		if hw := hardwareText(n); hw != "" {
			with = append(with, hw)
		}
		if len(with) > 0 {
			m += " with " + strings.Join(with, ", ")
		}
		if n.Node == hub {
			m += ", the hub's own machine"
		}
		machines = append(machines, m)
	}
	sort.Strings(machines)
	return "You lead this chat. Machines online now: " + strings.Join(machines, "; ") + ". " +
		"Work that belongs on another machine, or that can run in parallel, goes to a session there: call the tether MCP tool start_session with node, cwd, " +
		"chat=\"" + chat + "\", a short title (3 to 6 words, shown in the chat's task list) and a self-contained prompt (the session can't see this conversation). Start independent tasks together, then follow them with " +
		"wait_for_session or read_session. Don't do a delegated task yourself. When sessions finish, tell the user in plain words what each did and what is left. " +
		"Small tasks that need no other machine you simply do here. " + filesPrompt + h.activeSkillsPrompt(request)
}

// filesPrompt is how a file the user asked for reaches them: the agent
// delivers whatever lands in this folder. See docs/plans/deliverables.md.
const filesPrompt = "When you make a file the user asked for (a build, an export, a report, a spreadsheet), copy or write it into .tether/out/ in your working folder; " +
	"Tether delivers it to the user's chat as a file they can download. Say what it is in your reply; don't paste its contents."

// taskTitle is the title of a task session: the one the lead gave, kept short,
// or one made from its prompt, so the task list never shows a long first message.
func taskTitle(given, prompt string) string {
	if t := strings.Join(strings.Fields(given), " "); t != "" {
		if r := []rune(t); len(r) > 60 {
			t = strings.TrimSpace(string(r[:60])) + "…"
		}
		return t
	}
	return autoTitle(prompt)
}

// workerPrompt is for a session the lead started: do the one task and report.
func workerPrompt(chat string) string {
	return "You are a task session in Tether chat " + chat + ", started by the session that leads it. Do the task you were given and nothing more. " +
		"Don't start other sessions. End with a short report for the lead: what you did, the files you changed, and anything it must decide or check."
}

// detectPrompt asks Claude to find out where a chat belongs and report it.
func detectPrompt(chat string) string {
	return "The user didn't say which project or folder this is about, so you were started in an empty scratch folder. " +
		"Before doing the task, work out where it belongs: the user's words, and the tether MCP tools list_nodes and list_sessions " +
		"(recent sessions show the folders the user works in, and on which machine). " +
		"If one place is clearly meant, say which in one line and why. If not, ask the user, listing the likely options, and wait for the answer. " +
		"Then call the tether tool set_chat_target with chat=\"" + chat + "\", node and cwd. Tether carries this conversation over to a new session in that folder, " +
		"so stop after calling it. If the task needs no project (a general question), just answer it here and call set_chat_target with scratch=true."
}

// chatSystemPrompt is the system prompt to resume session with, if it's in
// a chat. Caller holds h.mu.
func (h *Hub) chatSystemPrompt(session string) string {
	c := h.chats[h.chatOf[session]]
	s := h.sessions[session]
	if c == nil || s == nil {
		return ""
	}
	return h.chatPromptFor(c, s.Node, h.workerOf(c, session))
}

// workerOf reports whether the chat's lead started session. Caller holds h.mu.
func (h *Hub) workerOf(c *v1.Chat, session string) bool {
	for _, l := range c.Sessions {
		if l.Session == session {
			return l.Role == "started"
		}
	}
	return false
}

// agentAtLeast reports whether node's agent is version v or newer. Builds
// without a version count as new. Caller holds h.mu.
func (h *Hub) agentAtLeast(node, v string) bool {
	n := h.nodes[node]
	if n == nil {
		return false
	}
	return versionAtLeast(n.AgentVersion, v)
}

// versionAtLeast is updates.AtLeast, except a build without a release
// version (dev, tests) counts as new.
func versionAtLeast(have, want string) bool {
	if _, ok := updates.Parse(have); !ok {
		return true
	}
	return updates.AtLeast(have, want)
}

func parseVersion(s string) ([3]int, bool) {
	return updates.Parse(s)
}

// ---- post-processing ----

// A chatJob derives something from a chat's stored context. Jobs run under
// h.mu after a chat is made and whenever one of its sessions ends a turn,
// so they must be quick; slow ones (a model call) should start a goroutine
// and come back through putChat. A job returns a note to store, or nil.
type chatJob struct {
	kind string
	run  func(h *Hub, c *v1.Chat, msgs []*v1.ChatMessage) *v1.ChatNote
}

var chatJobs = []chatJob{
	{kind: "title", run: titleJob},
	{kind: noteRecap, run: recapJob},
}

func (h *Hub) runChatJobs(c *v1.Chat) {
	msgs, err := h.store.ChatMessages(c.Id)
	if err != nil {
		h.log.Error("chat messages", "chat", c.Id, "err", err)
		return
	}
	for _, j := range chatJobs {
		n := j.run(h, c, msgs)
		if n == nil {
			continue
		}
		n.Kind, n.UpdatedMs = j.kind, time.Now().UnixMilli()
		if err := h.store.PutChatNote(c.Id, n); err != nil {
			h.log.Error("store chat note", "chat", c.Id, "kind", j.kind, "err", err)
		}
	}
}

// titleJob names a chat after its first message, unless the user named it.
func titleJob(h *Hub, c *v1.Chat, msgs []*v1.ChatMessage) *v1.ChatNote {
	first := ""
	for _, m := range msgs {
		if m.Role == "user" {
			first = m.Text
			break
		}
	}
	if first == "" {
		if s := h.sessions[c.ActiveSession]; s != nil {
			first = s.LastPrompt
		}
	}
	title := autoTitle(first)
	if title == "" {
		return nil
	}
	// Only a title this job made is replaced: not the user's, and not the
	// one a session already had when it became a chat.
	if !c.TitleByUser && (c.Title == "" || c.Title == h.chatNote(c.Id, "title")) {
		c.Title = h.uniqueTitle(h.chatOwner(c), title, c.Id)
		return &v1.ChatNote{Value: c.Title}
	}
	return &v1.ChatNote{Value: title}
}

// nameChat refuses a name the user gave that another chat has, and numbers
// a derived one. Caller holds h.mu.
func (h *Hub) nameChat(c *v1.Chat) *opError {
	if c.TitleByUser {
		if h.titleTaken(h.chatOwner(c), c.Title, c.Id) {
			return errChatNameTaken
		}
		return nil
	}
	c.Title = h.uniqueTitle(h.chatOwner(c), c.Title, c.Id)
	return nil
}

func (h *Hub) chatNote(chat, kind string) string {
	notes, err := h.store.ChatNotes(chat)
	if err != nil {
		h.log.Error("chat notes", "chat", chat, "err", err)
	}
	for _, n := range notes {
		if n.Kind == kind {
			return n.Value
		}
	}
	return ""
}

func (h *Hub) noteTitle(chat, title string) {
	if err := h.store.PutChatNote(chat, &v1.ChatNote{Kind: "title", Value: title, UpdatedMs: time.Now().UnixMilli()}); err != nil {
		h.log.Error("store chat note", "chat", chat, "err", err)
	}
}

var errChatNameTaken = &opError{"name_taken", "another chat already has that name", http.StatusConflict}

// titleTaken says whether another of owner's chats has title. Names are
// unique per owner until workspaces scope them. Caller holds h.mu.
func (h *Hub) titleTaken(owner, title, except string) bool {
	key := strings.ToLower(strings.TrimSpace(title))
	if key == "" {
		return false
	}
	for _, c := range h.chats {
		if c.Id != except && h.chatOwner(c) == owner && strings.ToLower(strings.TrimSpace(c.Title)) == key {
			return true
		}
	}
	return false
}

// uniqueTitle is title, or title with the first free " (n)" after it.
// Caller holds h.mu.
func (h *Hub) uniqueTitle(owner, title, except string) string {
	if !h.titleTaken(owner, title, except) {
		return title
	}
	for n := 2; ; n++ {
		if t := title + " (" + strconv.Itoa(n) + ")"; !h.titleTaken(owner, t, except) {
			return t
		}
	}
}

// hubPreamble says whether a title is only the start of a prompt the hub
// wrote, which an agent reports as the title until Claude names the session.
func hubPreamble(title string) bool {
	for _, p := range []string{longNotePrefix, carryMoved, carryRewound, carryHandoff} {
		if strings.HasPrefix(title, p) {
			return true
		}
	}
	return false
}

var titleFiller = []string{"please ", "can you ", "could you ", "would you ", "hey ", "hi ", "hello ", "so ", "ok ", "okay ", "i want you to ", "i need you to ", "help me "}

// autoTitle makes a short title from a first message: its first line or
// sentence, without markdown or politeness, cut at a word.
func autoTitle(text string) string {
	text = strings.TrimSpace(text)
	if strings.HasPrefix(text, longNotePrefix) {
		return "Long message"
	}
	line := ""
	for _, l := range strings.Split(text, "\n") {
		l = strings.TrimSpace(strings.TrimLeft(strings.TrimSpace(l), "#>*-` "))
		if l != "" {
			line = l
			break
		}
	}
	if i := strings.IndexAny(line, ".?!"); i > 12 {
		line = line[:i]
	}
	line = strings.NewReplacer("**", "", "__", "", "`", "").Replace(line)
	for changed := true; changed; {
		changed = false
		for _, f := range titleFiller {
			if len(line) > len(f) && strings.EqualFold(line[:len(f)], f) {
				line, changed = strings.TrimSpace(line[len(f):]), true
			}
		}
	}
	line = strings.TrimRight(line, ",;: ")
	const limit = 60
	if len([]rune(line)) > limit {
		r := []rune(line)[:limit]
		cut := strings.LastIndexFunc(string(r), unicode.IsSpace)
		if cut > limit/2 {
			line = string(r)[:cut]
		} else {
			line = string(r)
		}
		line = strings.TrimRight(line, ",;: ") + "…"
	}
	if line == "" {
		return ""
	}
	r := []rune(line)
	r[0] = unicode.ToUpper(r[0])
	return string(r)
}

func (h *Hub) chatRoutes(mux *http.ServeMux) {
	mux.HandleFunc("GET /api/v1/chats", h.api(func(r *http.Request) (proto.Message, *opError) {
		return &v1.ChatList{Chats: h.chatList(userOf(r))}, nil
	}))
	mux.HandleFunc("POST /api/v1/chats", h.api(func(r *http.Request) (proto.Message, *opError) {
		cc := &v1.CreateChat{}
		if err := decode(r, cc); err != nil {
			return nil, err
		}
		// The project rides in the query, not CreateChat, to keep the contract as it is.
		project := r.URL.Query().Get("project")
		if project != "" && findProject(h.projectList(), project) < 0 {
			return nil, errProjectNotFound
		}
		c, err := h.createChat(userOf(r), cc, clientName(r))
		if err == nil && project != "" {
			err = h.setChatProject(c.Id, project)
		}
		return c, err
	}))
	mux.HandleFunc("PATCH /api/v1/chats/{id}", h.api(func(r *http.Request) (proto.Message, *opError) {
		u := &v1.UpdateChat{}
		if err := decode(r, u); err != nil {
			return nil, err
		}
		return h.updateChat(r.PathValue("id"), u)
	}))
	mux.HandleFunc("DELETE /api/v1/chats/{id}", h.api(func(r *http.Request) (proto.Message, *opError) {
		return &v1.Ack{}, h.deleteChat(r.PathValue("id"))
	}))
	mux.HandleFunc("POST /api/v1/chats/{id}/messages", h.api(func(r *http.Request) (proto.Message, *opError) {
		m := &v1.SendMessage{}
		if err := decode(r, m); err != nil {
			return nil, err
		}
		return ackOf(h.chatSend(r.PathValue("id"), m, clientName(r)))
	}))
	mux.HandleFunc("POST /api/v1/chats/{id}/target", h.api(func(r *http.Request) (proto.Message, *opError) {
		st := &v1.SetChatTarget{}
		if err := decode(r, st); err != nil {
			return nil, err
		}
		return h.setChatTarget(r.PathValue("id"), st, clientName(r))
	}))
	mux.HandleFunc("POST /api/v1/chats/{id}/links", h.api(func(r *http.Request) (proto.Message, *opError) {
		ls := &v1.LinkSession{}
		if err := decode(r, ls); err != nil {
			return nil, err
		}
		return h.linkToChat(r.PathValue("id"), ls)
	}))
	mux.HandleFunc("GET /api/v1/chats/{id}/context", h.api(func(r *http.Request) (proto.Message, *opError) {
		return h.chatContext(r.PathValue("id"))
	}))
	mux.HandleFunc("GET /api/v1/chats/{id}/artifacts", h.api(func(r *http.Request) (proto.Message, *opError) {
		return h.chatFiles(r.PathValue("id"), r)
	}))
	h.deskRoutes(mux)
	h.chatMergeRoute(mux)
	mux.HandleFunc("GET /api/v1/targets", h.api(func(r *http.Request) (proto.Message, *opError) {
		return h.targetSuggestions(userOf(r), r.URL.Query().Get("prompt")), nil
	}))
	mux.HandleFunc("GET /api/v1/profiles", h.api(func(r *http.Request) (proto.Message, *opError) {
		return h.profileCatalog(), nil
	}))
	mux.HandleFunc("PUT /api/v1/profiles", h.api(func(r *http.Request) (proto.Message, *opError) {
		list := &v1.AgentProfileList{}
		if err := decode(r, list); err != nil {
			return nil, err
		}
		if err := h.setProfiles(list); err != nil {
			return nil, err
		}
		return h.profileCatalog(), nil
	}))
	mux.HandleFunc("GET /api/v1/token/status", h.api(func(r *http.Request) (proto.Message, *opError) {
		return h.tokenStatusFor(h.tokenUser(userOf(r))), nil
	}))
	mux.HandleFunc("GET /api/v1/token/events", h.api(func(r *http.Request) (proto.Message, *opError) {
		return h.tokenEventsFor(h.tokenUser(userOf(r))), nil
	}))
	mux.HandleFunc("PUT /api/v1/token/budgets", h.api(func(r *http.Request) (proto.Message, *opError) {
		set := &v1.BudgetSet{}
		if err := decode(r, set); err != nil {
			return nil, err
		}
		return h.setBudgets(userOf(r), set)
	}))
}
