package hub

import (
	"net/http"
	"os"
	"path/filepath"
	"regexp"
	"sort"
	"strings"
	"time"

	"google.golang.org/protobuf/proto"

	v1 "github.com/Mahaveer86619/tether/server/gen/tether/v1"
)

// Repairs for chats an older hub left behind: chats that are one
// conversation split in two, and session titles an agent replaced with a
// prompt the hub wrote. See docs/architecture/chats.md#merging-chats.

type chatMerge struct {
	Applied bool          `json:"applied"`
	Backup  string        `json:"backup,omitempty"`
	Groups  []mergeGroup  `json:"groups"`
	Titles  []titleRepair `json:"titles"`
}

type mergeGroup struct {
	Title    string   `json:"title"`
	Keep     string   `json:"keep"`
	Fold     []string `json:"fold"`
	Active   string   `json:"active"`
	Sessions int      `json:"sessions"`
}

type titleRepair struct {
	Session string `json:"session"`
	From    string `json:"from"`
	To      string `json:"to"`
}

// A clipped long-message note still names its file.
var longNoteFile = regexp.MustCompile(`attached file (message-[\w-]+\.md)`)

// planChatMerge finds chats of one owner with the same name in the same
// folder, and session titles to put back. Scratch chats are never folded:
// each has a folder of its own. Caller holds h.mu.
func (h *Hub) planChatMerge() *chatMerge {
	by := map[string][]*v1.Chat{}
	for _, c := range h.chats {
		f := h.chatFolder(c.Id)
		title := strings.ToLower(strings.TrimSpace(c.Title))
		if title == "" || f.Node == "" || f.Cwd == "" {
			continue
		}
		key := h.chatOwner(c) + "\x00" + title + "\x00" + f.Node + "\x00" + normPath(f.Cwd)
		by[key] = append(by[key], c)
	}
	m := &chatMerge{Groups: []mergeGroup{}, Titles: []titleRepair{}}
	for _, list := range by {
		if len(list) < 2 {
			continue
		}
		sort.Slice(list, func(i, j int) bool {
			if list[i].CreatedMs != list[j].CreatedMs {
				return list[i].CreatedMs < list[j].CreatedMs
			}
			return list[i].Id < list[j].Id
		})
		g := mergeGroup{Title: list[0].Title, Keep: list[0].Id, Active: h.mergedActive(list)}
		for _, c := range list {
			if c != list[0] {
				g.Fold = append(g.Fold, c.Id)
			}
			g.Sessions += len(c.Sessions)
		}
		m.Groups = append(m.Groups, g)
	}
	sort.Slice(m.Groups, func(i, j int) bool { return m.Groups[i].Keep < m.Groups[j].Keep })
	for _, s := range h.sessions {
		if !hubPreamble(s.Title) {
			continue
		}
		// A task is named after its own brief; a session that carries the
		// chat on was sent the conversation, so it takes the chat's name.
		c := h.chats[h.chatOf[s.Id]]
		to := ""
		if c == nil || linkRole(c, s.Id) == linkStarted {
			to = h.longMessageTitle(s)
		}
		if to == "" && c != nil {
			to = c.Title
		}
		if to != "" && to != s.Title {
			m.Titles = append(m.Titles, titleRepair{Session: s.Id, From: s.Title, To: to})
		}
	}
	sort.Slice(m.Titles, func(i, j int) bool { return m.Titles[i].Session < m.Titles[j].Session })
	return m
}

func linkRole(c *v1.Chat, session string) string {
	for _, l := range c.Sessions {
		if l.Session == session {
			return l.Role
		}
	}
	return ""
}

// mergedActive is the session a folded chat carries on in: a live one,
// else the one that moved last. Caller holds h.mu.
func (h *Hub) mergedActive(list []*v1.Chat) string {
	best := list[0].ActiveSession
	var bestInfo *v1.SessionInfo
	for _, c := range list {
		s := h.sessions[c.ActiveSession]
		if s == nil {
			continue
		}
		if bestInfo == nil || live(s.State) && !live(bestInfo.State) ||
			live(s.State) == live(bestInfo.State) && s.UpdatedMs > bestInfo.UpdatedMs {
			best, bestInfo = s.Id, s
		}
	}
	return best
}

// longMessageTitle titles a session from the long message it was sent in
// a file. Caller holds h.mu.
func (h *Hub) longMessageTitle(s *v1.SessionInfo) string {
	m := longNoteFile.FindStringSubmatch(s.Title)
	if m == nil {
		return ""
	}
	list, err := h.store.Artifacts(s.Id, 1000)
	if err != nil {
		return ""
	}
	for _, a := range list {
		if a.Name == m[1] && a.Origin == "attachment" {
			if b, err := os.ReadFile(h.blobPath(a.Sha256)); err == nil {
				return autoTitle(string(b))
			}
		}
	}
	return ""
}

// mergeChats plans the repairs and, with apply, backs the database up and
// makes them. Running it again finds nothing to do. Caller holds h.mu.
func (h *Hub) mergeChats(apply bool) (*chatMerge, *opError) {
	m := h.planChatMerge()
	if !apply || len(m.Groups) == 0 && len(m.Titles) == 0 {
		return m, nil
	}
	dir := filepath.Join(h.cfg.DataDir, "backups")
	if err := os.MkdirAll(dir, 0o700); err != nil {
		return nil, internalError(err)
	}
	m.Backup = filepath.Join(dir, "hub-"+time.Now().Format("20060102-150405")+"-pre-chat-merge.db")
	if err := h.store.Backup(m.Backup); err != nil {
		return nil, internalError(err)
	}
	for _, g := range m.Groups {
		if err := h.foldChats(g); err != nil {
			return nil, err
		}
	}
	for _, t := range m.Titles {
		if s := h.sessions[t.Session]; s != nil {
			next := proto.Clone(s).(*v1.SessionInfo)
			next.Title = t.To
			h.putSession(next)
		}
	}
	m.Applied = true
	return m, nil
}

// foldChats moves g's other chats into the one it keeps. Caller holds h.mu.
func (h *Hub) foldChats(g mergeGroup) *opError {
	keep := h.chats[g.Keep]
	if keep == nil {
		return errChatNotFound
	}
	projects, waits := h.chatProjects(), h.limitWaits()
	for _, id := range g.Fold {
		c := h.chats[id]
		if c == nil {
			continue
		}
		if err := h.store.FoldChat(id, keep.Id); err != nil {
			return internalError(err)
		}
		keep.CreatedMs = min(keep.CreatedMs, c.CreatedMs)
		keep.UpdatedMs = max(keep.UpdatedMs, c.UpdatedMs)
		keep.Archived = keep.Archived && c.Archived
		for _, s := range c.Shares {
			if shareOf(keep, s.User) == "" {
				keep.Shares = append(keep.Shares, s)
			}
		}
		if p := projects[id]; p != "" && projects[keep.Id] == "" {
			projects[keep.Id] = p
		}
		delete(projects, id)
		for i := range waits {
			if waits[i].Chat == id {
				waits[i].Chat = keep.Id
			}
		}
		delete(h.chats, id)
		gone := proto.Clone(c).(*v1.Chat)
		gone.Deleted = true
		h.broadcast(&v1.Frame{Body: &v1.Frame_Chat{Chat: gone}})
	}
	links, err := h.store.ChatLinks(keep.Id)
	if err != nil {
		return internalError(err)
	}
	keep.Sessions = links
	for _, l := range links {
		h.chatOf[l.Session] = keep.Id
	}
	keep.ActiveSession = g.Active
	if e := h.putJSON(chatProjectsKey, projects); e != nil {
		return e
	}
	h.saveLimitWaits(waits)
	h.putChat(keep)
	return nil
}

func (h *Hub) chatMergeRoute(mux *http.ServeMux) {
	mux.HandleFunc("POST /api/v1/chats/merge", h.authed(func(w http.ResponseWriter, r *http.Request) {
		apply := r.URL.Query().Get("apply") == "true"
		h.mu.Lock()
		m, err := h.mergeChats(apply)
		h.mu.Unlock()
		if err != nil {
			writeError(w, err)
			return
		}
		writePlainJSON(w, m)
	}))
}
