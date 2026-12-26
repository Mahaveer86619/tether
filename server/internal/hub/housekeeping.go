package hub

import (
	"encoding/json"
	"fmt"
	"net/http"
	"sort"
	"strconv"
	"strings"
	"time"

	v1 "github.com/Mahaveer86619/tether/server/gen/tether/v1"
)

// Issue housekeeping: a session reads the repository's open issues and says,
// for each, whether it is genuine, a duplicate, already fixed, or not an
// issue at all — and the hub acts on that verdict through resolve_issue.
//
// The hub does the acting, not the session, for two reasons: the token stays
// here, and the limits below are enforced in code rather than asked for in a
// prompt. See docs/product/feedback.md.

const (
	feedbackLabel = "agent-feedback"
	// An issue carrying this is never touched, whatever a verdict says.
	keepLabel = "keep"
	// What a confirmed issue gets, so a later pass does not reopen the
	// question and the user can see what was judged real.
	confirmedLabel = "confirmed"
	needsInfoLabel = "needs-info"
	// Closing more than this in one pass is a sign the pass went wrong, not
	// that the tracker was that dirty.
	maxClosesPerPass = 15
	housekeepingKey  = "housekeeping"
	issueBodyInBrief = 900
	maxIssuesInBrief = 60
)

type verdict struct {
	Name string
	// Whether it closes the issue, and with which GitHub reason.
	Closes bool
	Reason string
	Label  string
	// What the comment on the issue opens with.
	Says string
}

var verdicts = map[string]verdict{
	"confirmed": {Name: "confirmed", Label: confirmedLabel,
		Says: "Confirmed as a real issue by Tether's housekeeping pass."},
	"duplicate": {Name: "duplicate", Closes: true, Reason: "not_planned",
		Says: "Closing as a duplicate."},
	"fixed": {Name: "fixed", Closes: true, Reason: "completed",
		Says: "This looks fixed."},
	"not_an_issue": {Name: "not_an_issue", Closes: true, Reason: "not_planned",
		Says: "Closing: this does not look like something to change."},
	"needs_info": {Name: "needs_info", Label: needsInfoLabel,
		Says: "Leaving this open, but it needs more to go on."},
}

type housekeepingRun struct {
	ID        string `json:"id"`
	Session   string `json:"session"`
	StartedMs int64  `json:"startedMs"`
	Why       string `json:"why"`
	Open      int    `json:"open"`
	Closed    int    `json:"closed"`
	Confirmed int    `json:"confirmed"`
}

func (h *Hub) housekeepingRuns() []housekeepingRun {
	var out []housekeepingRun
	if b, err := h.store.Get(housekeepingKey); err == nil && b != nil {
		_ = json.Unmarshal(b, &out)
	}
	return out
}

// saveHousekeeping keeps the last few runs. Caller holds h.mu.
func (h *Hub) saveHousekeeping(list []housekeepingRun) error {
	sort.SliceStable(list, func(i, j int) bool { return list[i].StartedMs > list[j].StartedMs })
	if len(list) > 20 {
		list = list[:20]
	}
	b, err := json.Marshal(list)
	if err != nil {
		return err
	}
	return h.store.Put(housekeepingKey, b)
}

// housekeep starts the session that triages the repository's open issues.
func (h *Hub) housekeep(why string) (housekeepingRun, *opError) {
	g := h.github()
	if g == nil {
		return housekeepingRun{}, &opError{"not_configured",
			"housekeeping needs a repository and a token: start the hub with -feedback-repo owner/repo and TETHER_FEEDBACK_TOKEN", http.StatusConflict}
	}
	ctx, cancel := ghContext()
	defer cancel()
	issues, err := g.openIssues(ctx)
	if err != nil {
		return housekeepingRun{}, internalError(err)
	}
	if len(issues) == 0 {
		return housekeepingRun{}, &opError{"nothing_to_do", "the tracker has no open issues", http.StatusConflict}
	}
	h.mu.Lock()
	defer h.mu.Unlock()
	h.closedThisPass = 0
	run := housekeepingRun{ID: newRuleID(), StartedMs: time.Now().UnixMilli(), Why: why, Open: len(issues)}
	cs := &v1.CreateSession{Prompt: housekeepingBrief(g.repo, issues, h.cfg.IssueRepoDir), Name: "Housekeeping: the issue tracker"}
	// Judging an issue means reading the code, so the session runs in the
	// checkout when there is one. A scratch session has nothing to check.
	if dir := h.cfg.IssueRepoDir; dir != "" {
		cs.Node, cs.Cwd = h.hubNode(), dir
	} else {
		cs.Scratch = true
	}
	id, oerr := h.startSession(cs, "Housekeeping", startExtra{})
	if oerr != nil {
		return housekeepingRun{}, oerr
	}
	run.Session = id
	if err := h.saveHousekeeping(append(h.housekeepingRuns(), run)); err != nil {
		return housekeepingRun{}, internalError(err)
	}
	h.audit("housekeeping", "issues", run.ID, fmt.Sprintf("triaging %d open issues in %s (%s)", len(issues), g.repo, why), true)
	return run, nil
}

func housekeepingBrief(repo string, issues []ghIssue, repoDir string) string {
	var b strings.Builder
	fmt.Fprintf(&b, "You are keeping %s's issue tracker honest. Below are its open issues. For each one, work out what is actually true and say so with resolve_issue.\n\n", repo)
	b.WriteString("## The open issues\n\n")
	for i, is := range issues {
		if i >= maxIssuesInBrief {
			fmt.Fprintf(&b, "\n(%d more not shown; they wait for the next pass)\n", len(issues)-maxIssuesInBrief)
			break
		}
		fmt.Fprintf(&b, "### #%d %s\n", is.Number, is.Title)
		fmt.Fprintf(&b, "by %s, opened %s, %d comments", is.User.Login, shortDate(is.CreatedAt), is.Comments)
		if ls := is.labelNames(); len(ls) > 0 {
			fmt.Fprintf(&b, ", labels: %s", strings.Join(ls, ", "))
		}
		b.WriteString("\n\n")
		b.WriteString(clip(strings.TrimSpace(is.Body), issueBodyInBrief))
		b.WriteString("\n\n")
	}

	b.WriteString("## How to decide\n\n")
	if repoDir != "" {
		fmt.Fprintf(&b, "The repository is checked out at `%s`, which is where you are, and you have `run`, `read_file` and the rest.\n\n", repoDir)
		b.WriteString("**First, check the checkout is current**: `git fetch --quiet && git status -sb && git describe --tags --always`. If it is behind the released version, say so in your summary and give nothing a `fixed` verdict — something fixed after your checkout would be invisible to you, and you would wrongly leave it open or, worse, close something on stale evidence.\n\n")
	} else {
		b.WriteString("There is **no checkout** of the repository here, so you cannot read the code. Confirm what is clearly still described as open and use `needs_info` for anything you would have to read code to judge; give nothing a `fixed` verdict. Tell the user at the end to set `-issue-repo-dir` so the next pass can check properly.\n\n")
	}
	b.WriteString("**Look before you judge.** An issue is only `fixed` if you can point at the code or the test that fixes it; it is only `duplicate` if you name the issue it duplicates and that one is still open.\n\n")
	b.WriteString("- `confirmed` — real, still true, worth doing. Say in one line what you checked. It stays open and gets the `confirmed` label.\n")
	b.WriteString("- `duplicate` — the same thing as another open issue. Pass `duplicate_of`. It is closed as not planned.\n")
	b.WriteString("- `fixed` — the code already does what it asks. Quote the file and line, or the test. It is closed as completed.\n")
	b.WriteString("- `not_an_issue` — a misunderstanding, or something that works as intended. Say what the reporter got wrong, plainly and without rudeness. Closed as not planned.\n")
	b.WriteString("- `needs_info` — you cannot tell from what is written. Say exactly what would settle it. It stays open.\n\n")
	b.WriteString("Every verdict is commented on the issue publicly, in your words, so write for the person who opened it.\n\n")
	b.WriteString("## What you must not do\n\n")
	fmt.Fprintf(&b, "- Do not touch an issue labelled `%s`; the hub refuses it anyway.\n", keepLabel)
	fmt.Fprintf(&b, "- You may close at most %d issues in one pass. If more than that look closed-worthy, you have misread something: confirm the rest and say so in your summary.\n", maxClosesPerPass)
	b.WriteString("- Leave it open when you are unsure. An issue wrongly left open costs a minute; one wrongly closed is lost.\n")
	b.WriteString("- Do not open new issues, and do not change any code here.\n\n")
	b.WriteString("When every issue has a verdict, finish with a short summary: what you confirmed, what you closed and why, and anything the tracker shows about the project that the user should know.\n")
	return b.String()
}

// maybeHousekeep runs the triage once a week, on the same day as the review
// and only when a repository and token are set. It is on by default: an
// issue tracker nobody tidies stops being worth reading.
func (h *Hub) maybeHousekeep(now time.Time) {
	if !h.cfg.IssueHousekeeping || h.github() == nil {
		return
	}
	if !strings.EqualFold(now.Weekday().String(), firstNonEmpty(h.cfg.FeedbackReviewDay, defaultReviewDay)) {
		return
	}
	h.mu.Lock()
	last := h.lastHousekeepMs
	h.mu.Unlock()
	if now.Sub(time.UnixMilli(last)) < 6*24*time.Hour {
		return
	}
	h.mu.Lock()
	h.lastHousekeepMs = now.UnixMilli()
	h.mu.Unlock()
	run, err := h.housekeep("the weekly run")
	if err != nil {
		if err.Code != "nothing_to_do" {
			h.log.Warn("weekly issue housekeeping", "err", err.Message)
		}
		return
	}
	h.log.Info("weekly issue housekeeping started", "open", run.Open, "session", run.Session)
}

func shortDate(iso string) string {
	if t, err := time.Parse(time.RFC3339, iso); err == nil {
		return t.Format("2 Jan 2006")
	}
	return iso
}

// resolveIssue applies one verdict. The limits here are the real ones: the
// brief asks, this refuses.
func (h *Hub) resolveIssue(number int, name, note, duplicateOf string, by string) (string, *opError) {
	v, ok := verdicts[strings.ToLower(strings.TrimSpace(name))]
	if !ok {
		return "", invalid("verdict is confirmed, duplicate, fixed, not_an_issue or needs_info")
	}
	if strings.TrimSpace(note) == "" {
		return "", invalid("say why: the note is commented on the issue for the person who opened it")
	}
	if v.Name == "duplicate" && strings.TrimSpace(duplicateOf) == "" {
		return "", invalid("a duplicate needs duplicate_of: the issue it duplicates")
	}
	g := h.github()
	if g == nil {
		return "", &opError{"not_configured", "no repository is configured for issues", http.StatusConflict}
	}
	ctx, cancel := ghContext()
	defer cancel()
	is, err := g.issue(ctx, number)
	if err != nil {
		return "", internalError(err)
	}
	if is.State != "open" {
		return "", invalid(fmt.Sprintf("#%d is already closed", number))
	}
	if is.hasLabel(keepLabel) {
		return "", &opError{"refused", fmt.Sprintf("#%d is labelled %s: it is not for housekeeping to decide", number, keepLabel), http.StatusConflict}
	}
	if v.Closes {
		h.mu.Lock()
		closed := h.closedThisPass
		h.mu.Unlock()
		if closed >= maxClosesPerPass {
			return "", &opError{"refused",
				fmt.Sprintf("%d issues already closed in this pass, which is the limit; confirm the rest instead", closed), http.StatusConflict}
		}
	}

	body := v.Says + "\n\n" + strings.TrimSpace(note)
	if v.Name == "duplicate" {
		body = v.Says + " Duplicate of " + strings.TrimPrefix(strings.TrimSpace(duplicateOf), "#") + ".\n\n" + strings.TrimSpace(note)
	}
	body += "\n\n*Tether's housekeeping pass. Reopen it if this is wrong — being reopened is the signal that the pass is miscalling things.*"
	if err := g.comment(ctx, number, body); err != nil {
		return "", internalError(err)
	}
	if v.Label != "" {
		if err := g.addLabels(ctx, number, []string{v.Label}); err != nil {
			h.log.Warn("label issue", "number", number, "err", err)
		}
	}
	if v.Closes {
		if err := g.closeIssue(ctx, number, v.Reason); err != nil {
			return "", internalError(err)
		}
		h.mu.Lock()
		h.closedThisPass++
		h.mu.Unlock()
	}
	h.audit(by, "issue", strconv.Itoa(number), v.Name+": "+clip(note, 100), true)
	h.log.Info("issue resolved", "number", number, "verdict", v.Name, "closed", v.Closes)
	if v.Closes {
		return fmt.Sprintf("#%d commented and closed as %s.", number, v.Name), nil
	}
	return fmt.Sprintf("#%d commented and left open as %s.", number, v.Name), nil
}
