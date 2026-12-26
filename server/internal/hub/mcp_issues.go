package hub

import (
	"fmt"
	"strings"
)

var issueTools = []mcpTool{
	{
		Name: "list_issues",
		Description: "List the open issues in the repository Tether files feedback into: number, title, who opened it, its labels and how it starts. " +
			"Read it before filing anything, so the same thing is not reported twice, and when the user asks what is outstanding.",
		InputSchema: schema(nil, map[string]string{
			"match": "string: only issues whose title or body contains this",
			"limit": "integer: how many (default 20)",
		}),
		Example: `{"match":"job"}`,
		call:    (*Hub).mcpListIssues,
	},
	{
		Name: "resolve_issue",
		Description: "Record what is actually true about one open issue, and let the hub act on it: confirmed (real, stays open), duplicate (needs duplicate_of, closed), fixed (closed as done), not_an_issue (closed), needs_info (stays open). " +
			"The note is commented on the issue publicly, so write it for the person who opened it and say what you checked. Look at the code before you judge: an issue wrongly left open costs a minute, one wrongly closed is lost. " +
			"An issue labelled keep is refused, and a pass may close only a limited number.",
		InputSchema: schema([]string{"number", "verdict", "note"}, map[string]string{
			"number":       "integer: the issue number",
			"verdict":      "string: confirmed, duplicate, fixed, not_an_issue or needs_info",
			"note":         "string: why, in your own words, pointing at what you checked — this is public",
			"duplicate_of": "string: the issue this duplicates, e.g. #42; required for duplicate",
		}),
		Example: `{"number":96,"verdict":"fixed","note":"relaunch_cmd.go waits with ping now and asks three times; relaunch_cmd_test.go pins both. Shipped in 1.1.2."}`,
		call:    (*Hub).mcpResolveIssue,
	},
	{
		Name: "housekeep_issues",
		Description: "Start the issue housekeeping pass now instead of waiting for the weekly one: a session reads every open issue, checks it against the code, and confirms, closes or asks for more. " +
			"Use it when the user asks to tidy the tracker or to find out which reports are genuine.",
		InputSchema: schema(nil, nil),
		Example:     `{}`,
		call:        (*Hub).mcpHousekeepIssues,
	},
}

func (h *Hub) mcpListIssues(caller identity, args map[string]any) (string, error) {
	g := h.github()
	if g == nil {
		return "", fmt.Errorf("no repository is configured for issues; start the hub with -feedback-repo owner/repo and TETHER_FEEDBACK_TOKEN")
	}
	ctx, cancel := ghContext()
	defer cancel()
	issues, err := g.openIssues(ctx)
	if err != nil {
		return "", err
	}
	if match := strings.ToLower(str(args, "match")); match != "" {
		var kept []ghIssue
		for _, i := range issues {
			if strings.Contains(strings.ToLower(i.Title+" "+i.Body), match) {
				kept = append(kept, i)
			}
		}
		issues = kept
	}
	if len(issues) == 0 {
		return "No open issues match.", nil
	}
	limit := min(num(args, "limit", mcpItemsShown), len(issues))
	var b strings.Builder
	fmt.Fprintf(&b, "%d open issues in %s:\n\n", len(issues), g.repo)
	for _, i := range issues[:limit] {
		fmt.Fprintf(&b, "- #%d %s (by %s, %s", i.Number, i.Title, i.User.Login, shortDate(i.CreatedAt))
		if ls := i.labelNames(); len(ls) > 0 {
			fmt.Fprintf(&b, ", %s", strings.Join(ls, ", "))
		}
		b.WriteString(")\n")
	}
	return b.String(), nil
}

func (h *Hub) mcpResolveIssue(caller identity, args map[string]any) (string, error) {
	n := num(args, "number", 0)
	if n == 0 {
		return "", fmt.Errorf("resolve_issue needs the issue number")
	}
	out, err := h.resolveIssue(n, str(args, "verdict"), str(args, "note"), str(args, "duplicate_of"), whoOf(caller))
	if err != nil {
		return "", opErr(err)
	}
	return out, nil
}

func (h *Hub) mcpHousekeepIssues(caller identity, _ map[string]any) (string, error) {
	run, err := h.housekeep("a tool call")
	if err != nil {
		return "", opErr(err)
	}
	return fmt.Sprintf("Housekeeping %s started in session %s over %d open issues. It comments on each one publicly as it decides.",
		run.ID, run.Session, run.Open), nil
}
