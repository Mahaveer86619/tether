package hub

import (
	"strings"
	"testing"
	"time"
)

func give(t *testing.T, h *Hub, f feedback) feedback {
	t.Helper()
	h.mu.Lock()
	defer h.mu.Unlock()
	got, err := h.addFeedback(f, "tester")
	if err != nil {
		t.Fatalf("addFeedback: %s", err.Message)
	}
	return got
}

func TestFeedbackIsKeptAndListedNewestFirst(t *testing.T) {
	h, _ := newTestHubWith(t)
	give(t, h, feedback{Kind: "friction", Title: "one call became three", Detail: "I wanted one file and made a job", Tool: "start_job"})
	give(t, h, feedback{Kind: "praise", Title: "run is the right shape", Detail: "One call, both streams, nothing left behind"})

	h.mu.Lock()
	list := h.feedbackList()
	h.mu.Unlock()
	if len(list) != 2 {
		t.Fatalf("%d kept, want 2", len(list))
	}
	if list[0].Title != "run is the right shape" {
		t.Errorf("newest first: got %q", list[0].Title)
	}
	if list[0].ID == "" || list[0].Ms == 0 || list[0].By != "tester" {
		t.Errorf("feedback is missing its id, time or reporter: %+v", list[0])
	}
	if list[0].Severity != "medium" {
		t.Errorf("severity should default to medium, got %q", list[0].Severity)
	}

	text, err := callTool(t, h, "list_feedback", map[string]any{})
	if err != nil {
		t.Fatal(err)
	}
	if !strings.Contains(text, "2 pieces of feedback, 2 not yet reviewed") {
		t.Errorf("list_feedback said %q", text)
	}
}

func TestFeedbackNeedsAKindATitleAndADetail(t *testing.T) {
	h, _ := newTestHubWith(t)
	h.mu.Lock()
	defer h.mu.Unlock()
	for _, bad := range []feedback{
		{Kind: "friction", Title: "", Detail: "x"},
		{Kind: "friction", Title: "x", Detail: ""},
		{Kind: "", Title: "x", Detail: "x"},
		{Kind: "rant", Title: "x", Detail: "x"},
	} {
		if _, err := h.addFeedback(bad, "tester"); err == nil {
			t.Errorf("%+v should have been refused", bad)
		}
	}
}

// Feedback is written by a model mid-task, so it carries whatever was on
// screen. Nothing unmasked may be stored, because it may later be filed.
func TestASecretInFeedbackIsMaskedBeforeItIsStored(t *testing.T) {
	h, _ := newTestHubWith(t)
	got := give(t, h, feedback{
		Kind:   "bug",
		Title:  "the call failed",
		Detail: "I ran it with API_TOKEN=sk-live-9f3a2b7c and it still said 401",
	})
	if strings.Contains(got.Detail, "sk-live-9f3a2b7c") {
		t.Fatalf("the secret was stored as it was: %q", got.Detail)
	}
	h.mu.Lock()
	stored := h.feedbackList()[0].Detail
	h.mu.Unlock()
	if strings.Contains(stored, "sk-live-9f3a2b7c") {
		t.Fatalf("the secret reached the store: %q", stored)
	}
}

func TestFeedbackIsNotFiledAnywhereUnlessTheUserConfiguredIt(t *testing.T) {
	h, _ := newTestHubWith(t)
	if h.cfg.FeedbackRepo != "" || h.cfg.FeedbackToken != "" {
		t.Fatal("filing feedback to a repository must be off until the user turns it on")
	}
	got := give(t, h, feedback{Kind: "idea", Title: "x", Detail: "y"})
	if got.Issue != "" {
		t.Errorf("nothing should have been filed: %q", got.Issue)
	}
	text, err := callTool(t, h, "give_feedback", map[string]any{"kind": "idea", "title": "a", "detail": "b"})
	if err != nil {
		t.Fatal(err)
	}
	if strings.Contains(strings.ToLower(text), "filed in") {
		t.Errorf("the answer should not promise filing when it is off: %q", text)
	}
}

func TestOnlyNewFeedbackGoesIntoAReview(t *testing.T) {
	h, _ := newTestHubWith(t)
	old := give(t, h, feedback{Kind: "friction", Title: "already read", Detail: "x"})
	h.mu.Lock()
	list := h.feedbackList()
	for i := range list {
		if list[i].ID == old.ID {
			list[i].ReviewedBy = "r1"
		}
	}
	_ = h.saveFeedback(list)
	h.mu.Unlock()
	give(t, h, feedback{Kind: "bug", Title: "not read yet", Detail: "y"})

	h.mu.Lock()
	pending := h.unreviewed()
	h.mu.Unlock()
	if len(pending) != 1 || pending[0].Title != "not read yet" {
		t.Fatalf("unreviewed: %+v", pending)
	}

	text, err := callTool(t, h, "list_feedback", map[string]any{"only_new": true})
	if err != nil {
		t.Fatal(err)
	}
	if strings.Contains(text, "already read") {
		t.Errorf("only_new should not list what was reviewed: %q", text)
	}
}

func TestAReviewWithNothingNewIsRefusedRatherThanRunEmpty(t *testing.T) {
	h, _ := newTestHubWith(t)
	if _, err := h.reviewFeedback("test"); err == nil {
		t.Fatal("a review with no new feedback should say so")
	} else if err.Code != "nothing_to_do" {
		t.Errorf("code %q, want nothing_to_do", err.Code)
	}
}

func TestTheWeeklyReviewOnlyRunsOnItsDayAndOnlyWhenTurnedOn(t *testing.T) {
	h, _ := newTestHubWith(t)
	give(t, h, feedback{Kind: "friction", Title: "x", Detail: "y"})
	sat := time.Date(2026, 12, 26, 3, 0, 0, 0, time.UTC) // a Saturday
	wed := sat.AddDate(0, 0, -3)

	// Off by default: nothing happens on any day.
	h.maybeReview(sat)
	h.mu.Lock()
	ran := h.lastReviewMs
	h.mu.Unlock()
	if ran != 0 {
		t.Fatal("the weekly review ran while it was turned off")
	}

	h.mu.Lock()
	h.cfg.FeedbackReview = true
	h.mu.Unlock()
	h.maybeReview(wed)
	h.mu.Lock()
	ran = h.lastReviewMs
	h.mu.Unlock()
	if ran != 0 {
		t.Error("the review ran on a Wednesday; its day is Saturday")
	}
}

func TestTheReviewBriefCarriesTheFeedbackAndAsksForApprovableChanges(t *testing.T) {
	pending := []feedback{
		{Kind: "friction", Severity: "high", Title: "three calls to read a file", Detail: "start_job then wait then logs", Tool: "start_job", Ms: time.Now().UnixMilli()},
		{Kind: "praise", Severity: "low", Title: "run is right", Detail: "one call", Ms: time.Now().UnixMilli()},
	}
	brief := feedbackBrief("rep1", pending, insightStats{}, nil)
	for _, want := range []string{"rep1", "three calls to read a file", "about start_job", "friction (high)", "save_insight", "Nothing you write is applied"} {
		if !strings.Contains(brief, want) {
			t.Errorf("the brief does not hold %q", want)
		}
	}
}
