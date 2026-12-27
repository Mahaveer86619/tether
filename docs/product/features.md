# Features

One map of everything Tether does or will do: what state each is in, which screens it touches, and where its details live. When you want a change, name the feature and the screen; this page says where to look.

**Status:** *Built* works and has tests. *Partly* works, with the gaps listed. *Planned* has a design in a doc, no code. *Idea* is only a sentence. A built feature may still be unproven on a device; the notes say so.

## 1. Sessions and chats

| Feature | Status | Screens | Details | Pending |
|---|---|---|---|---|
| See every session on every machine, including ones started in a terminal | Built | Devices, a device's page, chats | [sessions.md](../architecture/sessions.md), [hosting.md](../architecture/hosting.md) | |
| Live timeline: messages, tool cards, to-dos, diffs, long output folded | Built | Chat and session screen | [app.md](../architecture/app.md), [protocol.md](../architecture/protocol.md) | Run card for a working session ([ui-overhaul.md](../design/ui-overhaul.md#run-card)) |
| Approvals, permission modes, Claude's questions, prompts | Built | Session screen (cards above the composer) | [hosting.md](../architecture/hosting.md), [app.md](../architecture/app.md) | |
| Interrupt, resume, fork, continue on the hub | Built | Session menu | [sessions.md](../architecture/sessions.md) | Branch and merge ([plan.md](../plans/plan.md#fork-branch-and-merge)) |
| Chats: a title, a target (device and folder), sessions linked to it | Built | Home, chat screen | [chats.md](../architecture/chats.md) | |
| Projects: named, with a folder per device; a chat is in one or is a one-off; Add to projects makes one from a folder and takes its chats | Built | Sidebar, new-chat box (project picker), session card menu | [chats.md](../architecture/chats.md#projects), [teams.md](../plans/teams.md#a-projects-and-project-chats) | Renaming and deleting a project from the app (the hub has the routes); live push of project changes to other apps |
| Sidebar by project: each project's chats and the sessions each chat spawned, needs-you and working markers rolled up, unfiled folders, quiet one-offs (newest five) | Built | Sidebar, phone drawer | [app.md](../architecture/app.md#sidebar) | Not tried on a device yet |
| Rewind a chat to before one of your prompts (edit the last, 2 back, 3 back, or any); the prompt comes back in the composer | Built (carried as text) | Chat screen: a message's menu (long press, or hover on a desktop), the context meter's menu | [chats.md](../architecture/chats.md#rewind), [prompt-desk.md](../plans/prompt-desk.md#rewind-and-the-recap) | Fork at a point (copying the transcript up to the turn) |
| A recap of where a chat stood, shown when it is opened after 12 hours | Built | Chat screen, above the composer; the rewind picker | [chats.md](../architecture/chats.md#the-recap) | |
| A context meter per chat and a handoff to a fresh session with a summary past a threshold | Built | Chat header (meter), banner above the composer | [chats.md](../architecture/chats.md#context-and-the-handoff) | A setting for the threshold in the app (the hub has `PUT /api/v1/desk`) |
| Remind: the recap and the standing rules that apply, as chips under the composer, per chat | Built | Chat screen, the context meter's menu | [chats.md](../architecture/chats.md#remind) | Sharpen (a rewrite shown beside the draft) |
| Where a chat runs: auto, by hand, or Claude works it out | Built | New-chat box, target picker | [chats.md](../architecture/chats.md#targets) | |
| A chat leads and hands work to task sessions on other devices | Partly | Chat screen (Tasks strip) | [chats.md](../architecture/chats.md), [overview.md](overview.md) | Not run live yet; a finished task's result is now posted into the chat by the hub (a plain note until the result card is designed) |
| All chats are created and owned by the hub; app, `tetherctl`, Herdr and MCP clients are views | Built | Core CLI, MCP, every client | [core-first-v1.md](../plans/core-first-v1.md), [#46](https://github.com/Mahaveer86619/tether/issues/46) | Clients reattach to hub chat ids; app views still have their own polish to do |
| One Claude Code main agent with parallel free-tier sub-agents (Antigravity CLI, OpenCode CLI) | Built | Chat, core CLI, MCP, Herdr | [core-first-v1.md](../plans/core-first-v1.md), [#45](https://github.com/Mahaveer86619/tether/issues/45) | Parallelism is bounded by hub slots and budgets; results post into the chat |
| A task that hits the usage limit waits for the reset and carries on by itself | Built | Chat screen (task card) | [chats.md](../architecture/chats.md#tasks-and-the-usage-limit) | The lead session is not resumed |
| Follow a remote session live inside the chat and message it | Planned | Chat screen | [chats.md](../architecture/chats.md) | Streaming a linked session's timeline into the chat |
| Terminal mode: the assistant's own interface, live, beside chat mode; on the phone with a key row | Planned | Chat screen | [terminal-mode.md](../plans/terminal-mode.md), [v1-spec.md](v1-spec.md#e-terminal-mode) | Everything; today only a text "Screen & keys" sheet |
| Outbox: a message is kept until the session shows it | Built | Composer | [app.md](../architecture/app.md) | |
| Reconnect: heartbeat, backoff, resume, network change | Built | Connection line | [app.md](../architecture/app.md) | Phone flapping seen once, cause unknown |

## 2. Files, attachments and results

| Feature | Status | Screens | Details | Pending |
|---|---|---|---|---|
| Attach files; they upload in the background and the message carries their ids | Built (session composer) | Session composer | [plan.md](../plans/plan.md#images-and-artifacts) | The start-a-chat box on Home still uploads in the foreground |
| Artifact store: any size, resumable, hash-checked, signed links | Built | Files | [plan.md](../plans/plan.md#images-and-artifacts) | |
| Files a message carries stay on it | Built | Chat timeline | [app.md](../architecture/app.md) | Messages before 0.17.x have no link |
| Hub sessions in scratch folders, retention | Built | Home | [plan.md](../plans/plan.md#hub-scratchpad-and-virtual-sessions) | |
| Generated pages: a site Claude builds, opened from any device | Built (basic) | Files → Pages, session menu | [plan.md](../plans/plan.md#generated-pages) | [Interactive guides](../plans/previews-and-guides.md#interactive-guides) |
| Preview of results and attachments inside the chat | Planned | Chat screen | [previews-and-guides.md](../plans/previews-and-guides.md#previews-in-the-chat) | |
| Ask for a thing and get the file in the chat (an APK built on the laptop, a CSV, a report) with Download and Install | Planned | Chat screen | [deliverables.md](../plans/deliverables.md) | `present_file`, the drop folder, result card, Install |
| A chat's Files panel: everything sent and made, easy to find | Planned | Chat screen | [deliverables.md](../plans/deliverables.md#4-the-chats-files-panel) | Only the global Files screen exists |
| Codebase snapshots and the `.env` vault | Built | Settings | [plan.md](../plans/plan.md#codebases-on-the-hub) | |
| A chat made remote: its project kept in step on another device through git on the hub, with sealed setup files | Built (basic) | Chat header, cloud icon | [remote-projects.md](../plans/remote-projects.md) | Live sync lines on Home, import of existing `.env`, `tetherctl` commands |
| A second brain: memories scoped to global, project and task, recalled by keywords and likeness, with notes tied to code symbols that go stale when the code changes (through codebase-memory-mcp) | Built (server side) | Claude Code, through MCP | [second-brain-rust.md](../plans/second-brain-rust.md) | Ingest from chats, the Brain page in the app |
| Session history kept on the hub, with export for a second brain | Partly | Not shown in the app | [plan.md](../plans/plan.md) | History views in the app |

## 3. Learning and automation

| Feature | Status | Screens | Details | Pending |
|---|---|---|---|---|
| Find routines you keep asking for | Built | Routines | [skills.md](../plans/skills.md) | Tuning on more history |
| Draft, approve, correct and roll back skills; Claude uses them through the hub | Built; not run with a real draft yet | Routines → Skills | [skills.md](../plans/skills.md) | Choose skills well for each request ([agent-tools.md](../architecture/agent-tools.md#3-choosing-skills-well)); native `~/.claude/skills` copy; auto-create for read-only skills |
| Standing rules: instructions every session they cover is given (everywhere, a device, a project), with suggested starters that are added switched off | Built | Rules (sidebar tools, Settings) | [prompt-desk.md](../plans/prompt-desk.md#rules) | Which chats a rule reached; conflicts shown; opt-in write into a project's `.claude/` |
| Insights: stats over what the hub saved (chats, prompts, restarts, tokens, an estimated cost, tools, approvals, repeated instructions), and an analysis by Claude on request that recommends rules, skills and context changes with one-tap actions | Built; analysis not run on real data yet | Insights (sidebar tools, Settings) | [prompt-desk.md](../plans/prompt-desk.md#insights) | A private flag for chats to skip; rewinds counted once they exist |
| Skill packs: git repositories of skills checked out on the hub, pinned to a commit, synced daily, installed into the library so every session on every device is offered them; ranked into at most three prompt lines, read in full only on demand, `disable-model-invocation` skills never offered unasked, a skill's own files readable through `read_skill_file` | Built | Not shown in the app yet | [skills.md](../architecture/skills.md) | A screen to add and review packs; per-project packs |
| Feedback from the agents on Tether itself (`give_feedback`, `list_feedback`, `review_feedback`, `/api/v1/feedback`), masked on the way in, reviewed weekly into Insights recommendations the user approves; filed as issues only when a repo and token are set | Built; no app screen yet | Insights (the review lands there) | [feedback.md](feedback.md) | A screen of its own; grouping repeats automatically |
| Issue housekeeping: a weekly pass that reads the repository's open issues, checks each against the code and confirms, closes or asks for more (`list_issues`, `resolve_issue`, `housekeep_issues`); the hub holds the token, `keep` is a veto, and a pass may close at most 15 | Built | Not shown in the app yet | [feedback.md](feedback.md) | A run summary in the app; reopen-rate as a check on the pass |
| Plan limits kept over time (each node's `/usage` readings of the 5-hour window and the week, when they change) and every time a session stops at a limit | Built (recorded only) | Not shown in the app yet | [token-pool.md](../plans/token-pool.md#1-tracking) | The cost of a percent, free frames, a view in the app |
| What Tether gives the connected assistant: tools for the machines, files, notifications; engines behind one contract | Partly (Claude Code only; tools partly) | | [agent-tools.md](../architecture/agent-tools.md) | Engine contract; `present_file`, `notify_user`, `node_info`; other LLMs |
| Second brain: memories, graph, recall | Planned | | [plan.md](../plans/plan.md#second-brain-on-the-mini-pc) | |
| Automations from webhooks and schedules | Planned | | [roadmap.md](roadmap.md#m5-hub-chat-skills-and-automations) | |

## 4. Devices, network and access

| Feature | Status | Screens | Details | Pending |
|---|---|---|---|---|
| Hub, agents and apps, install order, updates from the hub | Built | Devices | [running.md](../operations/running.md), [releasing.md](../operations/releasing.md) | CI on GitHub not switched on |
| Pairing with a code or QR; per-device tokens; revoke | Built | Settings, Devices | [plan.md](../plans/plan.md#connecting-devices), [security.md](../architecture/security.md) | |
| First-run setup that does not assume the author's machine; the machine checklist ("doctor"); a hub installer | Planned | First run, Devices | [first-run.md](../plans/first-run.md) | All of it; today's setup relies on an existing Claude Code and a hand-installed hub |
| Notifications: needs you, finished, ready, something wrong | Planned | Settings | [notifications.md](../plans/notifications.md) | Only update and download notifications exist |
| Security for 1.0: scoped credentials for the assistant's calls, an audit log, rate limits | Planned | | [agent-tools.md](../architecture/agent-tools.md#4-security) | |
| Tailscale looked after in the background | Built; confirmed on the phone (auto-connect works) and the laptop | Banner under the header | [app.md](../architecture/app.md#tailscale-in-the-background) | Desktop start and sign-in paths are tested against a fake command line only |
| Jobs: servers, scripts and training runs an agent supervises; stop, pause, resume, restart policies, a log tail, a link for servers, secrets from the project's sealed files; from the app or a chat (MCP) | Partly | Jobs (from the sidebar and Devices) | [jobs.md](../architecture/jobs.md), [shared-workspace.md](../plans/shared-workspace.md#jobs) | Moving a job between devices; jobs in a chat's Tasks strip |
| Working a device directly from one call: `run` (steps, pipefail, timeout-kill, byte caps), `read_file`, `write_file`, `edit_file`, `wait_for`; `job_logs` paged, filtered and followed at the device; secrets injected and redacted; finished one-off jobs reaped | Built | MCP only | [jobs.md](../architecture/jobs.md#direct-commands-and-files) | Needs an agent on 1.1.0 or newer; no app surface for these |
| Device hardware: GPUs, memory, CPUs in the agent's report, on Devices and in the lead's prompt; work that needs a GPU goes to a machine with one | Built | Devices | [jobs.md](../architecture/jobs.md#device-hardware) | |
| Shared devices by the hour: grants with hours, weekdays and a time zone; booked slots; jobs queued for the next free window or a slot | Partly | Settings → Team, Devices, Jobs | [jobs.md](../architecture/jobs.md), [token-pool.md](../plans/token-pool.md#4-shared-devices-the-pool) | Learned free frames, budgets and limits on GPU memory, CPU and disk; slots on the app were not tried on a device yet |
| Usage and plan limits per machine | Built | Usage | [plan.md](../plans/plan.md#usage-tracking) | |
| Users: invites, one login each, everything filtered per user; sharing a chat (read or collaborate) and a device (full or jobs only) | Partly | Settings → Team, Devices, session header | [teams.md](../plans/teams.md#b-users-and-workspaces), [security.md](../architecture/security.md#users) | Workspaces and project membership, a chat's Share button in the app (the hub route exists), per-user usage, member views of history and insights |
| Remove data or Tether, per scope and per device | Planned | Settings | [uninstall.md](../plans/uninstall.md) | |
| Core-owned provider ranking, token budgets and automatic fallback, synced to every authorized device and user | Built | Core, MCP, all clients | [core-first-v1.md](../plans/core-first-v1.md), [token-pool.md](../plans/token-pool.md), [#44](https://github.com/Mahaveer86619/tether/issues/44) | Full v1 still waits on the remaining app and design gates; no `1.0` tag yet |
| Herdr as an external client, with Tether core supplying devices, chats, jobs and token status | Built | Herdr desktop/Android, core MCP/CLI | [herdr-bridge.md](../architecture/herdr-bridge.md), [core-first-v1.md](../plans/core-first-v1.md), [#41](https://github.com/Mahaveer86619/tether/issues/41) | Contract and `tether-herdr` sidecar; no vendoring or forking |
| Separate core and app release tracks (`core-vX.Y.Z`, `app-vX.Y.Z`) | Built | Releases, update feeds | [core-first-v1.md](../plans/core-first-v1.md), [releasing.md](../operations/releasing.md), [#42](https://github.com/Mahaveer86619/tether/issues/42) | `v0.20.0` stays the last unified tag; compatibility fields in each feed |
| Other LLM providers and your own API keys | Planned | Settings | | Needs a design doc |

## 5. The app itself

| Feature | Status | Screens | Details | Pending |
|---|---|---|---|---|
| One home: start-a-chat box, what's running, your chats | Built | Home | [app.md](../architecture/app.md) | Visual overhaul |
| Navigation: one cubit, sidebar (a drawer on phones), New | Chats switch, back | Built | All | [app.md](../architecture/app.md) | |
| Seven palettes (the new **Tether** one from the design system, dark-first with a light side), accent colour, syntax colours | Built | Settings | [app.md](../architecture/app.md), [ui-design.md](../design/ui-design.md) | Tether becomes the default after the design decisions
| In-app updates with notes and skip | Built | Banner, Devices | [releasing.md](../operations/releasing.md) | |
| Selecting text, quoting into the composer | Built | Timeline | [app.md](../architecture/app.md) | |
| The full visual overhaul before 1.0 | Planned | Every screen | [ui-overhaul.md](../design/ui-overhaul.md) | All of it |

## How to use this page

- To ask for a change: "Feature: Routines, screen: Routines page, change: ..." is enough.
- To plan a release: the *Pending* column is the list. Anything marked *Planned* needs its design doc written or read first.
- Update this page with the change, in the same commit.
