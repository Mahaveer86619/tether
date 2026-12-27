package skillpacks

import (
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"strings"
	"unicode/utf8"
)

// Reading the files a skill brings with it.
//
// A skill's text points at its own references, checklists and scripts. Those
// are on the hub, and a session asks for one by path. The path is the only
// thing a model controls here, so it is resolved inside the skill's own
// folder and checked after symlinks are followed: a skill is ordinary
// repository content, and a link in one must not become a way to read the
// hub's disk.

const MaxFileBytes = 256 << 10

var (
	ErrOutsideSkill = errors.New("that path is not inside the skill")
	ErrNotText      = errors.New("that file is not text")
)

// ReadFile returns one of a skill's sibling files.
func ReadFile(skillDir, rel string) (string, bool, error) {
	p, err := resolve(skillDir, rel)
	if err != nil {
		return "", false, err
	}
	st, err := os.Stat(p)
	if err != nil {
		return "", false, fmt.Errorf("the skill has no file %s", rel)
	}
	if st.IsDir() {
		return "", false, fmt.Errorf("%s is a folder; name a file in it", rel)
	}
	b, err := os.ReadFile(p)
	if err != nil {
		return "", false, err
	}
	truncated := false
	if len(b) > MaxFileBytes {
		b, truncated = b[:MaxFileBytes], true
	}
	s := string(b)
	if !utf8.ValidString(s) || strings.IndexByte(s, 0) >= 0 {
		return "", false, ErrNotText
	}
	return s, truncated, nil
}

// resolve turns a path from a model into a real one inside skillDir, or
// refuses. Both sides are resolved through symlinks before they are
// compared, so a link inside the skill cannot point out of it.
func resolve(skillDir, rel string) (string, error) {
	rel = strings.TrimSpace(rel)
	if rel == "" {
		return "", errors.New("name the file to read")
	}
	if filepath.IsAbs(rel) || strings.HasPrefix(rel, "~") {
		return "", ErrOutsideSkill
	}
	base, err := filepath.EvalSymlinks(skillDir)
	if err != nil {
		return "", err
	}
	full := filepath.Join(base, filepath.FromSlash(rel))
	real, err := filepath.EvalSymlinks(full)
	if err != nil {
		// It may simply not exist; the cleaned path still has to be inside.
		real = filepath.Clean(full)
	}
	if !within(base, real) {
		return "", ErrOutsideSkill
	}
	return real, nil
}

func within(base, p string) bool {
	rel, err := filepath.Rel(base, p)
	if err != nil {
		return false
	}
	return rel != ".." && !strings.HasPrefix(rel, ".."+string(filepath.Separator))
}
