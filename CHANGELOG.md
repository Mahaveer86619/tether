# Changelog

Each release's section becomes its release notes and the notes the apps show. Keep the heading as `## X.Y.Z`.

## 1.3.1

- **The skill router works at the size a library actually reaches.** With six packs installed — 161 skills — the ranking from 1.3.0 picked the wrong skill or none at all. Asking whether a form is usable with a screen reader offered two *Google Forms* recipes rather than the accessibility skill; "restart the postgres container" offered an animation skill; "summarise yesterday's standup notes" found the one skill named for standups and then rejected it.

  Two causes, both invisible with a handful of learned skills. The score divided by the skill's own length, so a thorough skill lost to any terse one that shared a word — but a description is a list of the situations a skill is for, and a long one covers more requests, not fewer; that division is gone. And the bar was a share of the request, which does not change the ordering at all (the request's weight is the same for every skill) and only made the cut-off depend on how many words the user typed that appear nowhere in the library. It is now the evidence for the skill, measured against the rarest a word could be in *this* library, so it means the same thing for a user with six learned skills as for one with six packs.

- **`list_skills` searches instead of returning everything.** It was handing back all 161 skills with their full trigger lists. It now takes `match` — what you are about to do — and returns the skills that fit, with the pack each came from, whether it has files of its own, and how many it left out. `GET /api/v1/skills` carries `pack`, `userOnly` and `files` too, so a list can show where a skill came from.

## 1.3.0

- **Skill packs: skills from a git repository, available to every session, without paying for the ones that do not apply.** A pack is a repository checked out on the hub and pinned to a commit; each `SKILL.md` in it becomes a skill in the library, so a session on any device is offered the same ones. `list_skill_packs` and `sync_skill_packs` manage them, with `GET`/`POST`/`DELETE /api/v1/skillpacks` behind them. Packs sync at startup and daily.

  What makes a hundred skills affordable is that the prompt never carries their steps. The hub ranks them against the request and puts **at most three** lines in it, name and trigger only; a request that matches nothing is offered nothing beyond one line saying `list_skills` exists. `read_skill` returns the whole text when, and only when, one turns out to fit. A skill's own references, checklists and scripts come with it and are opened by `read_skill_file` — until then a skill that points at its files is no longer pointing at nothing.

  A skill marked `disable-model-invocation` — a router, a picker, a "show me three versions" — is kept, listed and readable by name, but never put in front of a model by itself. See [docs/architecture/skills.md](docs/architecture/skills.md).

- **A pack cannot take anything from the user.** It never overwrites a skill the user wrote, never un-dismisses one they turned off, and removing a pack keeps any skill they had corrected, with its source rewritten to say why. A skill reads only its own folder: `read_skill_file` resolves the path *after* following symlinks, so a link committed in a repository cannot reach the rest of the hub's disk. Fixture directories are left out of the walk, because a pack's own tests often hold copies of real skills, and the same `SKILL.md` committed once per agent is imported once rather than twenty times.

## 1.2.2

- **A Windows agent that updates itself really does start again now, and this time the cause is proven.** The restart ran `schtasks /Run /TN "Tether Agent"` through `exec.Command("cmd", "/c", …)`, which makes Go escape the argument — and cmd.exe does not read Go's escaping. schtasks got `Invalid argument/option - 'Agent"'` and did nothing, on **every** relaunch, before and after 1.1.2. Nothing ever saw that error because the helper's output goes nowhere. The command line is now passed as written through `SysProcAttr.CmdLine`. ([#96](https://github.com/Mahaveer86619/tether/issues/96))
- **The restart no longer opens a terminal on your screen.** It was spawned with `DETACHED_PROCESS`, and Windows ignores `CREATE_NO_WINDOW` when that is set, so the helper had no console and Windows gave it a fresh visible one the moment `ping` wrote to it. A black window appeared, and closing it — the natural thing to do — killed the restart before it got anywhere. `DETACHED_PROCESS` is gone; a child outlives its parent on Windows regardless.
- **The restart says what it did.** `restart scheduled` with the pid and the exact command line, so a device going quiet after an update leaves something to read instead of nothing.

The 1.1.2 note said this was fixed. It was not: swapping `timeout` for `ping` removed a real second-order problem and left the quoting underneath it untouched. The tests now pin the quoting, the absence of `DETACHED_PROCESS`, and that the helper outlives the process that started it.

## 1.2.1

- **`edit_file` no longer doubles the indentation of what it writes.** An indented `old_string` was trimmed on the way out of the hub while `new_string` was passed through untouched, so the trimmed text matched *inside* the line's own indentation and the replacement landed after it: `    a = 1` became `        a = 11`. It reported success either way, which made it quietly dangerous in Python and YAML — an edit that looks applied and is not valid. Both sides now cross untouched, with a test that pins the whitespace reaching the device.
- **The issue triage reads the code it is judging.** The pass ran in a scratch folder while its brief claimed the repository was checked out "on this machine", so the first real run judged 1.2.0's issues against a checkout five releases old — it noticed, said so, and confirmed everything rather than closing on stale evidence, which is the behaviour the brief asks for, but it should not have been in that position. `-issue-repo-dir` says where the checkout is and the session runs there; it is told to `git fetch` and check it is current first, and to give nothing a `fixed` verdict when it is behind or missing.

## 1.2.0

- **The agents can say what Tether is like to use.** They are the only ones who see a tool that needs three calls where one would do, or a description that sends them the wrong way; the user sees only the answer, late or wrong, and cannot tell why. `give_feedback` records it the moment it happens, `list_feedback` shows what has already been said, and once a week — Saturday, unless `-feedback-review-day` says otherwise — the hub reads the new feedback together with how Tether was actually used and writes an Insights report: rules, skills and context changes, each approved one at a time. Nothing is applied for the user; an agent proposing changes to the thing it runs on should not be able to make them. `review_feedback` runs it now instead of waiting. Feedback is masked on the way in, so a path, a device name or a token that was on screen mid-task is never stored. With `-feedback-repo owner/repo` and `TETHER_FEEDBACK_TOKEN` each piece is also filed as an issue; without both it stays on the hub, because an issue on a public repository cannot be taken back. See [docs/product/feedback.md](docs/product/feedback.md).
- **The issue tracker keeps itself honest.** A tracker an agent files into fills up fast, and one nobody tidies stops being worth reading. Once a week a session reads every open issue, checks it against the code that is checked out, and gives a verdict: `confirmed` (labelled, stays open), `duplicate` (closed as not planned, naming the issue it duplicates), `fixed` (closed as completed, quoting the file or test), `not_an_issue` (closed), `needs_info` (labelled, stays open). Every verdict is commented publicly for whoever opened it. `housekeep_issues` and `POST /api/v1/issues/housekeeping` run the pass now; `list_issues` reads the tracker without it. The limits are in code, not asked for in a prompt: the hub holds the token so a triaging session never sees it, an issue labelled `keep` is refused outright, a pass may close at most fifteen, a verdict without a reason is refused, pull requests are left alone, and every closing comment says to reopen if it is wrong. Closing is reversible, which is what makes the pass safe to run unattended; filing is not, which is why that half stays off until a repository and token are set.
- **`start_job`, `start_session` and `create_chat` give back their ids as fields, not inside a sentence.** `start_job` answered `"Started job 0249e31c on minipc. Follow it with..."`, so a caller had to pull the id out of English — and passing the sentence on gave `unknown job Started job 0249e31c on minipc...`. They return `{id, node, name}`, `{session, node}` and `{chat, session, node}` now, with the sentence kept as `note`. Herdr was itself parsing that sentence with a regular expression, which is gone.

## 1.1.2

- **A Windows agent that updates itself starts again.** It did not: the restart ran `timeout` to wait for the old agent to exit, but the relaunch has no console, so `timeout` failed at once and `schtasks /Run` fired while the old agent still held the task — which Task Scheduler then dropped, because the task may not run twice. The device went silent until someone logged in or reinstalled it by hand, and the hub said nothing. It waits with `ping` now, which needs no console, and asks three times over about nine seconds; the task's `IgnoreNew` setting is what makes asking again safe, since a second agent can never start alongside the first. ([#96](https://github.com/Mahaveer86619/tether/issues/96))

This had been swallowing devices quietly for weeks: `gpu-desktop` on 22 December and `laptop` on 25 December both vanished within two minutes of being offered an update, each with the new binary on disk and `"starts": 0` in its marker file. An agent still on 1.1.1 or older carries the old restart, so it needs one manual start after taking this release; after that it looks after itself.

## 1.1.1

Three things the first live run of 1.1.0 showed.

- **A skipped step no longer reads as a successful one.** A step that never ran was reported as `exit_code: 0` beside `(skipped)`; it now says `skipped: it did not run` and carries no exit code at all.
- **`run` says that nothing survives the call.** When the command ends, whatever it left running ends with it, as a job's process group does — so `run "something &"` does not work, and the tool's description and the guide now point at `start_job` for that.
- **A kill reports a round number.** `killed after 2.99998626s` is now `killed after 3s`.

## 1.1.0

Fewer calls, fewer blind spots. An agent driving Tether spent most of its jobs on `cat`, `grep`, `tail` and a `curl` against localhost — three calls each and a job record left behind for every one. That work is now one call, and the things that used to be guessed at are said out loud.

- **`run`: a command and its output, in one call.** It blocks until the command ends and returns the exit code with stdout and stderr **apart**, without making a job. Pass `steps` to run several in order: each one's exit code and output come back separately and the rest are skipped once one fails, so a failure in the middle of `cmd1; cmd2; cmd3` is never hidden. A pipeline fails when any stage did (`pipefail`, on by default). `start_job` is unchanged and stays for work that must outlive the call; its description now says so.
- **Nothing is cut silently.** Output over `max_bytes` per stream sets `truncated`; a command that passes `timeout_seconds` has its whole process group killed and sets `timed_out` with the reason; a short read says which `offset` to read on from.
- **`read_file`, `write_file`, `edit_file`.** One file on a device, with no shell in the way: no heredoc to quote, no `sed` with hand-escaped `$` and `&`. `edit_file` matches `old_string` exactly and **refuses an ambiguous match** instead of guessing, says how many times it found it, and keeps the file's line endings.
- **`wait_for`: block on work Tether did not start.** It runs a check on the device every `interval_seconds` until the exit code or a `match` regular expression says done — an existing server, someone else's build, a port coming up. The hub does the polling; the agent makes one call. Same 900-second cap and "call again to keep waiting" as the other wait tools.
- **`job_logs` is no longer tail-only.** `head`, `offset`+`limit`, a `match` regular expression and `since_offset` read the job's whole log file on the device, so the first section of a long run is not lost and a 50 MB build log is filtered there rather than shipped here. `tail` alone behaves exactly as before.
- **Secrets are used, not seen.** `secrets_from` and `env` work from `run` as well as `start_job`: the values are put in the command's environment and replaced by `[redacted:KEY]` in every stream, every step and every job log line. The file tools refuse `.env` and the like outright.
- **Job records stop piling up.** `delete_job` forgets a finished job and its log, and the hub reaps by itself: a job that ran under a minute, exited 0 and ended over 15 minutes ago is dropped, and only the newest 200 finished jobs are kept. Anything that failed, was stopped or did real work stays.

The new tools need a device agent on **1.1.0** or newer; an older one is refused with a message naming its version rather than left to time out, and `start_job` still works there. Agents update themselves when idle.

## 1.0.1

- **Notifications are per chat, and off until you turn them on.** Each chat has a notify flag (the bell in its header, `PATCH /api/v1/chats/{id}` with `notify`, the `set_chat_notify` tool, `tetherctl chat-notify <chat> on|off`). Only a chat with the flag on tells you when a turn finishes or fails; a session outside any chat never notifies. The global switch in Settings still only turns delivery on or off, and never overrides a chat that is off. A looping session no longer floods the phone.
- **Fewer, clearer notifications.** Repeats from one chat within five minutes replace the earlier notification with a count ("Run base (3)"). The body is the turn's final reply, not text before a tool call and not your last prompt. Approvals and questions still notify even when the chat's flag is off.
- **A one-time question.** When a chat's flag has never been set, its first finished turn puts "Turn on notifications for this chat?" in the chat, with Turn on and Not now.

The app (0.21.0) carries the bell and the one-time prompt; it stays a connection and status view.

## 1.0.0

The first release of core as the product. Tether reaches and runs work on any of your devices, from any agent harness, over your own Tailscale network: **devices** and their live state, **jobs** and **Claude Code sessions** on any of them, **token routing with budgets and automatic fallback**, and **one MCP surface** every client talks to — Herdr through `tether-herdr`, Claude Code, OpenCode, `tetherctl`. No app, nothing public, one hub you own.

Everything in 0.21.x, and since then:

- **A whole device in one run.** `deploy/windows/bootstrap-device.ps1` and `deploy/linux/bootstrap-device.sh` take a machine from nothing to a Tether node: Tailscale, the OpenSSH client and server, Claude Code, OpenCode, `tetherctl` and the paired agent. Windows asks for admin once, by itself, and does the rest as you, so the tools land in your profile. Port 22 opens to the tailnet range only. `tetherctl pair` and the new `tetherctl invite <name>` print the exact one-liner; an invite joins the device as its own new user. (#64, in part)
- **Pairing no longer fails silently.** An empty `-fingerprint` made PowerShell swallow the pairing code, so a device installed an agent with no token and died on start. The arguments are built as a list and pairing fails loudly when no token is written.
- **Jobs keep their last words.** `wait_for_job` and `wait_for_jobs` settle before answering, so a finished job's trailing output is never cut off; a job's folder expands `~`, `$VAR` and `%VAR%`; a job that never started reports `did not start` instead of exit code 0. (#84)
- **The Herdr bridge mirrors state again.** `GET /api/v1/state` is protojson, which writes a 64-bit count as a string; the bridge read it as a number and failed on every poll, so no pane ever got an agent state. It now reads both forms. Verified live: 37 tools forwarded, real tool calls, clean polling.

Known and deliberate, tracked for 1.1: `start_session` starts Claude Code only (#71, #79); a trusted tailnet login still acts as the owner (#82); no home device (#83); no phone app (#80); workspaces, sync and the second brain are not in core yet (#61, #62, #65).

## 0.21.1

- **Fix `smoke`.** A job's final state can arrive just before its last output lines; the `smoke` tool now briefly drains trailing logs before deciding, so a successful smoke isn't reported `not ok`. (Found by live verification on the deployed 0.21.0 hub.)

## 0.21.0

Core-only release; OpenCode is the client, the Flutter app is discontinued. (milestone core 0.21: OpenCode + MCP)

- **OpenCode + MCP.** Tether core is an MCP server behind OpenCode. `initialize` carries a capability guide generated from live state (tools, profiles, budgets, devices, version + compatibility); `tether_guide`; `GET /llms.txt` for any token holder; `list_profiles`, `pick_model`, `token_status`, `model_set_budget`; verb-first tool descriptions + examples; **MCP output size cap**; `ping`; version handshake; audit. (#66, #74, #76)
- **Wait, don't poll.** `wait_for_job` / `wait_for_jobs` block until a job ends (timeout is a result, not an error; ≤900s); `job_status` adds `ended_ms`, short `log_tail`, running hint; job changes wake every waiter. (#73)
- **Smoke check.** `tetherctl smoke <node>` + MCP `smoke`: harmless scratch job (hardware report, optional NVIDIA GPU check, tiny compute timing, write/read-back), waits, prints state + logs, cleans up scratch + job, never starts a Claude session; Windows `cmd` 8191 handling + script-file support. (#67)
- **Windows agent at logon.** `install-agent.ps1` registers a start-at-logon task for the current user with a limited principal (reviewed). (#63)
- **Sessions.** `list_sessions` reports `chat`, `unlinked_only`; `attach_session` links/unlinks; unique chat names; chats merge; restarts keep one chat. (#59)
- **Lead wake.** A finished task wakes its lead with the task's last reply. (#57)
- **Trusted teammate logins.** `-trust-tailnet-logins`. (#58)
- **Devices.** Device registry from agent heartbeats; tailnet-only background reconcile. (#60)
- **App discontinued.** Flutter app marked discontinued; not in install or core release; app track CI kept, not run on core. (#68)
- Deferred to a later core: #61/#62 workspaces+sync, #64 installers, #65 second brain, #70 Rust app, #71 OpenCode worker, #72 remove chats, #75 Tailscale admin, #77 OpenCode acceptance automation.

## 0.20.0

- **Run servers and long scripts on any device.** Start a job on a device from the app or from a chat, watch its log, and stop, pause or resume it. A device's GPU and memory show on the Devices page and in the lead's list of machines, so work that needs a GPU goes to a machine that has one.
- **Projects.** A project is a named folder, on one or more devices. Chats sit in a project, and the sessions a chat starts show nested under it in the sidebar, with markers for what needs you and what is running. One-off chats are quieter, below the projects. "Add to projects" on a session turns its folder into a project.
- **Rewind a chat.** Go back to before any of your messages, or the last one, 2 back or 3 back, and the message returns to the composer to edit. A recap shows where a chat stood when you open it after a break, a context meter shows how big a chat has grown, and past a threshold it offers to continue in a fresh session with a summary.
- **Standing rules and Insights.** Save rules (for example, don't commit unless asked) for everywhere, one device or one project, and every session in a chat follows them. Insights turns your own history into numbers and, on request, recommendations for rules and skills.
- **Tasks that hit the usage limit wait and carry on.** A task stopped by the 5-hour limit shows as waiting with the time it resumes, and carries on by itself after the reset.
- **Cleaner screens.** The new-chat screen is just the box. Tasks a chat starts get a short title instead of their whole first message, the chat's to-do progress shows one segment per step, and a message sent while Claude was busy no longer stays "Queued" after you press Stop.
- **Share a GPU device on your terms.** An owner can give a teammate jobs-only or full access for chosen hours and days, in a time zone they choose. Outside that window a teammate's session is held back and their new jobs are refused unless they ask to wait.
- **Book time on a shared device.** Reserve a block on a node so a training run or server has the machine to itself. Overlapping bookings are refused, slots show on the Devices page, and the owner or the person who booked can cancel one at any time.
- **Jobs wait for free time.** A job can be set to start in the next free window or in a booked slot. It starts by itself when that time arrives, and pauses when the window closes or the slot ends, so the owner gets their device back.

## 0.18.1

- **What a task reports comes back as a card.** When a session you handed to another machine finishes, its result now shows in the chat as a card instead of a grey line: the task's title, the device and folder it ran on, and its reply drawn properly with lists, tables and code. A long reply folds with a fade and a Show all button, and Open goes to the task's own session. A failed task says so in red, with why. Needs the hub and the app both updated; they update themselves.

## 0.18.0

- **A second brain for your Claude Code sessions.** Memories, decisions and references that every session on any of your devices can keep and find again: `remember`, `recall`, `project_brief` and more, reached through the hub like its other tools. Memories belong to everything, one project, one task or one session, and a note can be tied to a function or file, so it is marked out of date when that code changes. It is one small program with one database file (about 3 MB, a few MB of memory idle, a recall in a few milliseconds), and runs on the hub's machine. When `codebase-memory-mcp` is installed there, the brain also reads your code graph: `index_project`, `symbol_context` (where a function is, what calls it, and every note about it) and `check_stale`. It needs one setup step on the hub's machine, `deploy/linux/enable-brain.sh`; see `docs/operations/running.md`.
- **Coming back to Tether just works.** Open it from the recents, or after the system cleared it from memory, and it no longer says a device is offline when it is not. It checks the connection to the hub and quietly mends it: a fresh connection, a look at the network, and Tailscale started, or switched off and on when its tunnel went stale in the background. A lost connection shows as connecting for a few seconds with your devices as they were, and only goes offline if it stays down.
- **A clear message when it cannot be mended.** If every fix fails, a card says what is wrong (no internet, Tailscale off or signed out, Tailscale on but not getting through, the hub's machine not answering, or the hub refusing this app) and what to do about it, with Try again and Open Tailscale.
- **Release notes you can read.** What's new before an update is laid out as a list of changes with their titles in bold and the details beneath, in the app and in the Windows updater's window, instead of plain text with the marks left in.

## 0.17.8

- **Delivered files start folded.** The files a session handed over show as one line (the count and the newest file) above the message box, and open on tap, so they no longer push the conversation up.
- **A usable Files view in a chat.** The files Claude changed are listed newest first, six as tabs and the rest under an "older" menu, and a file you pick from the menu stays on screen. It still follows the newest change until you pick one.
- **Settings lines up.** The theme chips are equal columns across the width, the devices on your tailnet line up with the paired devices above them, a long list of tags no longer squeezes a device's name into a column of letters, and the version line under About wraps instead of breaking.

## 0.17.7

- **Home is a chat app.** It opens on a new chat: a greeting, the folders you work in to pick from, and the message box at the bottom. Tether still picks the folder for you when you don't. A switch at the top, New | Chats, goes to the list of every chat.
- **One side menu, no bottom bar.** On a phone the menu button opens it; on a desktop it sits beside the page and folds away. It holds New chat, Devices, History, Files, Routines and Usage, **Projects** (the folders you continue work in, each with its chats) and **Chats** (everything, one-off questions included).

- **Remote projects.** A cloud icon in a chat opens *Remote project*: pick another device and the project's folder is copied there through git on the hub, the chat moves there, and after every turn the folder that was worked in is sent up and the other one follows. Only one device writes at a time, and your own branch and uncommitted work are never rewritten. A project's `.env` and config files are kept sealed on the hub instead of in git, set up from the same sheet, and written only to devices you allow.

## 0.17.6

- **Smooth, like a phone.** Lists bounce at their ends, pages slide in and swipe back, switching between Home, Chats, Devices and the rest cross-fades, and chats, files and messages fade in as they are loaded, including the ones you scroll up to. Every page leaves 15% of the screen empty under its last item.
- **Pull down to refresh** on Home, Chats, Devices, History, Files, Usage, Routines and Settings; in a chat, pull the oldest message down.
- **Windows updates through WinSparkle.** The desktop app checks a signed `appcast.xml` on the GitHub release and installs with the setup program, which swaps the app cleanly. Android reads GitHub first and the hub second. Windows apps older than this one still update from the zip, one last time.
- **The notification tunnel can run in Docker.** The hub gives the tunnel to an on-demand-tunnel-cf service (`-tunneld`), asks it for the current address and sends that to every app, so the address stays in sync as it changes.

## 0.17.5

- **Notifications.** Send a prompt and leave: your phone is told when Claude finishes, when it needs an approval or has a question, or when a session fails. Turn it on under Settings, Notifications (Finished, Needs you, Failed, and a test button). An Android service listens quietly while the app is closed and stays silent while the app is on screen.
- **Reached with or without Tailscale.** The hub can open a Cloudflare tunnel (`-notify-tunnel`) that serves only notifications, with a token that opens nothing else, and tells your apps its address as it changes. Through the tunnel only titles travel, not what Claude said; the full text comes over Tailscale.
- **A Files view.** Chat beside the files Claude is changing: a tab for each file and its changes as live, syntax-highlighted diffs that follow the newest one. It replaces Split. On a phone the three views are one button in the header.
- **A better Terminal view.** The transcript draws tables with box characters, frames and colours code by language, shows each edit as a coloured diff, a write as its new text, and to-dos as a checklist.

## 0.17.4

- **A more reliable update on Windows.** The release carries a small updater program that swaps the app for the new version, checks the new version comes up, and puts the old one back if it does not. It no longer depends on a script starting after the app exits.
- **Check for updates** in Settings, with the app and hub versions.
- **Chat, Split and Terminal views** of a conversation: the same timeline drawn as chat, as a terminal transcript, or both side by side.
- **Files a session delivers** (a build, an export) show as cards above the composer with Download, and a program says it is one. A session's `.tether/out/` folder is delivered to its chat.
- **Delete a chat** from its menu; the sessions it held stay.
- **First run finds your hub.** A new install looks for the hub among the devices on your Tailscale network (the desktop can list them; most devices don't run Tether, so only the ones that answer are shown), remembers hubs it has connected to, and connects by tap, pairing code or QR code.
- **Settings folds away.** Devices, Workspaces and Codebases are collapsible sections with counts, so the page stays short.
- **Better matching of where a chat runs.** The folders you work in most break ties between machines with the same repo, your home and app-data folders are no longer treated as projects, and suggested workspace folders come from where your projects really are.
- **Each device has a checklist** from its agent: Claude Code found, hooks installed, Tether's tools registered, git, tmux and a writable data folder, with what to do about anything missing.

## 0.17.3

- **Back works like a phone.** Switching between Home, Chats, Devices and the rest no longer piles up history; Back closes what you opened, then goes Home, then leaves. A chat, Settings, Home and Back no longer reopens the chat.
- **A new look, starting with Home.** A terminal-style start box with your pinned skills as `/skill` chips, run cards with step bars for what is working, a card for each chat, small mono labels, and the Tether theme as the default dark look. The chat box is a prompt too. Text on the accent colour is dark where white would be hard to read.
- Destinations on wide screens no longer show a back arrow.

## 0.17.2

- **Fix: the Windows app now applies its update.** After Restart to update, the helper that swaps in the new version never started, so the app came back on the old version and offered the update again. It now starts the right way, and the update screen no longer loops.

## 0.17.1

- **One command ships a release** from your own machine: `make ship ARGS=--patch` tests, builds the hub, agents, APK and Windows app, and deploys over ssh with the usual backup and rollback. Apps and agents then update themselves.
- **Files reach the chat.** Anything a session leaves in `.tether/out/` is delivered as a file you can download, and a chat's Files list is available from the hub.
- **Machines say what they can build** (Flutter, Android SDK, Docker and so on), shown on the device card and in the lead's prompt.
- **Skills are offered by fit.** A new chat is offered the three skills that match its request instead of all of them, and you can pin skills to Home.
- **An audit log** of tool calls and skill decisions on the hub.
- **Home, Chats and History** are separate places, the phone bar gets More, Inter and JetBrains Mono are built in, and a new Tether look is available under Appearance.

## 0.17.0

- **Updates in the app.** The app checks for a new release when it starts and every few hours, and the hub announces one as soon as it has it. A banner shows the release notes, with Update and Skip this version. On Android the update downloads, is checked, and opens the installer; on Windows it is applied when the app restarts. A release can require an update from versions that are too old.
- **Agents update themselves** through the hub when they're idle. They keep the previous binary and go back to it if the new one can't reach the hub.
- **Releases are built and deployed by CI.** Tagging `vX.Y.Z` tests, builds the hub, agents, tetherctl and the signed APK on the hub's machine and the Windows app on GitHub. The release is published with checksums and `latest.json`, and the hub's machine is deployed with a backup and automatic rollback. `make release` does the same by hand.

## 0.16.0

- **Chats.** The app works like a chatbot: chats with titles you can rename, a history, and the sessions behind each chat linked to it, including ones Claude starts on other machines.
- **Where a chat runs** is matched from what you write, picked by you, or worked out by Claude, and can be changed; the conversation carries over.
- **New navigation:** Chats and Monitor, a redesigned sidebar, an icon rail on tablets, and a bottom bar on phones.
- A message sent from the app no longer shows twice, and pasted text no longer shows its `<pasted_content>` tags.

## 0.15.0

- Prompt cards for dialogs on screen, a persistent outbox for queued messages, permission modes, a clearer interrupt, the devices screen in install order, and background backups while an app is in use.
