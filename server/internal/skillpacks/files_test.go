package skillpacks

import (
	"errors"
	"os"
	"path/filepath"
	"runtime"
	"strings"
	"testing"
)

// The path is the only part of this a model controls, so it is the part
// that has to hold.
func TestASkillCanOnlyReadItsOwnFolder(t *testing.T) {
	root := t.TempDir()
	skill := filepath.Join(root, "skills", "polish")
	write(t, filepath.Join(skill, "references", "checklist.md"), "- spacing\n")
	write(t, filepath.Join(root, "secrets.txt"), "not for a skill")

	if got, _, err := ReadFile(skill, "references/checklist.md"); err != nil || !strings.Contains(got, "spacing") {
		t.Fatalf("its own file should be readable: %q %v", got, err)
	}
	for _, bad := range []string{
		"../../secrets.txt",
		"references/../../../secrets.txt",
		"/etc/passwd",
		`..\..\secrets.txt`,
		"~/.ssh/id_rsa",
	} {
		if _, _, err := ReadFile(skill, bad); err == nil {
			t.Errorf("%q should have been refused", bad)
		}
	}
}

// A symlink is ordinary repository content, so a pack could ship one
// pointing anywhere. It must not become a way to read the hub's disk.
func TestASymlinkOutOfTheSkillIsRefused(t *testing.T) {
	if runtime.GOOS == "windows" {
		t.Skip("making a symlink on Windows needs privileges this test should not demand")
	}
	root := t.TempDir()
	skill := filepath.Join(root, "skills", "polish")
	write(t, filepath.Join(skill, "SKILL.md"), skillMD("polish", "Polish an interface until it reads as deliberate."))
	write(t, filepath.Join(root, "secrets.txt"), "not for a skill")
	if err := os.Symlink(filepath.Join(root, "secrets.txt"), filepath.Join(skill, "escape.txt")); err != nil {
		t.Skip(err)
	}
	if _, _, err := ReadFile(skill, "escape.txt"); !errors.Is(err, ErrOutsideSkill) {
		t.Fatalf("a symlink out of the skill must be refused, got %v", err)
	}
}

func TestAFileOverTheLimitComesBackFlagged(t *testing.T) {
	root := t.TempDir()
	write(t, filepath.Join(root, "big.md"), strings.Repeat("x", MaxFileBytes+1024))
	got, truncated, err := ReadFile(root, "big.md")
	if err != nil {
		t.Fatal(err)
	}
	if !truncated {
		t.Error("a cut file must say it was cut")
	}
	if len(got) != MaxFileBytes {
		t.Errorf("got %d bytes, want %d", len(got), MaxFileBytes)
	}
}

func TestBinaryIsRefusedRatherThanReturnedAsRubbish(t *testing.T) {
	root := t.TempDir()
	if err := os.WriteFile(filepath.Join(root, "logo.png"), []byte{0x89, 'P', 'N', 'G', 0x00, 0x01}, 0o644); err != nil {
		t.Fatal(err)
	}
	if _, _, err := ReadFile(root, "logo.png"); !errors.Is(err, ErrNotText) {
		t.Fatalf("err %v", err)
	}
}
