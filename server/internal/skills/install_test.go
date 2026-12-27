package skills

import (
	"strings"
	"testing"
)

func packSkill(name, desc string) (Skill, string) {
	md := "---\nname: " + name + "\ndescription: " + desc + "\n---\n\nDo the thing, check it was done, then say so plainly.\n"
	return Skill{Name: name, Description: desc, Pack: "testpack", Dir: "/packs/testpack/" + name, Rel: name}, md
}

func TestAPackSkillIsUsableWithoutBeingApprovedOneByOne(t *testing.T) {
	l := NewLibrary(memKV{})
	s, md := packSkill("polish", "Polish an interface until it reads as deliberate.")
	done, err := l.Install(s, md, "from testpack", 1)
	if err != nil {
		t.Fatal(err)
	}
	if done.Action != "added" {
		t.Fatalf("action %q (%s)", done.Action, done.Reason)
	}
	active, err := l.Active()
	if err != nil || len(active) != 1 {
		t.Fatalf("active %d: %v", len(active), err)
	}
	if active[0].Pack != "testpack" || active[0].Dir == "" {
		t.Errorf("the skill should remember where it came from: %+v", active[0])
	}
}

func TestInstallingTwiceChangesNothingTheSecondTime(t *testing.T) {
	l := NewLibrary(memKV{})
	s, md := packSkill("polish", "Polish an interface until it reads as deliberate.")
	if _, err := l.Install(s, md, "n", 1); err != nil {
		t.Fatal(err)
	}
	done, err := l.Install(s, md, "n", 2)
	if err != nil {
		t.Fatal(err)
	}
	if done.Action != "unchanged" {
		t.Errorf("action %q", done.Action)
	}
	got, _ := l.Get("polish")
	if len(got.Versions) != 1 {
		t.Errorf("%d versions, want 1: a sync that changes nothing must not add one", len(got.Versions))
	}
}

func TestANewTextFromThePackBecomesANewVersion(t *testing.T) {
	l := NewLibrary(memKV{})
	s, md := packSkill("polish", "Polish an interface until it reads as deliberate.")
	if _, err := l.Install(s, md, "n", 1); err != nil {
		t.Fatal(err)
	}
	s2, md2 := packSkill("polish", "Polish an interface, now with the spacing rules included.")
	done, err := l.Install(s2, md2+"\nAlso check the spacing scale.\n", "updated upstream", 2)
	if err != nil {
		t.Fatal(err)
	}
	if done.Action != "updated" {
		t.Fatalf("action %q", done.Action)
	}
	got, _ := l.Get("polish")
	if len(got.Versions) != 2 {
		t.Fatalf("%d versions, want 2", len(got.Versions))
	}
	if !strings.Contains(got.Description, "spacing rules") {
		t.Errorf("the description should follow the pack: %q", got.Description)
	}
}

// The user's own skills are theirs. A pack that happens to use the same
// name does not get to replace one.
func TestAPackNeverOverwritesTheUsersOwnSkill(t *testing.T) {
	l := NewLibrary(memKV{})
	mine := "---\nname: polish\ndescription: My own way of polishing things, learned here.\n---\n\nRun the linter, then look at it with fresh eyes.\n"
	if _, err := l.Propose(mine, false, "a request", "me", 1); err != nil {
		t.Fatal(err)
	}
	if _, err := l.Approve("polish", 1); err != nil {
		t.Fatal(err)
	}
	s, md := packSkill("polish", "The pack's quite different idea of polishing.")
	done, err := l.Install(s, md, "n", 2)
	if err != nil {
		t.Fatal(err)
	}
	if done.Action != "refused" {
		t.Fatalf("action %q, want refused", done.Action)
	}
	got, _ := l.Get("polish")
	if !strings.Contains(got.Latest().MD, "fresh eyes") {
		t.Fatal("the user's text was replaced by the pack's")
	}
	if got.Pack != "" {
		t.Error("the user's skill was claimed by a pack")
	}
}

func TestASkillTheUserDismissedStaysHiddenAcrossSyncs(t *testing.T) {
	l := NewLibrary(memKV{})
	s, md := packSkill("noisy", "A skill the user decided they did not want offered.")
	if _, err := l.Install(s, md, "n", 1); err != nil {
		t.Fatal(err)
	}
	if _, err := l.Dismiss("noisy", 1); err != nil {
		t.Fatal(err)
	}
	done, err := l.Install(s, md+"\nNow with an extra step.\n", "upstream change", 2)
	if err != nil {
		t.Fatal(err)
	}
	if done.Action != "kept-dismissed" {
		t.Fatalf("action %q", done.Action)
	}
	active, _ := l.Active()
	for _, a := range active {
		if a.Name == "noisy" {
			t.Fatal("a dismissed skill came back on a sync")
		}
	}
}

func TestRemovingAPackTakesItsSkillsButNotTheUsersCorrections(t *testing.T) {
	l := NewLibrary(memKV{})
	plain, plainMD := packSkill("plain", "An untouched skill that the pack still owns.")
	fixed, fixedMD := packSkill("fixed", "A skill the user corrected after it was installed.")
	if _, err := l.Install(plain, plainMD, "n", 1); err != nil {
		t.Fatal(err)
	}
	if _, err := l.Install(fixed, fixedMD, "n", 1); err != nil {
		t.Fatal(err)
	}
	corrected := strings.Replace(fixedMD, "say so plainly", "say so plainly and link the run", 1)
	if _, err := l.Update("fixed", corrected, "step three was wrong", "me", 2); err != nil {
		t.Fatal(err)
	}

	removed, err := l.RemovePack("testpack", 3)
	if err != nil {
		t.Fatal(err)
	}
	if len(removed) != 1 || removed[0] != "plain" {
		t.Fatalf("removed %v, want just plain", removed)
	}
	if _, err := l.Get("plain"); err == nil {
		t.Error("the untouched skill is still there")
	}
	kept, err := l.Get("fixed")
	if err != nil {
		t.Fatalf("the corrected skill was deleted: %v", err)
	}
	if kept.Pack != "" || !strings.Contains(kept.Source, "kept because you changed it") {
		t.Errorf("a kept skill should say why it survived: %+v", kept.Source)
	}
}

func TestUserOnlySkillsAreNotOffered(t *testing.T) {
	l := NewLibrary(memKV{})
	router, routerMD := packSkill("ask-which", "A router that asks which skill fits the situation.")
	router.UserOnly = true
	normal, normalMD := packSkill("choreograph", "Coordinate several elements that animate together.")
	if _, err := l.Install(router, routerMD, "n", 1); err != nil {
		t.Fatal(err)
	}
	if _, err := l.Install(normal, normalMD, "n", 1); err != nil {
		t.Fatal(err)
	}

	active, _ := l.Active()
	if len(active) != 2 {
		t.Fatalf("list_skills should still show both, got %d", len(active))
	}
	offerable, err := l.Offerable()
	if err != nil {
		t.Fatal(err)
	}
	if len(offerable) != 1 || offerable[0].Name != "choreograph" {
		t.Fatalf("offerable %+v, want only choreograph", offerable)
	}
}
