package hub

import (
	"encoding/json"
	"net/http"
	"net/http/httptest"
	"strings"
	"sync"
	"testing"
)

// fakeGitHub stands in for the API: it records what the hub did to each
// issue, so a test can assert on comments, labels and closes.
type fakeGitHub struct {
	srv *httptest.Server

	mu       sync.Mutex
	issues   map[int]*ghIssue
	comments map[int][]string
	closes   map[int]string
	labels   map[int][]string
	created  []map[string]any
}

func newFakeGitHub(t *testing.T, h *Hub, issues ...ghIssue) *fakeGitHub {
	t.Helper()
	f := &fakeGitHub{issues: map[int]*ghIssue{}, comments: map[int][]string{},
		closes: map[int]string{}, labels: map[int][]string{}}
	for i := range issues {
		is := issues[i]
		if is.State == "" {
			is.State = "open"
		}
		f.issues[is.Number] = &is
	}
	f.srv = httptest.NewServer(http.HandlerFunc(f.serve))
	t.Cleanup(f.srv.Close)

	h.mu.Lock()
	h.ghBase = f.srv.URL
	h.cfg.FeedbackRepo, h.cfg.FeedbackToken = "o/r", "gh-token"
	h.mu.Unlock()
	return f
}

func (f *fakeGitHub) serve(w http.ResponseWriter, r *http.Request) {
	f.mu.Lock()
	defer f.mu.Unlock()
	path := strings.TrimPrefix(r.URL.Path, "/repos/o/r/issues")
	var in map[string]any
	if r.Body != nil {
		_ = json.NewDecoder(r.Body).Decode(&in)
	}
	switch {
	case path == "" && r.Method == http.MethodGet:
		var out []ghIssue
		if r.URL.Query().Get("page") == "1" {
			for _, i := range f.issues {
				if i.State == "open" {
					out = append(out, *i)
				}
			}
		}
		_ = json.NewEncoder(w).Encode(out)
	case path == "" && r.Method == http.MethodPost:
		f.created = append(f.created, in)
		w.WriteHeader(http.StatusCreated)
		_ = json.NewEncoder(w).Encode(ghIssue{Number: 1000 + len(f.created), HTMLURL: "https://example.invalid/1"})
	case strings.HasSuffix(path, "/comments"):
		n := issueNum(path)
		f.comments[n] = append(f.comments[n], str(in, "body"))
		w.WriteHeader(http.StatusCreated)
	case strings.HasSuffix(path, "/labels"):
		n := issueNum(path)
		for _, l := range in["labels"].([]any) {
			f.labels[n] = append(f.labels[n], l.(string))
		}
		w.WriteHeader(http.StatusOK)
	case r.Method == http.MethodPatch:
		n := issueNum(path)
		f.closes[n] = str(in, "state_reason")
		if i := f.issues[n]; i != nil {
			i.State = "closed"
		}
		w.WriteHeader(http.StatusOK)
	case r.Method == http.MethodGet:
		i := f.issues[issueNum(path)]
		if i == nil {
			http.NotFound(w, r)
			return
		}
		_ = json.NewEncoder(w).Encode(i)
	default:
		http.NotFound(w, r)
	}
}

func issueNum(path string) int {
	parts := strings.Split(strings.Trim(path, "/"), "/")
	n := 0
	for _, c := range parts[0] {
		if c < '0' || c > '9' {
			return 0
		}
		n = n*10 + int(c-'0')
	}
	return n
}

func (f *fakeGitHub) commentsOn(n int) []string {
	f.mu.Lock()
	defer f.mu.Unlock()
	return append([]string(nil), f.comments[n]...)
}

func (f *fakeGitHub) closedAs(n int) string {
	f.mu.Lock()
	defer f.mu.Unlock()
	return f.closes[n]
}

func TestAConfirmedIssueIsLabelledAndLeftOpen(t *testing.T) {
	h, _ := newTestHubWith(t)
	gh := newFakeGitHub(t, h, ghIssue{Number: 7, Title: "run eats the exit code"})

	out, err := h.resolveIssue(7, "confirmed", "Reproduced on minipc: exit 3 came back as 0.", "", "tester")
	if err != nil {
		t.Fatalf("resolveIssue: %s", err.Message)
	}
	if !strings.Contains(out, "left open") {
		t.Errorf("answer: %q", out)
	}
	if gh.closedAs(7) != "" {
		t.Fatal("a confirmed issue was closed")
	}
	if c := gh.commentsOn(7); len(c) != 1 || !strings.Contains(c[0], "Reproduced on minipc") {
		t.Errorf("the note should be commented publicly: %v", c)
	}
	gh.mu.Lock()
	defer gh.mu.Unlock()
	if len(gh.labels[7]) != 1 || gh.labels[7][0] != confirmedLabel {
		t.Errorf("labels: %v", gh.labels[7])
	}
}

func TestAFixedIssueIsClosedAsDoneAndADuplicateAsNotPlanned(t *testing.T) {
	h, _ := newTestHubWith(t)
	gh := newFakeGitHub(t, h,
		ghIssue{Number: 1, Title: "already fixed"},
		ghIssue{Number: 2, Title: "the same thing again"})

	if _, err := h.resolveIssue(1, "fixed", "relaunch_cmd.go waits with ping; test pins it.", "", "tester"); err != nil {
		t.Fatalf("fixed: %s", err.Message)
	}
	if got := gh.closedAs(1); got != "completed" {
		t.Errorf("a fixed issue should close as completed, got %q", got)
	}
	if _, err := h.resolveIssue(2, "duplicate", "Same report as the earlier one.", "#1", "tester"); err != nil {
		t.Fatalf("duplicate: %s", err.Message)
	}
	if got := gh.closedAs(2); got != "not_planned" {
		t.Errorf("a duplicate should close as not planned, got %q", got)
	}
	if c := gh.commentsOn(2); len(c) == 0 || !strings.Contains(c[0], "Duplicate of 1") {
		t.Errorf("a duplicate should say what it duplicates: %v", c)
	}
}

// The veto. Whatever a model decides, an issue the user marked keep is not
// for housekeeping to touch.
func TestAnIssueLabelledKeepIsNeverTouched(t *testing.T) {
	h, _ := newTestHubWith(t)
	gh := newFakeGitHub(t, h, ghIssue{Number: 5, Title: "a design argument",
		Labels: []struct {
			Name string `json:"name"`
		}{{Name: keepLabel}}})

	if _, err := h.resolveIssue(5, "not_an_issue", "I think this is settled.", "", "tester"); err == nil {
		t.Fatal("a keep-labelled issue was resolved anyway")
	}
	if gh.closedAs(5) != "" || len(gh.commentsOn(5)) != 0 {
		t.Error("nothing at all should have reached a keep-labelled issue")
	}
}

func TestOnePassCannotCloseTheWholeTracker(t *testing.T) {
	h, _ := newTestHubWith(t)
	var many []ghIssue
	for n := 1; n <= maxClosesPerPass+3; n++ {
		many = append(many, ghIssue{Number: n, Title: "x"})
	}
	gh := newFakeGitHub(t, h, many...)

	closed := 0
	for n := 1; n <= maxClosesPerPass+3; n++ {
		if _, err := h.resolveIssue(n, "not_an_issue", "no", "", "tester"); err == nil {
			closed++
		}
	}
	if closed != maxClosesPerPass {
		t.Fatalf("%d closed, the limit is %d", closed, maxClosesPerPass)
	}
	// And a confirm still works after the limit: the cap is on closing, not
	// on finishing the triage.
	if _, err := h.resolveIssue(maxClosesPerPass+3, "confirmed", "this one is real", "", "tester"); err != nil {
		t.Errorf("confirming after the close limit: %s", err.Message)
	}
	_ = gh
}

func TestAVerdictWithoutAReasonIsRefused(t *testing.T) {
	h, _ := newTestHubWith(t)
	newFakeGitHub(t, h, ghIssue{Number: 3, Title: "x"})

	for _, c := range []struct{ verdict, note, dup string }{
		{"fixed", "", ""},
		{"duplicate", "it is the same", ""},
		{"nonsense", "a reason", ""},
	} {
		if _, err := h.resolveIssue(3, c.verdict, c.note, c.dup, "tester"); err == nil {
			t.Errorf("%+v should have been refused", c)
		}
	}
}

func TestHousekeepingNeedsARepositoryAndSaysSo(t *testing.T) {
	h, _ := newTestHubWith(t)
	_, err := h.housekeep("test")
	if err == nil {
		t.Fatal("housekeeping ran with no repository configured")
	}
	if err.Code != "not_configured" || !strings.Contains(err.Message, "-feedback-repo") {
		t.Errorf("the error should say how to turn it on: %+v", err)
	}
}

func TestTheHousekeepingBriefTellsItToCheckBeforeClosing(t *testing.T) {
	issues := []ghIssue{{Number: 9, Title: "a report", Body: "it broke", CreatedAt: "2026-12-01T00:00:00Z"}}
	brief := housekeepingBrief("o/r", issues, "/src/app")
	for _, want := range []string{"#9 a report", "Look before you judge", "duplicate_of", keepLabel,
		"wrongly closed is lost", "Do not open new issues", "/src/app", "check the checkout is current"} {
		if !strings.Contains(brief, want) {
			t.Errorf("the brief does not hold %q", want)
		}
	}
}

// A pass with nothing to read must not pretend it checked. This is what the
// first real pass did: it judged 1.2.0's issues against a 0.17.0 checkout.
func TestWithNoCheckoutTheBriefForbidsAFixedVerdict(t *testing.T) {
	brief := housekeepingBrief("o/r", []ghIssue{{Number: 9, Title: "x", CreatedAt: "2026-12-01T00:00:00Z"}}, "")
	for _, want := range []string{"no checkout", "nothing a `fixed` verdict", "-issue-repo-dir"} {
		if !strings.Contains(brief, want) {
			t.Errorf("the brief does not hold %q", want)
		}
	}
}
