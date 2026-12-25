package hub

import (
	"fmt"
	"sort"
	"strings"

	v1 "github.com/Mahaveer86619/tether/server/gen/tether/v1"
)

// The capability guide is the hub's plain-text answer to "what can you do
// here, and what can't you". It is served as the MCP instructions, as
// tether_guide topic overview and at GET /llms.txt. Tools, profiles,
// budgets, devices and the version come from live state, so the guide cannot
// drift from what the hub actually serves. See docs/architecture/protocol.md.

// The oldest core and app this hub's tools and docs still support. They
// mirror MIN_SUPPORTED and APP_MIN_SUPPORTED in tools/release.
const (
	minSupportedCore = "0.15.0"
	minSupportedApp  = "0.15.0"
	// Windows runs a job through cmd /d /s /c, whose command line stops there.
	windowsCommandMax = 8191
)

func (h *Hub) capabilityGuide(caller identity) string {
	h.mu.Lock()
	defer h.mu.Unlock()
	var b strings.Builder
	version := firstNonEmpty(h.cfg.Version, "dev")
	fmt.Fprintf(&b, "# Tether %s: what this hub can and cannot do\n\n", version)
	fmt.Fprintf(&b, "Compatibility: this hub and its tools need Tether core %s or newer, and it accepts apps built for %s or newer. A client on an older release should update before trusting the tool details below.\n\n",
		h.minSupportedCore(), h.minSupportedApp())
	if intro, err := guideFS.ReadFile("guide/overview.md"); err == nil {
		b.WriteString(string(intro))
		b.WriteString("\n")
	} else {
		b.WriteString("Tether is a self-hosted control plane for coding agents: one hub, an agent on each machine, and clients over the tailnet.\n\n")
	}

	b.WriteString("## Devices and hardware\n\n")
	if lines := h.guideDevices(caller); len(lines) > 0 {
		b.WriteString(strings.Join(lines, "\n"))
		b.WriteString("\n")
	} else {
		b.WriteString("No devices are registered for this caller yet.\n")
	}
	b.WriteString("list_nodes returns the same data as JSON. Jobs and sessions run on a machine only while its agent is online; a device that is off or asleep cannot start anything.\n\n")

	b.WriteString("## Working on a device directly\n\n")
	b.WriteString("Most of what you want from a machine finishes on its own, and each of these is one call that blocks and hands back the result. Do not make a job for them, and never write a polling loop:\n")
	b.WriteString("- `run` runs a command (or `steps`, several in order) and returns the exit code with stdout and stderr apart. A later step is skipped once one fails, unless `continue_on_error`; a pipeline fails when any stage did, unless `pipefail` is false. Output over `max_bytes` per stream is dropped and `truncated` is set; passing `timeout_seconds` kills the command and sets `timed_out`. Nothing it leaves running survives the call, so background something with `start_job`, not `&`.\n")
	b.WriteString("- `read_file`, `write_file` and `edit_file` work on one file without a shell, so there is no heredoc to quote and no sed to escape. `edit_file` matches `old_string` exactly and refuses an ambiguous match.\n")
	b.WriteString("- `wait_for` blocks until a command on the device succeeds or its output matches, checking every `interval_seconds` at the hub. This is how to wait for work Tether did not start: a server already running, someone else's build, a port coming up.\n")
	b.WriteString("- Secrets stay out of your context: pass `secrets_from` (a sealed file of the project) and `env` (its keys) to `run` or `start_job`, and the values are put in the environment and redacted from every result and log. The file tools refuse to open a sealed file at all.\n\n")

	b.WriteString("## Jobs\n\n")
	b.WriteString("Only for work that must outlive the call. Start a server, script or training run with start_job; it runs outside any session and keeps running when your turn ends. `needs_gpu` picks an online machine with a GPU (the one with the fewest jobs); `port` gives the user a link on the tailnet; `secrets_from` takes keys from the project's sealed setup file; `restart` is never, on-failure or always. Follow a job with wait_for_job (blocks until it finishes) or job_status and job_logs. job_logs takes head, tail, offset+limit, a `match` regular expression and `since_offset`, read from the whole log file on the device, so the first section of a long run is not lost and a large build log is filtered there. Stop, pause and resume it with stop_job, pause_job and resume_job; delete_job forgets a finished one, and a job that ran briefly and ended well is forgotten by itself after a while.\n\n")
	b.WriteString("Limits: a job runs on one machine's agent and does not move. On Windows it runs through `cmd /d /s /c`, so its command line is limited to 8191 characters; put a longer script in a file and run the file. A stopped job's child processes end with it, and a paused job keeps its memory and GPU held.\n\n")

	b.WriteString("## Sessions and workers\n\n")
	b.WriteString("start_session starts a Claude Code session with a first prompt, on a named machine or on the hub's machine in a scratch folder. It starts Claude Code only today, not OpenCode or another CLI. wait_for_session blocks until the session's turn ends, or returns its state on timeout; send_message sends the next turn; read_session reads the latest conversation; list_sessions finds existing ones. A Claude session on a device uses that device user's own Claude login and plan, so it spends their limits, not the hub's.\n\n")
	b.WriteString("Core owns the engine profiles that chats and delegated tasks use:\n")
	for _, p := range h.guideProfiles() {
		b.WriteString(p)
	}
	b.WriteString("list_profiles returns them as JSON; pick_model previews the profile and model core would choose.\n\n")

	b.WriteString("## Budgets and ranking\n\n")
	b.WriteString("Core ranks providers and models and keeps a token budget per user, so every client gets the same routing decision. token_status shows the live catalog, usage, quota and the last decision; budget_set changes a rank, budget, enabled flag or quota state (admin only). Prefer a free-tier model for bounded work when it fits.\n")
	for _, p := range h.guideBudgets(caller) {
		b.WriteString(p)
	}
	b.WriteString("\n")

	b.WriteString("## Chats, files and memory\n\n")
	b.WriteString("Chats group a lead session with delegated tasks: create_chat starts one, list_chats lists them, delegate_task starts a bounded sub-agent task, wait_for_subagents and collect_results read the results, cancel_task stops one. Files go in the central artifact store: save_artifact writes text, list_artifacts and read_artifact read it. Skills are learned procedures: list_skills, read_skill, propose_skill and update_skill. Standing rules are in list_rules. Generated pages (a demo, a visual explanation, a report) are written under `.tether/pages/<name>/` in a session's folder with `index.html` as the entry, and Tether hosts them for the user.\n")
	if h.cfg.BrainURL != "" {
		b.WriteString("The second brain is a separate MCP server: project_brief, recall, remember, notes_for, symbol_context, index_project and check_stale.\n")
	}
	b.WriteString("\n")

	b.WriteString("## Limits (verified)\n\n")
	fmt.Fprintf(&b, "- A job on Windows runs through cmd /d /s /c and its command line is limited to %d characters.\n", windowsCommandMax)
	b.WriteString("- A Claude session on a device uses that device user's Claude login and plan. Tether does not pool or lend Claude plans.\n")
	b.WriteString("- start_session starts Claude Code only today. Other CLIs, including OpenCode, are not started by it.\n")
	b.WriteString("- Jobs and sessions run only while the machine's agent is online. Offline devices are shown as offline and cannot be started.\n")
	b.WriteString("- One hub serves everything: if the hub is down, no device, session, job or artifact is reachable. It is a single point of failure.\n")
	b.WriteString("- Destructive or privileged actions (stopping work, changing budgets, writing to devices) can require the user's approval; do not assume a request is allowed.\n")
	b.WriteString("- A teammate's device is usable only where its owner gave a grant: read, jobs, or full Claude access. A Claude session on it needs full access.\n")
	fmt.Fprintf(&b, "- run, read_file, write_file, edit_file and wait_for need the device's agent to be %s or newer; an older one is told so rather than left to time out, and start_job still works there.\n", execAgentVersion)
	b.WriteString("- A truncated result is always flagged: run and read_file set truncated, job_logs says so in its header. Nothing is ever cut silently.\n")
	fmt.Fprintf(&b, "- The wait tools (wait_for, wait_for_session, wait_for_job, wait_for_jobs, wait_for_subagents) block for at most %d seconds (default 300). If your client times out first, the call's result never arrives even though the work continues: call job_status or read_session again, then wait again. When a wait cannot block long enough, check again in about 30 seconds instead of polling in a burst.\n\n", mcpWaitMax)

	b.WriteString("## Tools\n\n")
	b.WriteString("Each tool below is live from this hub. The example is one call's arguments.\n\n")
	for _, t := range mcpTools {
		fmt.Fprintf(&b, "- `%s`: %s Example: `%s`\n", t.Name, firstSentence(t.Description), t.Example)
	}
	return b.String()
}

func (h *Hub) minSupportedCore() string {
	if h.update != nil {
		return firstNonEmpty(h.update.MinSupported, minSupportedCore)
	}
	return minSupportedCore
}

func (h *Hub) minSupportedApp() string {
	if h.update != nil {
		return firstNonEmpty(h.update.MinAppVersion, minSupportedApp)
	}
	return minSupportedApp
}

// guideDevices is one line per machine the caller may see. Caller holds h.mu.
func (h *Hub) guideDevices(caller identity) []string {
	var out []string
	hub := h.hubNode()
	for _, name := range sortedKeys(h.nodes) {
		n := h.nodes[name]
		if !h.can(caller, actView, objNode, name) {
			continue
		}
		state := strings.ToLower(strings.TrimPrefix(n.State.String(), "NODE_STATE_"))
		if state == "" || state == "unspecified" {
			state = map[bool]string{true: "online", false: "offline"}[n.Online]
		}
		line := "- " + name + " (" + firstNonEmpty(n.Os, "unknown OS") + ", " + state
		if hw := hardwareText(n); hw != "" {
			line += "; " + hw
		}
		if name == hub {
			line += "; the hub's machine"
		}
		if h.can(caller, actRunClaude, objNode, name) {
			line += "; Claude allowed"
		}
		out = append(out, line+")")
	}
	return out
}

// guideProfiles is one line per core engine profile. Caller holds h.mu.
func (h *Hub) guideProfiles() []string {
	var out []string
	for _, p := range h.profileCatalog().Profiles {
		tier := ""
		if p.FreeTier {
			tier = ", free tier"
		}
		desc := firstNonEmpty(p.Description, strings.Join(p.Capabilities, ", "))
		out = append(out, fmt.Sprintf("- %s (%s, %s%s): %s\n", p.Id, p.Kind, p.Provider, tier, desc))
	}
	if len(out) == 0 {
		out = append(out, "- No profiles are configured.\n")
	}
	return out
}

// guideBudgets is a short live view of the caller's ranked models. Caller
// holds h.mu.
func (h *Hub) guideBudgets(caller identity) []string {
	if h.token == nil {
		return nil
	}
	st := h.tokenStatusFor(h.tokenUser(caller))
	if st == nil || len(st.Providers) == 0 {
		return nil
	}
	list := append([]*v1.ProviderBudget(nil), st.Providers...)
	sort.Slice(list, func(i, j int) bool { return list[i].Rank > list[j].Rank })
	shown := min(5, len(list))
	var out []string
	out = append(out, fmt.Sprintf("Ranked now (top %d of %d):\n", shown, len(list)))
	for _, p := range list[:shown] {
		tier := ""
		if p.FreeTier {
			tier = ", free"
		}
		quota := ""
		if p.QuotaState != "" && p.QuotaState != quotaOK {
			quota = ", " + p.QuotaState
		}
		budget := "unmetered"
		if p.BudgetTokens > 0 {
			budget = fmt.Sprintf("%d of %d tokens left", p.RemainingTokens, p.BudgetTokens)
		}
		out = append(out, fmt.Sprintf("- %s/%s (rank %d%s%s): %s\n", p.Provider, firstNonEmpty(p.Model, "CLI default"), p.Rank, tier, quota, budget))
	}
	return out
}

// firstSentence keeps the guide's tool list short, without cutting off an
// abbreviation such as e.g.
func firstSentence(s string) string {
	for i := 0; i+1 < len(s); i++ {
		if s[i] != '.' || s[i+1] != ' ' {
			continue
		}
		if strings.HasSuffix(s[:i], "e.g") || strings.HasSuffix(s[:i], "i.e") {
			continue
		}
		return s[:i+1]
	}
	return s
}
