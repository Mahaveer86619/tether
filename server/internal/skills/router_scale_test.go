package skills

import (
	"strings"
	"testing"
)

// The router is easy to get right with three skills and easy to get wrong
// with a hundred. These use a library the size of a real one, with the
// shapes that actually broke it: descriptions that run ten times longer
// than their neighbours, and a crowd of near-identical skills from one
// pack competing on ordinary words.

func skillCorpus() []Skill {
	short := map[string]string{
		"fix-layout-shift":          "Fix interfaces that move when they shouldn't: content that jumps as fonts or images arrive.",
		"accessibility-engineering": "Make an interface usable with a screen reader and a keyboard: labels, focus order, contrast.",
		"write-swift":               "Write modern Swift well: value types, concurrency, actors and Swift Testing.",
		"choreograph":               "Coordinate several elements that animate together so the motion reads as one gesture.",
		"standup-report":            "Collect a standup report from the week's activity and post it.",
		"debugging":                 "Work back from a stack trace or a failing test to the cause.",
	}
	// One pack of near-identical recipes, as a large vendor pack really is.
	recipes := []string{"send-email", "create-form", "collect-form-responses", "share-drive-file",
		"create-calendar-event", "send-chat-message", "create-task-list", "export-sheet",
		"archive-mail", "invite-guests", "rename-document", "list-admin-reports"}

	var out []Skill
	for n, d := range short {
		out = append(out, Skill{Name: n, Description: d, Status: statusActive})
	}
	for _, n := range recipes {
		out = append(out, Skill{Name: "recipe-" + n,
			Description: "Recipe to " + strings.ReplaceAll(n, "-", " ") + " with the Workspace command line tool.",
			Status:      statusActive})
	}
	// The skill whose description is a long list of the situations it is
	// for. This is the one a length-normalised score buries.
	out = append(out, Skill{Name: "impeccable", Status: statusActive,
		Description: "Use when the user wants to design, redesign, shape, critique, audit, polish, clarify, " +
			"distill, harden, optimize, adapt, animate, colorize or otherwise improve a frontend interface. " +
			"Covers websites, landing pages, dashboards, product UI, app shells, components, forms, settings, " +
			"onboarding and empty states. Handles UX review, visual hierarchy, information architecture, " +
			"cognitive load, accessibility, performance, responsive behaviour, theming, anti-patterns, " +
			"typography, spacing, layout, alignment, colour, motion, micro-interactions, UX copy, error " +
			"states, edge cases and reusable design tokens. Also use for bland designs that need to become " +
			"bolder, or loud designs that should become quieter."})
	return out
}

func top(t *testing.T, request string, k int) []string {
	t.Helper()
	var out []string
	for _, m := range Rank(request, skillCorpus(), k) {
		out = append(out, m.Skill.Name)
	}
	return out
}

func has(names []string, want string) bool {
	for _, n := range names {
		if n == want {
			return true
		}
	}
	return false
}

// The regression: a skill with a long trigger list used to lose to any
// terse skill that shared one word, because the score divided by the
// skill's own length. "Bland" appears in one skill in the library; the
// user said it; that skill must be offered.
func TestALongTriggerListIsNotPunishedForBeingThorough(t *testing.T) {
	got := top(t, "make this dashboard look less bland, it needs to be bolder", 3)
	if !has(got, "impeccable") {
		t.Fatalf("offered %v, want impeccable among them", got)
	}
}

// The other half of it: a terse skill must not win on an incidental word.
func TestTheRightSkillBeatsACrowdOfRecipesSharingAWord(t *testing.T) {
	got := top(t, "check this form is usable with a screen reader", 3)
	if len(got) == 0 || got[0] != "accessibility-engineering" {
		t.Fatalf("offered %v, want accessibility-engineering first", got)
	}
}

// A request identified by a single distinctive word is still a request the
// router should answer: the rest of the sentence being unmatched says
// nothing about which skill fits.
func TestOneDistinctiveWordIsEnough(t *testing.T) {
	got := top(t, "summarise yesterday's standup notes", 3)
	if !has(got, "standup-report") {
		t.Fatalf("offered %v, want standup-report among them", got)
	}
}

// The property the whole arrangement rests on: ordinary work that no skill
// is about costs nothing at all.
func TestARequestNoSkillIsAboutIsOfferedNothing(t *testing.T) {
	for _, q := range []string{
		"what is the capital of France",
		"restart the postgres container on the gpu box",
		"my flight is delayed, rebook me",
		"what did I do yesterday",
	} {
		if got := top(t, q, 3); len(got) != 0 {
			t.Errorf("%q was offered %v, want nothing", q, got)
		}
	}
}

func TestRankNeverReturnsMoreThanAsked(t *testing.T) {
	if got := top(t, "design the dashboard layout and animate the form", 3); len(got) > 3 {
		t.Fatalf("got %d, want at most 3", len(got))
	}
}
