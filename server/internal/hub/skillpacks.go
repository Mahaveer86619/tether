package hub

import (
	"context"
	"encoding/json"
	"fmt"
	"net/http"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"sort"
	"strings"
	"time"

	"github.com/Mahaveer86619/tether/server/internal/skillpacks"
	"github.com/Mahaveer86619/tether/server/internal/skills"
)

// Skill packs on the hub: a few git repositories of skills, checked out
// here, pinned to a commit, and installed into the library so every session
// on every device is offered the same ones. See docs/architecture/skills.md.

const (
	skillPacksKey = "skillpacks"
	// A clone of a large pack is slow but not unbounded.
	packSyncTimeout = 10 * time.Minute
	maxPacks        = 32
)

var packIDRe = regexp.MustCompile(`^[a-z0-9][a-z0-9-]{1,39}$`)

// packIDFor makes an id from a repository URL: the owner is usually noise,
// the name is what a person calls it.
func packIDFor(repo string) string {
	s := strings.TrimSuffix(strings.TrimSuffix(strings.TrimSpace(repo), "/"), ".git")
	if i := strings.LastIndex(s, "/"); i >= 0 {
		s = s[i+1:]
	}
	s = strings.ToLower(s)
	var b strings.Builder
	for _, r := range s {
		switch {
		case r >= 'a' && r <= 'z', r >= '0' && r <= '9':
			b.WriteRune(r)
		case r == '-' || r == '_' || r == '.':
			b.WriteRune('-')
		}
	}
	return strings.Trim(b.String(), "-")
}

type packSyncResult struct {
	Pack      string             `json:"pack"`
	Commit    string             `json:"commit"`
	Added     int                `json:"added"`
	Updated   int                `json:"updated"`
	Unchanged int                `json:"unchanged"`
	Removed   []string           `json:"removed,omitempty"`
	Refused   []skills.Installed `json:"refused,omitempty"`
	Skipped   []string           `json:"skipped,omitempty"`
	Err       string             `json:"error,omitempty"`
}

func (h *Hub) packs() []skillpacks.Pack {
	var out []skillpacks.Pack
	if b, err := h.store.Get(skillPacksKey); err == nil && b != nil {
		_ = json.Unmarshal(b, &out)
	}
	return out
}

// savePacks writes the pack list. Caller holds h.mu.
func (h *Hub) savePacks(list []skillpacks.Pack) error {
	sort.SliceStable(list, func(i, j int) bool { return list[i].ID < list[j].ID })
	b, err := json.Marshal(list)
	if err != nil {
		return err
	}
	return h.store.Put(skillPacksKey, b)
}

func (h *Hub) packDir(id string) string {
	return filepath.Join(h.cfg.DataDir, "skillpacks", id)
}

// addPack records a pack. It is not fetched here: syncPacks does that, so
// adding one answers at once and a slow clone does not hold a request.
func (h *Hub) addPack(p skillpacks.Pack) (skillpacks.Pack, *opError) {
	p.ID = strings.TrimSpace(p.ID)
	p.Repo = strings.TrimSpace(p.Repo)
	if p.ID == "" {
		p.ID = packIDFor(p.Repo)
	}
	switch {
	case p.Repo == "":
		return p, invalid("a pack needs a repo, like https://github.com/owner/name")
	case !strings.HasPrefix(p.Repo, "https://") && !strings.HasPrefix(p.Repo, "http://"):
		return p, invalid("the repo must be an https URL the hub can clone")
	case !packIDRe.MatchString(p.ID):
		return p, invalid("the id must be lower case letters, digits and dashes")
	}
	h.mu.Lock()
	defer h.mu.Unlock()
	list := h.packs()
	if len(list) >= maxPacks {
		return p, invalid(fmt.Sprintf("there are already %d packs", len(list)))
	}
	for _, old := range list {
		if old.ID == p.ID {
			return p, &opError{"exists", "a pack called " + p.ID + " is already here", http.StatusConflict}
		}
	}
	p.Enabled = true
	if err := h.savePacks(append(list, p)); err != nil {
		return p, internalError(err)
	}
	h.audit("skillpacks", "pack", p.ID, "added "+p.Repo, true)
	return p, nil
}

// removePack forgets a pack and the skills it provided.
func (h *Hub) removePack(id string) ([]string, *opError) {
	h.mu.Lock()
	list := h.packs()
	var keep []skillpacks.Pack
	found := false
	for _, p := range list {
		if p.ID == id {
			found = true
			continue
		}
		keep = append(keep, p)
	}
	if !found {
		h.mu.Unlock()
		return nil, &opError{"not_found", "no pack called " + id, http.StatusNotFound}
	}
	err := h.savePacks(keep)
	h.mu.Unlock()
	if err != nil {
		return nil, internalError(err)
	}
	removed, rerr := h.lib().RemovePack(id, time.Now().UnixMilli())
	if rerr != nil {
		return nil, internalError(rerr)
	}
	_ = os.RemoveAll(h.packDir(id))
	h.audit("skillpacks", "pack", id, fmt.Sprintf("removed, with %d skills", len(removed)), true)
	return removed, nil
}

// syncPacks fetches every enabled pack and installs what it holds. It is
// what runs at startup and behind sync_skill_packs.
func (h *Hub) syncPacks(ctx context.Context, only string) []packSyncResult {
	h.mu.Lock()
	list := h.packs()
	h.mu.Unlock()

	var out []packSyncResult
	for i := range list {
		p := list[i]
		if only != "" && p.ID != only {
			continue
		}
		if only == "" && !p.Enabled {
			continue
		}
		res := h.syncOnePack(ctx, &p)
		out = append(out, res)

		h.mu.Lock()
		cur := h.packs()
		for j := range cur {
			if cur[j].ID == p.ID {
				cur[j] = p
			}
		}
		_ = h.savePacks(cur)
		h.mu.Unlock()
	}
	return out
}

func (h *Hub) syncOnePack(ctx context.Context, p *skillpacks.Pack) packSyncResult {
	res := packSyncResult{Pack: p.ID}
	dir := h.packDir(p.ID)
	commit, err := h.fetchPack(ctx, p, dir)
	if err != nil {
		res.Err = err.Error()
		h.log.Warn("skill pack", "pack", p.ID, "err", err)
		return res
	}
	p.Commit, p.SyncedMs = commit, time.Now().UnixMilli()
	res.Commit = commit

	found, skipped, err := skillpacks.Discover(dir, p.Subdir)
	if err != nil {
		res.Err = err.Error()
		return res
	}
	res.Skipped, p.Skipped = skipped, skipped

	now := time.Now().UnixMilli()
	seen := map[string]bool{}
	for _, f := range found {
		seen[f.Name] = true
		s := skills.Skill{
			Name: f.Name, Description: f.Description, Pack: p.ID, Dir: f.Dir, Rel: f.Rel,
			Files: f.Files, UserOnly: f.UserOnly,
			Source: p.Repo + " " + short(commit) + " " + f.Rel,
		}
		done, err := h.lib().Install(s, f.MD, "from "+p.ID+" at "+short(commit), now)
		if err != nil {
			res.Refused = append(res.Refused, skills.Installed{Name: f.Name, Action: "refused", Reason: err.Error()})
			continue
		}
		switch done.Action {
		case "added":
			res.Added++
		case "updated":
			res.Updated++
		case "unchanged", "kept-dismissed":
			res.Unchanged++
		default:
			res.Refused = append(res.Refused, done)
		}
	}
	// A skill dropped from the repository goes from the library too, or a
	// pack could never shed a routine it has retired.
	mine, err := h.lib().FromPack(p.ID)
	if err == nil {
		for _, s := range mine {
			if !seen[s.Name] {
				if gone, err := h.lib().RemoveSkill(s.Name, p.ID, now); err == nil && gone {
					res.Removed = append(res.Removed, s.Name)
				}
			}
		}
	}
	p.Found = len(found)
	h.log.Info("skill pack synced", "pack", p.ID, "commit", short(commit),
		"added", res.Added, "updated", res.Updated, "unchanged", res.Unchanged, "skipped", len(skipped))
	return res
}

// fetchPack clones the pack or brings it up to date, and returns the commit
// it is on. The checkout is shallow: the skills are wanted, not the history.
func (h *Hub) fetchPack(ctx context.Context, p *skillpacks.Pack, dir string) (string, error) {
	ctx, cancel := context.WithTimeout(ctx, packSyncTimeout)
	defer cancel()
	if err := os.MkdirAll(filepath.Dir(dir), 0o755); err != nil {
		return "", err
	}
	git := func(args ...string) (string, error) {
		cmd := exec.CommandContext(ctx, "git", args...)
		out, err := cmd.CombinedOutput()
		if err != nil {
			return "", fmt.Errorf("git %s: %s", strings.Join(args, " "), strings.TrimSpace(string(out)))
		}
		return strings.TrimSpace(string(out)), nil
	}
	if _, err := os.Stat(filepath.Join(dir, ".git")); err != nil {
		args := []string{"clone", "--depth", "1", "--single-branch"}
		if p.Ref != "" {
			args = append(args, "--branch", p.Ref)
		}
		if _, err := git(append(args, p.Repo, dir)...); err != nil {
			_ = os.RemoveAll(dir)
			return "", err
		}
	} else {
		ref := p.Ref
		if ref == "" {
			ref = "HEAD"
		}
		if _, err := git("-C", dir, "fetch", "--depth", "1", "origin", ref); err != nil {
			return "", err
		}
		if _, err := git("-C", dir, "reset", "--hard", "FETCH_HEAD"); err != nil {
			return "", err
		}
	}
	return git("-C", dir, "rev-parse", "HEAD")
}

func short(c string) string {
	if len(c) > 7 {
		return c[:7]
	}
	return c
}

// ---- routes ----

func (h *Hub) skillPackRoutes(mux *http.ServeMux) {
	mux.HandleFunc("GET /api/v1/skillpacks", h.authed(func(w http.ResponseWriter, r *http.Request) {
		h.mu.Lock()
		list := h.packs()
		h.mu.Unlock()
		if list == nil {
			list = []skillpacks.Pack{}
		}
		writePlainJSON(w, map[string]any{"packs": list})
	}))
	mux.HandleFunc("POST /api/v1/skillpacks", h.authed(func(w http.ResponseWriter, r *http.Request) {
		var in skillpacks.Pack
		if json.NewDecoder(http.MaxBytesReader(w, r.Body, maxBody)).Decode(&in) != nil {
			writeError(w, invalid(`send {"repo":"https://github.com/owner/name","id":"name"}`))
			return
		}
		p, err := h.addPack(in)
		if err != nil {
			writeError(w, err)
			return
		}
		writePlainJSON(w, p)
	}))
	mux.HandleFunc("DELETE /api/v1/skillpacks/{id}", h.authed(func(w http.ResponseWriter, r *http.Request) {
		removed, err := h.removePack(r.PathValue("id"))
		if err != nil {
			writeError(w, err)
			return
		}
		writePlainJSON(w, map[string]any{"removed": removed})
	}))
	mux.HandleFunc("POST /api/v1/skillpacks/sync", h.authed(func(w http.ResponseWriter, r *http.Request) {
		writePlainJSON(w, map[string]any{"synced": h.syncPacks(r.Context(), r.URL.Query().Get("pack"))})
	}))
}

// packSyncLoop brings the packs up to date at startup and then daily, so a
// pack that gains a skill is not stuck at whatever it held on the day it
// was added.
func (h *Hub) packSyncLoop(ctx context.Context) {
	h.mu.Lock()
	any := len(h.packs()) > 0
	h.mu.Unlock()
	if any {
		h.syncPacks(ctx, "")
	}
	t := time.NewTicker(24 * time.Hour)
	defer t.Stop()
	for {
		select {
		case <-ctx.Done():
			return
		case <-t.C:
			h.syncPacks(ctx, "")
		}
	}
}
