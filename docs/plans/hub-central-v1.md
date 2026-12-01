# Hub-central v1

Status: plan. Refines [core-first-v1.md](core-first-v1.md) and finishes [shared-workspace.md](shared-workspace.md). The hub is always on and is the only place chats live. Devices run sessions and jobs; they hold no chats of their own.

## Principles

- **One authority.** The hub holds chats, sessions, jobs, workspaces, the device registry, budgets and the second brain. Agents and clients (app, `tetherctl`, Herdr) are views and executors.
- **One workspace per project directory.** A workspace is a named project folder held on the hub and kept in step on every device that imports it.
- **A chat never forks.** Restarting, resetting context to save cost, or moving to another device creates a new session under the same chat.
- **The hub is the single point of failure by design.** If it is down, chats are unavailable. There is no per-device fallback.

## Chats and sessions

- A chat has an id, belongs to exactly one workspace, and has a name that is unique inside that workspace.
- A chat has an ordered list of sessions and one active session. Restart, cost reset and device move append a session and make it active; the chat id, name and history stay.
- `tetherctl chats merge` folds existing same-name chats (the duplicates left by past restarts) into one chat with several sessions, keeping the oldest id. It is a dry run unless given `--apply`, and the hub database is backed up first.
- The app and CLI group sessions under their chat and show the active one.

## Workspaces

| Field | Meaning |
|---|---|
| `id`, `name` | stable id; name unique per owner |
| `root` | the project directory on the hub's copy |
| `members` | users and their roles, from [teams.md](teams.md) |
| `default_device`, `default_profile` | where and with which agent a new chat starts |
| `memory scope` | the second-brain namespace for this project |

Chats, jobs and notes carry a workspace id. A device adds a workspace by importing it; nothing is copied by hand.

## Device registry

- Each agent keeps a heartbeat connection to the hub. That connection is the source of truth for state: `online`, `offline` or `catching up`, with hardware, capabilities, agent version and last-seen time.
- The hub reads `tailscale status` only when pairing a device and in a slow background reconcile that fills in addresses and tailnet names. Internal code calls one hub function for the device list and never shells out to tailscale.
- The registry is pushed to every client on change, so the lists agree everywhere.

## Sync and offline catch-up

- The hub keeps an append-only change log per workspace. Each device stores the last position it applied.
- A device that comes back sends its own offline changes first, then pulls the log from its stored position.
- Two devices editing the same file produce a conflict copy beside it, never a silent overwrite. `.git` has a single writer.
- A session or job that kept running on a device while it was away reports its state on reconnect. It is marked `lost` only after a timeout.

## Install

One command per role, on Linux, macOS and Windows:

```
install.sh hub
install.sh agent --code <pairing code>
```

The script installs the binaries, starts the service, checks for Tailscale and for the `claude` and `opencode` CLIs and says what is missing, registers `tether-brain` as MCP with each CLI it finds, and prints the pairing code at the end. On Windows the same flow runs from PowerShell. This extends [first-run.md](first-run.md).

## The second brain on the hub

The hub runs `tether-brain`, so every device and every CLI (Claude, OpenCode, Antigravity) shares one memory, scoped per workspace.

## Build order

1. Chat and session model, and `tetherctl chats merge`. First, because it removes the visible duplicates. Find the real cause in the data before changing code.
2. Heartbeat device registry; remove on-demand tailscale calls.
3. Workspace as an object that chats belong to.
4. Change log, sync and offline catch-up.
5. Installer scripts.
6. The brain on the hub, registered with each CLI.

Steps 1 and 2 are independent.

## Tests

- Restart and cost reset on a chat leave one chat with two sessions; the merge command folds a seeded set of duplicates and is idempotent.
- Killing an agent's connection moves its device to `offline`; reconnecting returns it to `online` without a tailscale call (the status function is a stub that fails the test if called).
- Two devices edit the same file offline; on reconnect both changes survive.
- A job running through an offline period reports on reconnect and is not marked `lost`.
- The installer runs in a clean container for hub and agent.

## Status and handoff

As of 2026-12-01. Tracked in the GitHub milestone `v1: hub-central`.

| Step | Issue | State |
|---|---|---|
| 1 Chats own sessions, merge command | #49 | in review on `feat/hub-central-v1`; run `tetherctl chats merge -apply` on the hub after deploy |
| 2 Heartbeat device registry | #50 | in review on `feat/hub-central-v1`; see [devices.md](../architecture/devices.md) |
| 3 Workspace object | #51 | not started |
| 4 Sync and offline catch-up | #52 | not started |
| 5 One-command installers | #53 | not started |
| 6 Brain on the hub | #54 | not started |
| Release core 0.21.0 (not 1.0.0) | #55 | after the six above merge |

### What was found about the duplicate chats

The hub database has no two chats with the same name (14 chats, 71 sessions, 46 chat-to-session links). Restarts, moves and handoffs already add sessions to the existing chat. None of the 29 unlinked sessions has a chat's name or a parent in a chat.

The repeats were session titles. Until Claude names a session, the agent reports the start of its first prompt as its title, and `mergeSession` let that replace the title the hub gave. For sessions the hub starts, that first prompt is the hub's own text, so 29 sessions were called "My message is long, so it is in the attached file…" or "This continues an earlier conversation…", and they showed as rows with one name under the Tether, FK-wvs, BMO and Drone sim chats and in their folders.

Fixed in #49: the hub keeps its own title over such a preamble, chat names are unique per owner, `list_chats` (MCP) and `tetherctl chats` show each chat's sessions with the active one, and `tetherctl chats merge` folds same-name chats in one folder and restores the titles (tasks from their brief, continuations from the chat). On a copy of the hub database it planned no folds and 29 retitles; a second run found nothing.

### Shaurya's desktop

A teammate's GPU desktop (Windows, GTX 1080 Ti) is being added as a device under the teammate's own account, not the owner's.

Done: the core 0.20.0 agent binary and installer script and the 0.20.0 Windows app are on the desktop, checksums verified, in a `tether-setup` folder in the teammate's home. The agent is not installed or paired, because the hub had only the owner's user.

Waiting on people:

1. The owner creates an invite (Settings > Team > Invite).
2. The teammate enters the hub address, the code and a name on the app's setup screen.
3. The teammate makes a pairing code (Settings > Add a device).
4. Run `install-agent.ps1` on the desktop with that code (over ssh from the laptop, or by the teammate). The agent starts when the Tether app opens.
5. Check the device is online with the GPU in its hardware report. The teammate can then share it with the owner from Devices.

Private details (addresses, account names, ssh alias) are in `.local/hub-central-handoff.md`, which is not committed.

### Rules for whoever continues

- Core and app are separate release tracks; this work is core only. See [core-first-v1.md](core-first-v1.md) and `docs/operations/releasing.md`.
- Never push without being asked; commit locally per feature. Do not run `dart format` on the app. Keep addresses, hostnames and account names out of committed files.
- The hub's data is on the hub's machine; take a backup before touching it.
