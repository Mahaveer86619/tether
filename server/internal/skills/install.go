package skills

import (
	"errors"
	"fmt"
	"strings"
)

// Installing skills that come from a pack rather than from this user.
//
// These differ from a proposed skill in three ways: they are written by a
// person and pinned to a commit, so they are trusted enough to be active
// without the user approving each one; they can be long; and they are owned
// by their pack, so a later sync replaces them and removing the pack removes
// them. What is never touched is a skill the user wrote or dismissed.

// Installed says what a sync did to one skill, for the report a user reads.
type Installed struct {
	Name   string
	Action string // added, updated, unchanged, kept-dismissed, refused
	Reason string
}

// Install adds or updates one pack skill. A name already held by the user's
// own skill is refused rather than overwritten, and a pack skill the user
// dismissed stays dismissed.
func (l *Library) Install(s Skill, md, note string, now int64) (Installed, error) {
	if s.Pack == "" {
		return Installed{}, errors.New("an installed skill must name its pack")
	}
	if !nameRe.MatchString(s.Name) {
		return Installed{Name: s.Name, Action: "refused", Reason: "the name is not lower case letters, digits and dashes"}, nil
	}
	md = strings.TrimSpace(md)
	l.mu.Lock()
	defer l.mu.Unlock()

	old, err := l.get(s.Name)
	switch {
	case errors.Is(err, ErrNotFound):
		s.Status = statusActive
		s.Versions = []Version{{N: 1, MD: md, Note: note, By: s.Pack, AtMs: now}}
		if err := l.put(s, now); err != nil {
			return Installed{}, err
		}
		return Installed{Name: s.Name, Action: "added"}, nil
	case err != nil:
		return Installed{}, err
	}

	if old.Pack == "" {
		return Installed{Name: s.Name, Action: "refused",
			Reason: "the user already has a skill with this name; the pack's copy is left out"}, nil
	}
	if old.Pack != s.Pack {
		return Installed{Name: s.Name, Action: "refused",
			Reason: fmt.Sprintf("%s already provides this skill", old.Pack)}, nil
	}
	if old.Latest().MD == md {
		// Keep the rest of the record current even when the text has not
		// moved: a skill can change folder without changing a word.
		if old.Dir != s.Dir || old.UserOnly != s.UserOnly || old.Source != s.Source {
			old.Dir, old.Rel, old.UserOnly, old.Source, old.Files = s.Dir, s.Rel, s.UserOnly, s.Source, s.Files
			if err := l.put(old, now); err != nil {
				return Installed{}, err
			}
		}
		return Installed{Name: s.Name, Action: "unchanged"}, nil
	}

	old.Description, old.Dir, old.Rel, old.UserOnly, old.Source, old.Files = s.Description, s.Dir, s.Rel, s.UserOnly, s.Source, s.Files
	old.Versions = append(old.Versions, Version{N: old.Latest().N + 1, MD: md, Note: note, By: s.Pack, AtMs: now})
	if err := l.put(old, now); err != nil {
		return Installed{}, err
	}
	if old.Status == statusDismissed {
		return Installed{Name: s.Name, Action: "kept-dismissed",
			Reason: "the user dismissed this skill; the new text is stored but it stays hidden"}, nil
	}
	return Installed{Name: s.Name, Action: "updated"}, nil
}

// RemovePack forgets every skill a pack provided, and returns their names. A
// skill the user has since corrected is kept: their work is not a pack's to
// delete.
func (l *Library) RemovePack(pack string, now int64) ([]string, error) {
	l.mu.Lock()
	defer l.mu.Unlock()
	names, err := l.names()
	if err != nil {
		return nil, err
	}
	var removed, keep []string
	for _, n := range names {
		s, err := l.get(n)
		if err != nil || s.Pack != pack {
			keep = append(keep, n)
			continue
		}
		if userEdited(s) {
			s.Pack, s.Dir, s.Rel, s.Files = "", "", "", nil
			s.Source = "was " + pack + ", kept because you changed it"
			if err := l.put(s, now); err != nil {
				return nil, err
			}
			keep = append(keep, n)
			continue
		}
		if err := l.kv.Put(skillKey(n), nil); err != nil {
			return nil, err
		}
		removed = append(removed, n)
	}
	if err := l.putNames(keep); err != nil {
		return nil, err
	}
	return removed, nil
}

// RemoveSkill forgets one skill a pack provided, when the pack no longer
// has it. It returns false without touching anything if the user has since
// corrected it: a pack may retire its own routine, not the user's edit of it.
func (l *Library) RemoveSkill(name, pack string, now int64) (bool, error) {
	l.mu.Lock()
	defer l.mu.Unlock()
	s, err := l.get(name)
	if err != nil || s.Pack != pack {
		return false, err
	}
	if userEdited(s) {
		s.Pack, s.Dir, s.Rel, s.Files = "", "", "", nil
		s.Source = "was " + pack + ", kept because you changed it"
		return false, l.put(s, now)
	}
	if err := l.kv.Put(skillKey(name), nil); err != nil {
		return false, err
	}
	names, err := l.names()
	if err != nil {
		return false, err
	}
	keep := names[:0]
	for _, n := range names {
		if n != name {
			keep = append(keep, n)
		}
	}
	return true, l.putNames(keep)
}

// FromPack returns the skills one pack provides.
func (l *Library) FromPack(pack string) ([]Skill, error) {
	all, err := l.List()
	if err != nil {
		return nil, err
	}
	var out []Skill
	for _, s := range all {
		if s.Pack == pack {
			out = append(out, s)
		}
	}
	return out, nil
}

// userEdited is true once a version was written by someone other than the
// pack, which is how a correction through update_skill shows up.
func userEdited(s Skill) bool {
	for _, v := range s.Versions {
		if v.By != s.Pack {
			return true
		}
	}
	return false
}
