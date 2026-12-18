# Hub-central v1

Status: **shipped in core 1.0.0**, except the rows below marked otherwise, which moved to 1.1. Core only. Refines [core-first-v1.md](core-first-v1.md) and finishes [shared-workspace.md](shared-workspace.md). Work was tracked in the GitHub milestone [core 0.21: OpenCode + MCP](https://github.com/Mahaveer86619/tether/milestone/3). The issues of the earlier milestone (#43, #49 to #56) were closed as superseded on 2026-12-02.

## Direction (2026-12-02): OpenCode is the client

The Tether apps are discontinued: no app releases, no app features. OpenCode (its TUI and its mobile app) is the UI, and Tether core is an MCP server behind it.

- **What the MCP gives the connected model:** the devices (online state, hardware, GPU), their sessions and jobs, token budgets and model ranking (`token_status`, `pick_model`), delegation (`delegate_task`, `wait_for_subagents`, `collect_results`) and the second brain (knowledge graph and RAG) for shared context.
- **Delegation:** the main agent (Claude Code) can hand simpler tasks to smaller or free models itself, within the budget and ranking policy the hub enforces.
- **Where things live:** the hub (home lab or a remote cloud machine) is the authority. A NAS is a storage target for the workspace copy, artifacts and brain data; the hub's machine does not have to be the NAS.
- **Access:** devices on the tailnet are trusted. A teammate on their own Tailscale account is let in by login with the hub flag `-trust-tailnet-logins` (an explicit allow-list), so no app, invite or user account is needed for them.

See also [opencode-setup-app.md](opencode-setup-app.md): the setup app, the OpenCode bridge and the removal of chats from core.

## Principles

- **One authority.** The hub holds chats, sessions, jobs, workspaces, the device registry, budgets and the second brain. Agents and clients (OpenCode, `tetherctl`, Herdr) are views and executors.
- **One workspace per project directory.** A workspace is a named project folder held on the hub and kept in step on every device that imports it.
- **A chat never forks.** Restarting, resetting context to save cost, or moving to another device creates a new session under the same chat.
- **The hub is the single point of failure by design.** If it is down, chats are unavailable. There is no per-device fallback.
- **A finished task wakes its lead.** The chat does not wait to be polled.

## Work

| Issue | What | State |
|---|---|---|
| [#57](https://github.com/Mahaveer86619/tether/issues/57) | Tell the lead when a task session ends | built and tested, committed |
| [#58](https://github.com/Mahaveer86619/tether/issues/58) | Trust a teammate's Tailscale login (`-trust-tailnet-logins`) | built and tested, committed |
| [#59](https://github.com/Mahaveer86619/tether/issues/59) | Chat and session grouping, attach unlinked sessions | built and committed: unique names, merge, list_chats; `list_sessions` `chat` + `unlinked_only`, `attach_session`; unlinked-app view deferred |
| [#60](https://github.com/Mahaveer86619/tether/issues/60) | Device registry from heartbeats | built and committed; verify after release |
| [#61](https://github.com/Mahaveer86619/tether/issues/61) | Workspace object, one per project directory | not started |
| [#62](https://github.com/Mahaveer86619/tether/issues/62) | Workspace sync, offline catch-up, NAS target | not started |
| [#63](https://github.com/Mahaveer86619/tether/issues/63) | Windows agent starts at logon | built and committed (reviewed; logon trigger + limited principal) |
| [#64](https://github.com/Mahaveer86619/tether/issues/64) | One-command installers, doctor, MCP registration | not started |
| [#65](https://github.com/Mahaveer86619/tether/issues/65) | Second brain on the hub, shared by every CLI | not started |
| [#66](https://github.com/Mahaveer86619/tether/issues/66) | OpenCode as the client: MCP config and an end-to-end flow | docs written; live-hub verification pending release |
| [#67](https://github.com/Mahaveer86619/tether/issues/67) | `tetherctl smoke`: run a job on a remote device | built and tested: `tetherctl smoke` + MCP `smoke`, scratch+cleanup, portable script; Windows script-file + quoting handled; real-GPU verification manual |
| [#68](https://github.com/Mahaveer86619/tether/issues/68) | Mark the app discontinued, out of install and release | docs done; app track CI kept, not run on core; app out of default install; code kept |
| [#70](https://github.com/Mahaveer86619/tether/issues/70) to [#72](https://github.com/Mahaveer86619/tether/issues/72) | Rust setup and admin app, the OpenCode bridge, remove chats from core | not started |
| [#73](https://github.com/Mahaveer86619/tether/issues/73) | `wait_for_job`: wait for a job to end instead of polling | built and tested, committed |
| [#74](https://github.com/Mahaveer86619/tether/issues/74) | Generated capability guide for any model | built and tested, committed |
| [#76](https://github.com/Mahaveer86619/tether/issues/76) | MCP robustness | minimal done: output size cap + docs; `ping`, version/compatibility, audit client name already exist; idempotent `start_job`, structured error codes, OAuth-for-MCP, session resumption deferred |
| [#75](https://github.com/Mahaveer86619/tether/issues/75) | Tailscale admin control | not started |
| [#77](https://github.com/Mahaveer86619/tether/issues/77) | Automated OpenCode acceptance test | not started (plan's manual checks recorded) |
| [#69](https://github.com/Mahaveer86619/tether/issues/69) | Release core 0.21.0 (not 1.0.0) | after the rest |

Suggested order: #57 and #58 are done; next #63 and #67 (small, found while setting up the GPU desktop), then #60, #61, #59, #62, #64, #65, #66, #68, and #69 last. #60 and #61 are independent.

## Chats and sessions

- A chat has an id, belongs to one workspace, and has a name that is unique inside it.
- A chat has an ordered list of sessions and one active session. Restart, cost reset and device move append a session; the chat id, name and history stay.
- **Finding (2026-11-30):** the hub database has no two chats with the same name (14 chats, 70 sessions, 44 chat-to-session links, no orphans), and restarts already add sessions to the existing chat. 26 sessions are linked to no chat, which the app probably showed as repeats. A backup was taken before the read (on the hub's machine, in a `backups/` folder next to the database). So the fix is listing and attaching unlinked sessions, not de-duplicating chats (#59).
- `tetherctl chats attach` and `tetherctl chats merge` are dry runs by default, back up first and are idempotent.
- The lead is told when a task it started ends a turn: an idle lead is sent the task's last reply, a busy one gets it when its turn ends (#57).

## Jobs and the guide

- `wait_for_job` and `wait_for_jobs` block an MCP call until a job ends (or the timeout, at most 900 seconds) and return its state, `ended_ms`, exit code and last log lines. A job change wakes every waiter, so no polling is needed; a timeout is a result with the current state, not an error (#73).
- `job_status` now carries `ended_ms`, a short `log_tail` and a hint while the job still runs.
- The hub generates one capability guide from live state: the tools with examples, profiles, ranked budgets, devices, version and compatibility range. It is `initialize.instructions`, `tether_guide` topic `overview`, and `GET /llms.txt` for any token holder; it never includes an address, account name or secret (#74).

## Workspaces

| Field | Meaning |
|---|---|
| `id`, `name` | stable id; name unique per owner |
| `root` | the project directory on the hub's copy |
| `default_device`, `default_profile` | where and with which agent a new chat starts |
| `memory scope` | the second-brain namespace for this project |

Chats, jobs and notes carry a workspace id. A device adds a workspace by importing it; nothing is copied by hand.

## Device registry

- Each agent keeps a heartbeat connection to the hub. That connection is the source of truth for state: `online`, `offline` or `catching up`, with hardware (GPU model and VRAM), capabilities, agent version and last-seen time.
- The hub reads `tailscale status` only when pairing a device and in a slow background reconcile. Internal code calls one hub function for the device list.
- On Windows the agent starts at logon by itself (#63); with nobody logged in it stays offline unless auto-login or a boot-time task is set up.

## Sync and offline catch-up

- The hub keeps an append-only change log per workspace; each device stores the last position it applied.
- A returning device sends its own offline changes first, then pulls the log from its position.
- Same-file edits produce a conflict copy. `.git` has a single writer.
- A session or job that kept running while its device was away reports on reconnect and is marked `lost` only after a timeout.

## Install

One command per role on Linux, macOS and Windows (`install.sh hub`, `install.sh agent --code <code>`): installs hub, agent and `tetherctl`, starts the service with a logon or boot trigger, checks Tailscale and the `claude`, `opencode` and `agy` CLIs, registers the hub's MCP server and the brain with each CLI it finds, and prints the pairing code. Core only; no app. Extends [first-run.md](first-run.md).

## The second brain on the hub

The hub runs `tether-brain`, so every device and every CLI shares one memory, scoped per workspace.

## Tests

- Restart and cost reset on a chat leave one chat with two sessions; merge and attach work on a seeded set and are idempotent.
- A task that ends wakes an idle lead and a busy lead (after its turn); a task waiting on a usage limit does not.
- Killing an agent's connection moves its device to `offline`; reconnecting returns it to `online` without a tailscale call.
- Two devices edit the same file offline; on reconnect both changes survive.
- A job running through an offline period reports on reconnect and is not marked `lost`.
- `wait_for_job` returns as the job ends, and a timeout returns the state rather than an error; `wait_for_jobs` returns with one job done (`any`) or every one (`all`).
- Every MCP tool has a name, description, example and input schema, and its description starts with a verb.
- The capability guide names the live devices, profiles and tools, carries no address, and is what `initialize`, `tether_guide` `overview` and `GET /llms.txt` return; `/llms.txt` needs a token.
- The installers run in a clean container for hub and agent.
- `tetherctl smoke <node>` runs a job on a device and reads it back.

## Setup notes

- The GPU desktop (a teammate's Windows machine) is paired as one of the owner's devices and runs a core 0.20.0 agent. Sessions there use the machine user's Claude login. The Tether app is also installed there but unused; addresses and account names are in `.local/hub-central-handoff.md`, which is not committed.
- The agent installs hooks in the machine user's `~/.claude/settings.json` (backed up) and registers the hub's MCP server with Claude Code. Tell the machine's user.

## Rules for whoever continues

- Core and app are separate release tracks; this work is core only. See [core-first-v1.md](core-first-v1.md) and `docs/operations/releasing.md`.
- Never push without being asked; commit locally per feature. Keep addresses, hostnames and account names out of committed files.
- The hub's data is on the hub's machine; take a backup before touching it.
- `go vet ./...` and the hub tests before every commit.
