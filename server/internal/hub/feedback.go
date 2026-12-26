package hub

import (
	"bytes"
	"context"
	"encoding/json"
	"fmt"
	"net/http"
	"slices"
	"sort"
	"strings"
	"time"

	v1 "github.com/Mahaveer86619/tether/server/gen/tether/v1"
)

// Feedback: what the agents working through Tether say about Tether itself.
// A tool made them do three calls where one would do, a description sent
// them to the wrong tool, something lied about what it did — the kind of
// thing only the caller sees, and only while it is happening.
//
// It is kept on the hub. Once a week (and whenever the user asks) a review
// reads what came in, together with how Tether was actually used, and writes
// an Insights report: rules, skills and context changes the user approves on
// the Insights page. Nothing is applied for them — see docs/product/feedback.md.

const (
	feedbackKey = "feedback"
	// The newest kept; older ones fall off.
	feedbackMax = 500
	// A single piece of feedback, so one agent cannot fill the store.
	maxFeedbackTitle  = 200
	maxFeedbackDetail = 8 << 10
	// How many go into one review's brief.
	feedbackPerReview = 60
)

var feedbackKinds = map[string]bool{"friction": true, "bug": true, "idea": true, "praise": true}
var feedbackSeverities = map[string]bool{"low": true, "medium": true, "high": true}

type feedback struct {
	ID       string `json:"id"`
	Ms       int64  `json:"ms"`
	Kind     string `json:"kind"`
	Severity string `json:"severity"`
	Title    string `json:"title"`
	Detail   string `json:"detail"`
	// The tool or feature it is about, when it is about one.
	Tool string `json:"tool,omitempty"`
	Node string `json:"node,omitempty"`
	By   string `json:"by"`
	// Set once a review has taken it into account.
	ReviewedBy string `json:"reviewedBy,omitempty"`
	// Where it was filed, when the user has turned filing on.
	Issue string `json:"issue,omitempty"`
}

func (h *Hub) feedbackList() []feedback {
	var out []feedback
	if b, err := h.store.Get(feedbackKey); err == nil && b != nil {
		_ = json.Unmarshal(b, &out)
	}
	return out
}

// saveFeedback keeps the newest. Caller holds h.mu.
func (h *Hub) saveFeedback(list []feedback) error {
	// Two pieces can land in the same millisecond, and a stable sort would
	// then keep the older one first; reversing first makes the tie go the
	// way the list is read, newest first.
	slices.Reverse(list)
	sort.SliceStable(list, func(i, j int) bool { return list[i].Ms > list[j].Ms })
	if len(list) > feedbackMax {
		list = list[:feedbackMax]
	}
	b, err := json.Marshal(list)
	if err != nil {
		return err
	}
	return h.store.Put(feedbackKey, b)
}

// addFeedback records one piece and returns it. Caller holds h.mu.
func (h *Hub) addFeedback(f feedback, by string) (feedback, *opError) {
	f.Kind = strings.ToLower(strings.TrimSpace(f.Kind))
	f.Severity = strings.ToLower(strings.TrimSpace(f.Severity))
	f.Title, f.Detail = strings.TrimSpace(f.Title), strings.TrimSpace(f.Detail)
	switch {
	case f.Title == "":
		return feedback{}, invalid("feedback needs a title: what happened, in a line")
	case f.Detail == "":
		return feedback{}, invalid("feedback needs a detail: what you were doing, what you expected, what you got")
	case !feedbackKinds[f.Kind]:
		return feedback{}, invalid("kind is friction, bug, idea or praise")
	}
	if !feedbackSeverities[f.Severity] {
		f.Severity = "medium"
	}
	if len(f.Title) > maxFeedbackTitle {
		f.Title = f.Title[:maxFeedbackTitle]
	}
	if len(f.Detail) > maxFeedbackDetail {
		f.Detail = f.Detail[:maxFeedbackDetail] + "\n[cut]"
	}
	// Feedback is written by a model mid-task, so it carries whatever was on
	// screen: paths, tokens, a device's name. It is masked on the way in,
	// not on the way out, so nothing unmasked is ever stored.
	devices := h.deviceNames()
	f.Title = maskForModel(f.Title, devices)
	f.Detail = maskForModel(f.Detail, devices)
	f.ID, f.Ms, f.By = newRuleID(), time.Now().UnixMilli(), by
	list := append(h.feedbackList(), f)
	if err := h.saveFeedback(list); err != nil {
		return feedback{}, internalError(err)
	}
	h.audit(by, "feedback", f.ID, f.Kind+": "+clip(f.Title, 80), true)
	if h.cfg.FeedbackRepo != "" && h.cfg.FeedbackToken != "" {
		go h.fileFeedback(f)
	}
	return f, nil
}

// unreviewed is the feedback no review has read yet, newest first. Caller
// holds h.mu.
func (h *Hub) unreviewed() []feedback {
	var out []feedback
	for _, f := range h.feedbackList() {
		if f.ReviewedBy == "" {
			out = append(out, f)
		}
	}
	return out
}

func (h *Hub) feedbackRoutes(mux *http.ServeMux) {
	mux.HandleFunc("GET /api/v1/feedback", h.authed(func(w http.ResponseWriter, r *http.Request) {
		h.mu.Lock()
		list := h.feedbackList()
		h.mu.Unlock()
		if list == nil {
			list = []feedback{}
		}
		writePlainJSON(w, map[string]any{"feedback": list})
	}))
	mux.HandleFunc("POST /api/v1/feedback", h.authed(func(w http.ResponseWriter, r *http.Request) {
		var in feedback
		if json.NewDecoder(http.MaxBytesReader(w, r.Body, maxBody)).Decode(&in) != nil {
			writeError(w, invalid("send {kind, severity, title, detail, tool, node}"))
			return
		}
		id, _ := r.Context().Value(identityKey{}).(identity)
		h.mu.Lock()
		f, err := h.addFeedback(in, whoOf(id))
		h.mu.Unlock()
		if err != nil {
			writeError(w, err)
			return
		}
		writePlainJSON(w, f)
	}))
	// Runs the review now instead of waiting for the weekly one.
	mux.HandleFunc("POST /api/v1/feedback/review", h.authed(func(w http.ResponseWriter, r *http.Request) {
		rep, err := h.reviewFeedback("the user asked")
		if err != nil {
			writeError(w, err)
			return
		}
		writePlainJSON(w, rep)
	}))
}

// ---- the review ----

// reviewFeedback starts the session that reads what came in and writes an
// Insights report from it. The report's recommendations wait for the user,
// like every other one.
func (h *Hub) reviewFeedback(why string) (insightReport, *opError) {
	st, in, err := h.insightStats(feedbackReviewDays)
	if err != nil {
		return insightReport{}, internalError(err)
	}
	h.mu.Lock()
	defer h.mu.Unlock()
	pending := h.unreviewed()
	if len(pending) == 0 {
		return insightReport{}, &opError{"nothing_to_do", "no new feedback since the last review", http.StatusConflict}
	}
	devices := h.deviceNames()
	sample := insightSample(in.Chats, func(s string) string { return maskForModel(s, devices) })
	rep := insightReport{ID: newRuleID(), Days: feedbackReviewDays, Status: "running",
		StartedMs: time.Now().UnixMilli(), Sample: st.Sample, Recommendations: []recommendation{}}
	cs := &v1.CreateSession{Prompt: feedbackBrief(rep.ID, pending, st, sample), Scratch: true, Name: "Feedback: weekly review"}
	id, oerr := h.startSession(cs, "Feedback", startExtra{})
	if oerr != nil {
		return insightReport{}, oerr
	}
	rep.Session = id
	if err := h.saveInsightReports(append(h.insightReports(), rep)); err != nil {
		return insightReport{}, internalError(err)
	}
	// Marked read now, not when the session answers: a review that fails
	// should not make every later one read the same backlog again.
	list := h.feedbackList()
	taken := map[string]bool{}
	for _, f := range pending[:min(len(pending), feedbackPerReview)] {
		taken[f.ID] = true
	}
	for i := range list {
		if taken[list[i].ID] {
			list[i].ReviewedBy = rep.ID
		}
	}
	if err := h.saveFeedback(list); err != nil {
		return insightReport{}, internalError(err)
	}
	h.audit("feedback-review", "insights", rep.ID, fmt.Sprintf("reviewing %d pieces of feedback (%s)", len(taken), why), true)
	return rep, nil
}

// feedbackBrief is what the review session is told. It asks for the same
// report shape save_insight already takes, so the result lands on the
// Insights page the user already decides on.
func feedbackBrief(reportID string, pending []feedback, st insightStats, sample []sampledChat) string {
	var b strings.Builder
	b.WriteString("You are reviewing the feedback the agents working through Tether gave about Tether itself, and turning it into changes the user can approve.\n\n")
	fmt.Fprintf(&b, "Report id: %s\n\n", reportID)

	b.WriteString("## What the agents said\n\n")
	counts := map[string]int{}
	for _, f := range pending {
		counts[f.kindKey()]++
	}
	for _, k := range sortedLabels(counts) {
		fmt.Fprintf(&b, "- %s: %d\n", k.Label, k.Count)
	}
	b.WriteString("\n")
	for i, f := range pending {
		if i >= feedbackPerReview {
			fmt.Fprintf(&b, "\n(%d more not shown)\n", len(pending)-feedbackPerReview)
			break
		}
		fmt.Fprintf(&b, "### %s — %s (%s", f.Title, f.Kind, f.Severity)
		if f.Tool != "" {
			fmt.Fprintf(&b, ", about %s", f.Tool)
		}
		fmt.Fprintf(&b, ", %s)\n%s\n\n", time.UnixMilli(f.Ms).Format("2006-01-02"), f.Detail)
	}

	b.WriteString("## How Tether was actually used\n\n")
	b.WriteString(analysisBrief(reportID, st, sample))
	b.WriteString("\n\n## What to do\n\n")
	b.WriteString("Read the feedback against the usage: a complaint one agent made once is noise; the same friction three times, or a complaint the numbers agree with, is a change worth making.\n")
	b.WriteString("Group what is really the same thing. Say plainly where the feedback is wrong or already fixed — the point is to be right, not to agree.\n")
	b.WriteString("Then call save_insight with the report id above: a summary with the numbers, and recommendations, strongest first. ")
	b.WriteString("`rule` for a standing instruction, `skill` for a routine worth saving, `context` for what the hub should tell agents differently — a tool description that sent someone the wrong way is a `context` recommendation.\n")
	b.WriteString("Recommend nothing you cannot point at evidence for. Nothing you write is applied: the user reads each one and decides.\n")
	return b.String()
}

func (f feedback) kindKey() string {
	if f.Severity == "high" {
		return f.Kind + " (high)"
	}
	return f.Kind
}

// ---- the weekly run ----

const (
	feedbackReviewDays = 30
	// Checked hourly; the review runs on the first tick of its day.
	feedbackTick = time.Hour
)

// feedbackLoop runs the review once a week, on the configured day, when the
// user has turned it on. It never applies anything: the result is a report
// waiting for them on Monday.
func (h *Hub) feedbackLoop(ctx context.Context) {
	t := time.NewTicker(feedbackTick)
	defer t.Stop()
	for {
		select {
		case <-ctx.Done():
			return
		case now := <-t.C:
			h.maybeReview(now)
		}
	}
}

func (h *Hub) maybeReview(now time.Time) {
	if !h.cfg.FeedbackReview {
		return
	}
	if !strings.EqualFold(now.Weekday().String(), firstNonEmpty(h.cfg.FeedbackReviewDay, defaultReviewDay)) {
		return
	}
	h.mu.Lock()
	last := h.lastReviewMs
	pending := len(h.unreviewed())
	h.mu.Unlock()
	// Once a week: a day has 24 ticks, and the week's other days are skipped above.
	if pending == 0 || now.Sub(time.UnixMilli(last)) < 6*24*time.Hour {
		return
	}
	h.mu.Lock()
	h.lastReviewMs = now.UnixMilli()
	h.mu.Unlock()
	if _, err := h.reviewFeedback("the weekly run"); err != nil {
		h.log.Warn("weekly feedback review", "err", err.Message)
		return
	}
	h.log.Info("weekly feedback review started", "pending", pending)
}

const defaultReviewDay = "Saturday"

// ---- filing it where the user keeps their issues ----

// fileFeedback opens an issue for one piece of feedback, when the user has
// set a repository and a token. Off unless both are set: an issue is public
// if the repository is, and cannot be taken back once it is indexed.
func (h *Hub) fileFeedback(f feedback) {
	h.mu.Lock()
	repo, token := h.cfg.FeedbackRepo, h.cfg.FeedbackToken
	h.mu.Unlock()
	if repo == "" || token == "" {
		return
	}
	var body strings.Builder
	fmt.Fprintf(&body, "%s\n\n", f.Detail)
	fmt.Fprintf(&body, "---\nFiled by Tether from %s feedback", f.Kind)
	if f.Tool != "" {
		fmt.Fprintf(&body, " about `%s`", f.Tool)
	}
	fmt.Fprintf(&body, ", severity %s, reported by %s on %s.\nPaths, device names and anything that looked like a secret were masked before this left the hub.\n",
		f.Severity, f.By, time.UnixMilli(f.Ms).Format(time.RFC3339))

	payload, err := json.Marshal(map[string]any{
		"title":  "[" + f.Kind + "] " + f.Title,
		"body":   body.String(),
		"labels": []string{"agent-feedback", f.Kind},
	})
	if err != nil {
		return
	}
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	req, err := http.NewRequestWithContext(ctx, http.MethodPost, "https://api.github.com/repos/"+repo+"/issues", bytes.NewReader(payload))
	if err != nil {
		return
	}
	req.Header.Set("Authorization", "Bearer "+token)
	req.Header.Set("Accept", "application/vnd.github+json")
	req.Header.Set("Content-Type", "application/json")
	res, err := http.DefaultClient.Do(req)
	if err != nil {
		h.log.Warn("file feedback", "id", f.ID, "err", err)
		return
	}
	defer res.Body.Close()
	if res.StatusCode != http.StatusCreated {
		h.log.Warn("file feedback", "id", f.ID, "status", res.Status)
		return
	}
	var out struct {
		HTMLURL string `json:"html_url"`
	}
	if json.NewDecoder(res.Body).Decode(&out) != nil || out.HTMLURL == "" {
		return
	}
	h.mu.Lock()
	defer h.mu.Unlock()
	list := h.feedbackList()
	for i := range list {
		if list[i].ID == f.ID {
			list[i].Issue = out.HTMLURL
		}
	}
	if err := h.saveFeedback(list); err != nil {
		h.log.Warn("record filed feedback", "id", f.ID, "err", err)
	}
	h.log.Info("feedback filed", "id", f.ID, "issue", out.HTMLURL)
}
