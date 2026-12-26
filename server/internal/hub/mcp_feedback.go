package hub

import (
	"fmt"
	"strings"
)

var feedbackTools = []mcpTool{
	{
		Name: "give_feedback",
		Description: "Record what working through Tether was like, so it can be changed. Use it the moment something gets in your way: a tool that needed three calls where one should do, a description that sent you to the wrong tool, a result that did not say it was cut or that a step was skipped, a limit nobody warned you about — and what actually helped, which is worth keeping. " +
			"You are the only one who sees these things, and only while they happen; the user never does. Say what you were doing, what you expected and what you got. " +
			"It is saved on the hub, masked of paths, device names and anything that looks like a secret. Once a week a review reads it with how Tether was really used and proposes changes the user approves. Nothing is applied for them, so this is safe to use freely — but it is read by a person, so be specific and be honest, including when something was good.",
		InputSchema: schema([]string{"kind", "title", "detail"}, map[string]string{
			"kind":     "string: friction (it got in your way), bug (it did the wrong thing), idea (it should do something it doesn't) or praise (it worked well, say why)",
			"title":    "string: what happened, in one line",
			"detail":   "string: what you were doing, what you expected, what you got, and what you did instead",
			"tool":     "string: the tool or feature it is about, e.g. run or job_logs",
			"severity": "string: low, medium (default) or high — high means it stopped you or made you get something wrong",
			"node":     "string: the machine it happened on, if it matters",
		}),
		Example: `{"kind":"friction","tool":"start_job","title":"Reading one file cost three calls","detail":"I wanted config.json on minipc. start_job returned an id, wait_for_job gave 10 lines, job_logs gave the rest, and a job record was left behind. One blocking call that returns the output would have done.","severity":"medium"}`,
		call:    (*Hub).mcpGiveFeedback,
	},
	{
		Name: "review_feedback",
		Description: "Run the feedback review now instead of waiting for the weekly one. It reads the feedback nobody has reviewed yet together with how Tether was actually used, and writes an Insights report: rules, skills and context changes the user decides on. " +
			"Use it when the user asks what agents have been saying, or asks Tether to learn from how they work. Nothing is applied for them.",
		InputSchema: schema(nil, nil),
		Example:     `{}`,
		call:        (*Hub).mcpReviewFeedback,
	},
	{
		Name:        "list_feedback",
		Description: "List the feedback agents have given about Tether, newest first: kind, severity, what it was about, and whether a review has read it yet. Read it before giving feedback of your own, so the same thing is not said twice.",
		InputSchema: schema(nil, map[string]string{
			"only_new": "boolean: only what no review has read yet",
			"limit":    "integer: how many (default 20)",
		}),
		Example: `{"only_new":true}`,
		call:    (*Hub).mcpListFeedback,
	},
}

func (h *Hub) mcpGiveFeedback(caller identity, args map[string]any) (string, error) {
	h.mu.Lock()
	defer h.mu.Unlock()
	f, err := h.addFeedback(feedback{
		Kind: str(args, "kind"), Severity: str(args, "severity"), Title: str(args, "title"),
		Detail: str(args, "detail"), Tool: str(args, "tool"), Node: str(args, "node"),
	}, whoOf(caller))
	if err != nil {
		return "", opErr(err)
	}
	msg := "Thank you — saved as " + f.ID + ". It goes into the next review, and the user decides what changes."
	if h.cfg.FeedbackRepo != "" && h.cfg.FeedbackToken != "" {
		msg += " It is also being filed in " + h.cfg.FeedbackRepo + "."
	}
	return msg, nil
}

func (h *Hub) mcpReviewFeedback(caller identity, _ map[string]any) (string, error) {
	rep, err := h.reviewFeedback("a tool call")
	if err != nil {
		return "", opErr(err)
	}
	return fmt.Sprintf("Review %s started in session %s. It reads the new feedback with %d days of usage and saves a report; the user approves each recommendation on the Insights page.",
		rep.ID, rep.Session, rep.Days), nil
}

func (h *Hub) mcpListFeedback(caller identity, args map[string]any) (string, error) {
	h.mu.Lock()
	defer h.mu.Unlock()
	list := h.feedbackList()
	if args["only_new"] == true {
		list = h.unreviewed()
	}
	if len(list) == 0 {
		return "No feedback yet. give_feedback records what gets in your way.", nil
	}
	limit := min(num(args, "limit", mcpItemsShown), len(list))
	var b strings.Builder
	fmt.Fprintf(&b, "%d pieces of feedback, %d not yet reviewed. Newest first:\n\n", len(h.feedbackList()), len(h.unreviewed()))
	for _, f := range list[:limit] {
		fmt.Fprintf(&b, "- %s [%s/%s]", f.Title, f.Kind, f.Severity)
		if f.Tool != "" {
			fmt.Fprintf(&b, " about %s", f.Tool)
		}
		if f.ReviewedBy != "" {
			b.WriteString(" (reviewed)")
		}
		if f.Issue != "" {
			fmt.Fprintf(&b, " %s", f.Issue)
		}
		b.WriteString("\n")
	}
	return b.String(), nil
}
