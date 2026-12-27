// Package skillpacks keeps collections of skills that come from git
// repositories, rather than from this user's own repeated requests.
//
// A pack is a repository pinned to a commit and checked out on the hub. Each
// SKILL.md in it becomes a skill in the library, so every session on every
// device is offered the same ones through the same ranked, on-demand path:
// the hub puts a few names and descriptions in the prompt, and the session
// reads the whole text only when one fits. See docs/architecture/skills.md.
package skillpacks

import (
	"errors"
	"fmt"
	"io/fs"
	"os"
	"path/filepath"
	"sort"
	"strings"
)

// Pack is one repository of skills.
type Pack struct {
	// ID names the checkout directory and the skills' source.
	ID   string `json:"id"`
	Repo string `json:"repo"`
	// Ref is the branch or tag to follow; empty means the default branch.
	Ref string `json:"ref,omitempty"`
	// Commit is what is checked out now, filled in by a sync.
	Commit string `json:"commit,omitempty"`
	// Subdir limits the walk, for a repository that keeps other things too.
	Subdir string `json:"subdir,omitempty"`
	// Enabled packs are the ones whose skills reach a session.
	Enabled bool `json:"enabled"`
	// Why the user added it, shown in lists.
	Note     string `json:"note,omitempty"`
	SyncedMs int64  `json:"syncedMs,omitempty"`
	// Skills found at the last sync, and what could not be used.
	Found   int      `json:"found,omitempty"`
	Skipped []string `json:"skipped,omitempty"`
}

// Found is one SKILL.md discovered in a pack.
type Found struct {
	Name        string
	Description string
	MD          string
	// Dir is the skill's own folder, which may hold the files its text
	// refers to. It is absolute, inside the pack's checkout.
	Dir string
	// Rel is Dir relative to the pack root, which is what a person reads.
	Rel string
	// UserOnly comes from `disable-model-invocation: true`: the skill is for
	// the user to ask for by name and is never offered to a model by itself.
	UserOnly bool
	// Files are the skill's sibling files, relative to Dir.
	Files []string
}

const (
	// A skill from a pack is written by a person and pinned to a commit, so
	// it may be longer than one a model proposes mid-task.
	MaxBytes = 128 << 10
	// Deep trees (a pack with its own tests and fixtures) are not walked for
	// ever; no real pack nests skills this far.
	maxDepth = 8
	// Enough to know what a skill brings with it without listing a repo.
	maxFilesListed = 40
)

var ErrNoSkills = errors.New("no SKILL.md anywhere in the pack")

// Discover walks a checkout and returns every skill in it, by name.
//
// The same SKILL.md is often committed several times over, once per agent
// (.claude/skills/x, .cursor/skills/x, …). Those are the same skill, so the
// shallowest copy wins and the rest are ignored rather than reported as
// conflicts.
func Discover(root, subdir string) ([]Found, []string, error) {
	start := root
	if subdir != "" {
		start = filepath.Join(root, filepath.FromSlash(subdir))
	}
	if _, err := os.Stat(start); err != nil {
		return nil, nil, fmt.Errorf("the pack has no %s", subdir)
	}
	best := map[string]Found{}
	var skipped []string
	err := filepath.WalkDir(start, func(path string, d fs.DirEntry, err error) error {
		if err != nil {
			return nil
		}
		if d.IsDir() {
			if skipDir(d.Name()) {
				return filepath.SkipDir
			}
			if depth(start, path) > maxDepth {
				return filepath.SkipDir
			}
			return nil
		}
		if !strings.EqualFold(d.Name(), "SKILL.md") {
			return nil
		}
		dir := filepath.Dir(path)
		rel, _ := filepath.Rel(root, dir)
		rel = filepath.ToSlash(rel)

		info, err := d.Info()
		if err != nil {
			return nil
		}
		if info.Size() > MaxBytes {
			skipped = append(skipped, fmt.Sprintf("%s: %d KB, over the %d KB limit", rel, info.Size()>>10, MaxBytes>>10))
			return nil
		}
		b, err := os.ReadFile(path)
		if err != nil {
			skipped = append(skipped, rel+": "+err.Error())
			return nil
		}
		md := string(b)
		p, err := parse(md)
		if err != nil {
			skipped = append(skipped, rel+": "+err.Error())
			return nil
		}
		f := Found{Name: p.name, Description: p.description, MD: md, Dir: dir, Rel: rel,
			UserOnly: p.userOnly, Files: siblingFiles(dir)}
		// A shallower path is the canonical copy; ties keep the first seen.
		if old, ok := best[f.Name]; ok && depth(root, old.Dir) <= depth(root, f.Dir) {
			return nil
		}
		best[f.Name] = f
		return nil
	})
	if err != nil {
		return nil, skipped, err
	}
	if len(best) == 0 {
		return nil, skipped, ErrNoSkills
	}
	out := make([]Found, 0, len(best))
	for _, f := range best {
		out = append(out, f)
	}
	sort.Slice(out, func(i, j int) bool { return out[i].Name < out[j].Name })
	sort.Strings(skipped)
	return out, skipped, nil
}

// skipDir leaves out what is never a skill: version control, dependencies,
// build output, and a pack's own test fixtures, which hold copies of real
// skills that would otherwise be imported as if they were real.
func skipDir(name string) bool {
	switch strings.ToLower(name) {
	case ".git", "node_modules", "vendor", "target", "dist", "build", ".venv", "__pycache__",
		"tests", "test", "testdata", "fixtures", "evals", "workspace":
		return true
	}
	return false
}

func depth(root, path string) int {
	rel, err := filepath.Rel(root, path)
	if err != nil {
		return maxDepth + 1
	}
	return len(strings.Split(filepath.ToSlash(rel), "/"))
}

// siblingFiles lists what a skill brings with it: the references, scripts and
// templates its text points at. Only the names, so a session can ask for one
// by path with read_skill_file.
func siblingFiles(dir string) []string {
	var out []string
	_ = filepath.WalkDir(dir, func(path string, d fs.DirEntry, err error) error {
		if err != nil || len(out) >= maxFilesListed {
			return nil
		}
		if d.IsDir() {
			if path != dir && skipDir(d.Name()) {
				return filepath.SkipDir
			}
			return nil
		}
		if strings.EqualFold(d.Name(), "SKILL.md") {
			return nil
		}
		rel, err := filepath.Rel(dir, path)
		if err != nil {
			return nil
		}
		out = append(out, filepath.ToSlash(rel))
		return nil
	})
	sort.Strings(out)
	return out
}
