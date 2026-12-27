package hub

import (
	"os"
	"path/filepath"
	"strings"
	"testing"
	"time"

	"github.com/Mahaveer86619/tether/server/internal/skillpacks"
	"github.com/Mahaveer86619/tether/server/internal/skills"
)

// installPack puts a pack's skills in the library the way a sync does,
// without a git checkout: the fetching is git's business, the installing is
// what has to be right.
func installPack(t *testing.T, h *Hub, id, root string) {
	t.Helper()
	found, _, err := skillpacks.Discover(root, "")
	if err != nil {
		t.Fatalf("discover: %v", err)
	}
	now := time.Now().UnixMilli()
	for _, f := range found {
		s := skills.Skill{Name: f.Name, Description: f.Description, Pack: id, Dir: f.Dir, Rel: f.Rel,
			Files: f.Files, UserOnly: f.UserOnly, Source: "https://example.invalid/" + id + " " + f.Rel}
		if _, err := h.lib().Install(s, f.MD, "from "+id, now); err != nil {
			t.Fatalf("install %s: %v", f.Name, err)
		}
	}
}

func writeSkill(t *testing.T, dir, name, desc string, extra ...string) {
	t.Helper()
	if err := os.MkdirAll(dir, 0o755); err != nil {
		t.Fatal(err)
	}
	md := "---\nname: " + name + "\ndescription: " + desc + "\n" + strings.Join(extra, "\n") +
		"\n---\n\n# " + name + "\n\nDo the thing, check that it was done, then say so plainly.\n"
	if err := os.WriteFile(filepath.Join(dir, "SKILL.md"), []byte(md), 0o644); err != nil {
		t.Fatal(err)
	}
}

func TestAPackSkillIsOfferedOnlyToARequestItFits(t *testing.T) {
	h, _ := newTestHubWith(t)
	root := t.TempDir()
	writeSkill(t, filepath.Join(root, "skills", "fix-layout-shift"), "fix-layout-shift",
		"Fix interfaces that move when they shouldn't: content that jumps when fonts or images arrive, CLS, jumpy content.")
	writeSkill(t, filepath.Join(root, "skills", "write-swift"), "write-swift",
		"How to write modern Swift well: value types, concurrency, actors, generics and Swift Testing.")
	installPack(t, h, "testpack", root)

	fits := h.activeSkillsPrompt("the page keeps jumping when the images load, fix the layout shift")
	if !strings.Contains(fits, "fix-layout-shift") {
		t.Errorf("the skill that fits was not offered: %q", fits)
	}
	if strings.Contains(fits, "write-swift") {
		t.Errorf("an unrelated skill was offered too: %q", fits)
	}

	// The point of the whole arrangement: a request that matches nothing
	// spends no context on skills beyond the one-line pointer.
	none := h.activeSkillsPrompt("what is the capital of France")
	if strings.Contains(none, "fix-layout-shift") || strings.Contains(none, "write-swift") {
		t.Errorf("skills were offered to a request that fits none: %q", none)
	}
	if !strings.Contains(none, "list_skills") {
		t.Errorf("it should still say the skills exist: %q", none)
	}
}

func TestAUserOnlyPackSkillIsNeverOfferedButCanStillBeRead(t *testing.T) {
	h, _ := newTestHubWith(t)
	root := t.TempDir()
	writeSkill(t, filepath.Join(root, "ask-emil"), "ask-emil",
		"Ask which skill or flow fits your situation. A router over the skills in this repo.",
		"disable-model-invocation: true")
	installPack(t, h, "testpack", root)

	if p := h.activeSkillsPrompt("which skill should I use for this animation"); strings.Contains(p, "ask-emil") {
		t.Errorf("a user-only skill was offered by itself: %q", p)
	}
	text, err := callTool(t, h, "read_skill", map[string]any{"name": "ask-emil"})
	if err != nil {
		t.Fatalf("the user must still be able to ask for it by name: %v", err)
	}
	if !strings.Contains(text, "ask-emil") {
		t.Errorf("read_skill gave %q", text)
	}
}

func TestReadSkillPointsAtTheFilesTheSkillBringsAndReadSkillFileOpensThem(t *testing.T) {
	h, _ := newTestHubWith(t)
	root := t.TempDir()
	dir := filepath.Join(root, "skills", "polish")
	writeSkill(t, dir, "polish", "Polish an interface until it reads as deliberate, using the checklist.")
	if err := os.MkdirAll(filepath.Join(dir, "references"), 0o755); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(dir, "references", "checklist.md"), []byte("- spacing scale\n- contrast\n"), 0o644); err != nil {
		t.Fatal(err)
	}
	installPack(t, h, "testpack", root)

	text, err := callTool(t, h, "read_skill", map[string]any{"name": "polish"})
	if err != nil {
		t.Fatal(err)
	}
	if !strings.Contains(text, "references/checklist.md") || !strings.Contains(text, "read_skill_file") {
		t.Fatalf("read_skill must say what the skill brings and how to open it: %q", text)
	}

	got, err := callTool(t, h, "read_skill_file", map[string]any{"name": "polish", "path": "references/checklist.md"})
	if err != nil {
		t.Fatal(err)
	}
	if !strings.Contains(got, "spacing scale") {
		t.Errorf("read_skill_file gave %q", got)
	}

	if _, err := callTool(t, h, "read_skill_file", map[string]any{"name": "polish", "path": "../../../etc/passwd"}); err == nil {
		t.Error("a path outside the skill must be refused")
	}
}

// With packs installed the library is far too big to hand over whole, so
// list_skills is a search, and says what it left out.
func TestListSkillsSearchesRatherThanDumpingTheWholeLibrary(t *testing.T) {
	h, _ := newTestHubWith(t)
	root := t.TempDir()
	writeSkill(t, filepath.Join(root, "fix-layout-shift"), "fix-layout-shift",
		"Fix interfaces that move when they shouldn't: content that jumps as fonts or images arrive.")
	writeSkill(t, filepath.Join(root, "write-swift"), "write-swift",
		"Write modern Swift well: value types, concurrency, actors, generics and Swift Testing.")
	installPack(t, h, "testpack", root)

	got, err := callTool(t, h, "list_skills", map[string]any{"match": "the page jumps about as the images load"})
	if err != nil {
		t.Fatal(err)
	}
	if !strings.Contains(got, "fix-layout-shift") {
		t.Errorf("the skill that fits was not listed: %q", got)
	}
	if strings.Contains(got, "write-swift") {
		t.Errorf("an unrelated skill was listed: %q", got)
	}
	if !strings.Contains(got, "testpack") {
		t.Errorf("a listed skill should say which pack it came from: %q", got)
	}

	none, err := callTool(t, h, "list_skills", map[string]any{"match": "rebook my delayed flight"})
	if err != nil {
		t.Fatal(err)
	}
	if strings.Contains(none, "fix-layout-shift") || strings.Contains(none, "write-swift") {
		t.Errorf("a search matching nothing should list nothing: %q", none)
	}

	all, err := callTool(t, h, "list_skills", map[string]any{})
	if err != nil {
		t.Fatal(err)
	}
	if !strings.Contains(all, "fix-layout-shift") || !strings.Contains(all, "write-swift") {
		t.Errorf("without a match it still lists them: %q", all)
	}
}

func TestAddingAPackChecksItAndNamesItFromTheRepo(t *testing.T) {
	h, _ := newTestHubWith(t)
	p, err := h.addPack(skillpacks.Pack{Repo: "https://github.com/owner/some-skills.git"})
	if err != nil {
		t.Fatalf("%+v", err)
	}
	if p.ID != "some-skills" {
		t.Errorf("id %q", p.ID)
	}
	if !p.Enabled {
		t.Error("a pack that was just added should be on")
	}
	if _, err := h.addPack(skillpacks.Pack{Repo: "https://github.com/owner/some-skills"}); err == nil {
		t.Error("the same pack twice should be refused")
	}
	for _, bad := range []string{"", "git@github.com:owner/name.git", "file:///etc"} {
		if _, err := h.addPack(skillpacks.Pack{Repo: bad, ID: "x" + bad}); err == nil {
			t.Errorf("%q should have been refused", bad)
		}
	}
}
