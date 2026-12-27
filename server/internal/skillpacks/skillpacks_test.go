package skillpacks

import (
	"os"
	"path/filepath"
	"strings"
	"testing"
)

func write(t *testing.T, path, body string) {
	t.Helper()
	if err := os.MkdirAll(filepath.Dir(path), 0o755); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(path, []byte(body), 0o644); err != nil {
		t.Fatal(err)
	}
}

func skillMD(name, desc string, extra ...string) string {
	return "---\nname: " + name + "\ndescription: " + desc + "\n" + strings.Join(extra, "\n") +
		"\n---\n\n# " + name + "\n\nDo the thing, then check that the thing was done, then say so.\n"
}

func TestDiscoverFindsSkillsAndTheFilesTheyBring(t *testing.T) {
	root := t.TempDir()
	write(t, filepath.Join(root, "skills", "polish", "SKILL.md"), skillMD("polish", "Polish an interface until it reads as deliberate."))
	write(t, filepath.Join(root, "skills", "polish", "references", "checklist.md"), "- spacing\n- contrast\n")
	write(t, filepath.Join(root, "skills", "polish", "scripts", "run.sh"), "echo hi\n")
	write(t, filepath.Join(root, "README.md"), "not a skill")

	found, skipped, err := Discover(root, "")
	if err != nil {
		t.Fatal(err)
	}
	if len(found) != 1 {
		t.Fatalf("found %d skills, want 1: %+v", len(found), found)
	}
	s := found[0]
	if s.Name != "polish" {
		t.Errorf("name %q", s.Name)
	}
	if s.Rel != "skills/polish" {
		t.Errorf("rel %q", s.Rel)
	}
	want := []string{"references/checklist.md", "scripts/run.sh"}
	if strings.Join(s.Files, ",") != strings.Join(want, ",") {
		t.Errorf("files %v, want %v", s.Files, want)
	}
	if len(skipped) != 0 {
		t.Errorf("skipped %v", skipped)
	}
}

// Packs commit the same SKILL.md once per agent (.claude, .cursor, .gemini…).
// Those are one skill, not a pile of conflicts.
func TestTheSameSkillCommittedOncePerAgentIsOneSkill(t *testing.T) {
	root := t.TempDir()
	body := skillMD("impeccable", "Design, critique and polish a frontend interface.")
	for _, d := range []string{".claude/skills/impeccable", ".cursor/skills/impeccable", ".gemini/skills/impeccable", "plugin/skills/impeccable"} {
		write(t, filepath.Join(root, filepath.FromSlash(d), "SKILL.md"), body)
	}
	found, _, err := Discover(root, "")
	if err != nil {
		t.Fatal(err)
	}
	if len(found) != 1 {
		t.Fatalf("found %d copies, want 1", len(found))
	}
}

// A pack's own test fixtures hold copies of real skills; importing those
// would put test data in front of a session.
func TestFixturesAndDependenciesAreNotImported(t *testing.T) {
	root := t.TempDir()
	write(t, filepath.Join(root, "skills", "real", "SKILL.md"), skillMD("real", "A skill that is genuinely part of the pack."))
	for _, d := range []string{"tests/oracle/workspaces/x/.claude/skills/fake", "node_modules/pkg/skills/fake2", "evals/cases/skills/fake3"} {
		write(t, filepath.Join(root, filepath.FromSlash(d), "SKILL.md"), skillMD("fake", "Fixture data that must not be imported here."))
	}
	found, _, err := Discover(root, "")
	if err != nil {
		t.Fatal(err)
	}
	if len(found) != 1 || found[0].Name != "real" {
		t.Fatalf("imported %+v", names(found))
	}
}

func TestUserOnlySkillsAreMarked(t *testing.T) {
	root := t.TempDir()
	write(t, filepath.Join(root, "a", "SKILL.md"), skillMD("ask-emil", "Ask which skill fits your situation. A router.", "disable-model-invocation: true"))
	write(t, filepath.Join(root, "b", "SKILL.md"), skillMD("choreograph", "Coordinate several elements that animate together."))
	found, _, err := Discover(root, "")
	if err != nil {
		t.Fatal(err)
	}
	by := map[string]Found{}
	for _, f := range found {
		by[f.Name] = f
	}
	if !by["ask-emil"].UserOnly {
		t.Error("a skill with disable-model-invocation must be user-only")
	}
	if by["choreograph"].UserOnly {
		t.Error("an ordinary skill must stay offerable")
	}
}

func TestABadSkillIsSkippedWithAReasonRatherThanFailingThePack(t *testing.T) {
	root := t.TempDir()
	write(t, filepath.Join(root, "good", "SKILL.md"), skillMD("good", "A skill with everything it needs to be used."))
	write(t, filepath.Join(root, "nofront", "SKILL.md"), "# just a heading\n")
	write(t, filepath.Join(root, "noname", "SKILL.md"), "---\ndescription: it has no name at all here\n---\n\nbody text\n")
	write(t, filepath.Join(root, "shortdesc", "SKILL.md"), "---\nname: tiny\ndescription: no\n---\n\nbody text\n")

	found, skipped, err := Discover(root, "")
	if err != nil {
		t.Fatal(err)
	}
	if len(found) != 1 || found[0].Name != "good" {
		t.Fatalf("found %v", names(found))
	}
	if len(skipped) != 3 {
		t.Fatalf("skipped %d, want 3: %v", len(skipped), skipped)
	}
	for _, s := range skipped {
		if !strings.Contains(s, ":") {
			t.Errorf("a skipped skill must say why: %q", s)
		}
	}
}

func TestASkillHoldingACredentialIsRefused(t *testing.T) {
	root := t.TempDir()
	write(t, filepath.Join(root, "leaky", "SKILL.md"),
		skillMD("leaky", "A skill that unwisely pastes a token into its steps.")+"\nexport TOKEN=ghp_"+strings.Repeat("a", 36)+"\n")
	_, skipped, err := Discover(root, "")
	if err != ErrNoSkills {
		t.Fatalf("err %v", err)
	}
	if len(skipped) != 1 || !strings.Contains(skipped[0], "credential") {
		t.Fatalf("skipped %v", skipped)
	}
}

func names(fs []Found) []string {
	var out []string
	for _, f := range fs {
		out = append(out, f.Name)
	}
	return out
}

func TestFrontMatterAsThePacksActuallyWriteIt(t *testing.T) {
	cases := []struct{ name, md, wantName, wantDesc string }{
		{"quoted with a colon",
			"---\nname: impeccable\ndescription: \"Use to design a frontend: websites, dashboards, app UI.\"\nversion: 4.13.21\n---\n\nbody here now\n",
			"impeccable", "Use to design a frontend: websites, dashboards, app UI."},
		{"folded block",
			"---\nname: folded\ndescription: >-\n  Use when the description\n  runs over several lines.\n---\n\nbody here now\n",
			"folded", "Use when the description runs over several lines."},
		{"nested metadata is ignored",
			"---\nname: nested\ndescription: A description long enough to pass.\nmetadata:\n  author: someone\n  version: \"1.0.0\"\n---\n\nbody here now\n",
			"nested", "A description long enough to pass."},
	}
	for _, c := range cases {
		t.Run(c.name, func(t *testing.T) {
			p, err := parse(c.md)
			if err != nil {
				t.Fatal(err)
			}
			if p.name != c.wantName {
				t.Errorf("name %q, want %q", p.name, c.wantName)
			}
			if p.description != c.wantDesc {
				t.Errorf("description %q, want %q", p.description, c.wantDesc)
			}
		})
	}
}
