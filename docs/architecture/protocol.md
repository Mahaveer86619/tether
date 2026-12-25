# Protocol (contract v1)

The source of truth is [`proto/tether/v1`](../../proto/tether/v1): `tether.proto` (frames, commands, events) and `render.proto` (timeline items, Markdown blocks, tool cards). Go code is generated with `buf generate`; the Flutter app will generate Dart from the same files.

There are two hops:

- **Agent ↔ hub:** carries the configured CLI's output *raw*. Agents never interpret it.
- **Hub ↔ client:** carries rendered, typed timeline items plus chat, session, job and token-status events. A client - app, `tetherctl`, MCP caller or Herdr bridge - never sees raw agent output.

The v1 boundary is [core-first-v1.md](../plans/core-first-v1.md): every chat is created and owned at the hub, and Herdr is an external client that consumes this contract instead of a bundled Tether app. Hub-first chat creation, agent profiles, delegation tools and synced token state are added here as the core work lands.

Claude is never instructed how to format replies. Whatever Claude Code emits is accepted as-is and turned into contract types by the hub (`server/internal/render`).

## Framing

Every WebSocket text message is one `Frame`, encoded with protojson. Exactly one body field is set:

```json
{ "v": 1, "id": "c9…", "seq": "812",
  "timeline": { "session": "6b01a2b8-…", "items": [ … ] } }
```

| Field | Meaning |
|---|---|
| `v` | Contract version. Breaking changes bump it; new fields are additive. |
| `id` | Set by the sender of a command. |
| `replyTo` | On `ack` / `error` (and the subscribe end-of-replay marker): the command's `id`. |
| `seq` | On `timeline` frames: the session's highest sequence number in the frame. |

Clients must ignore body types and fields they don't know.

## Connecting

The first frame on a connection is a hello carrying the shared token (`TETHER_TOKEN`):

- Apps send `clientHello {token, clientName, platform}` and get back `welcome {nodes, sessions, pendingApprovals}`: everything needed to draw the dashboard. The welcome also says who the app is: `deviceId` (its paired device, empty for the admin token or a trusted tailnet) and `clientIp` (the address it connected from). Every `nodeStatus` carries `ip`, the address its agent connects from, so the node whose `ip` equals `clientIp` runs on the app's own machine. `GET /api/v1/state` fills both fields for the caller too.
- Agents send `agentHello {token, status}`.

Afterwards the hub pushes `nodeStatus`, `sessionInfo`, `approvalRequested` and `approvalResolved` to every client as they change.

## App → hub commands

| Body | Does | Reply |
|---|---|---|
| `subscribe {session, afterSeq}` | Replays timeline items changed after `afterSeq`, then streams live changes. The hub also asks the owning agent to mirror the transcript, so history and terminal sessions load. | Timeline frames, then an empty `timeline` frame with `replyTo` set: end of replay. |
| `unsubscribe {session}` | Stops the stream. | `ack` |
| `createSession {node, cwd, prompt, model, permissionMode, name}` | Starts a new headless session on a node. | `ack {session}` with the new id |
| `sendMessage {session, text, fork}` | Sends a follow-up: pasted into the tmux window, written to the headless process, or, if no process is running, the agent resumes the session. With `fork`, continues in a new session id and leaves the original untouched. Refused with `terminal_active` while a session you started yourself is open (`host: terminal`). | `ack {session}` |
| `interruptSession {session}` | Stops the current turn; the session stays open. Works for tmux, headless and (on Windows) your own terminal sessions. | `ack` |
| `stopSession {session}` | Ends a session the agent hosts (tmux or headless). Refused with `terminal_active` for your own terminal sessions. | `ack` |
| `approvalDecision {approvalId, decision, message, answers}` | Answers a permission prompt (`kind: TOOL`), a folder-trust dialog (`kind: FOLDER_TRUST`) or Claude's questions (`kind: QUESTION`, from `AskUserQuestion`; `inputJson` holds the questions). For a question, `answers` maps each question's text to the chosen option labels, joined with ", ", or to the user's own words; the agent adds them to the tool's input as `answers`, which is how a host answers it. Allowing with no answers tells Claude the user didn't answer. | `ack` |

### REST

The same commands are available over HTTP, with `Authorization: Bearer <TETHER_TOKEN>`. Bodies and responses are protojson.

| Method and path | Body | Response |
|---|---|---|
| `GET /api/v1/state` | | `Welcome` |
| `GET /api/v1/sessions/{id}/timeline?after=<seq>` | | `TimelinePage`: items changed after `seq`, ordered by `ord`, plus the session's latest `seq` |
| `POST /api/v1/sessions` | `CreateSession` | `Ack {session}` |
| `POST /api/v1/sessions/{id}/messages` | `{text, fork}` | `Ack {session}` |
| `POST /api/v1/sessions/{id}/interrupt` | | `Ack` |
| `POST /api/v1/sessions/{id}/stop` | | `Ack` |
| `POST /api/v1/sessions/{id}/archive` | `{archived}` | `Ack`. Marks a session done, or not, for every client. The flag (`SessionInfo.archived`) belongs to the hub: agent updates keep it, and it clears when the session starts working again. |
| `POST /api/v1/sessions/{id}/rebuild` | | `Ack`. Drops the session's timeline and re-renders it from the transcript the next time it is mirrored, e.g. after the renderer learns a new line type. `seq` keeps growing, so clients merge the rebuilt items by id. Refused (`busy`, 409) for a live headless run. |
| `POST /api/v1/approvals/{id}` | `{decision, message, answers}` | `Ack` |
| `POST /api/v1/pairing-codes` | | `PairingCode {code, expiresMs, certFingerprint}`: one-time, 10 minutes |
| `POST /api/v1/pair` | `PairRequest {code, kind, name, platform}` | `PairResult {device, token}`. The only call without a token. `kind` is `client` (an app) or `node` (an agent, bound to `name`). |
| `GET /api/v1/devices` | | `DeviceList` |
| `GET /api/v1/sessions/{id}/lineage` | | `LineageEvents`: forks (and later branches, merges and abandons) the session is part of, as child or parent, oldest first. Kept in the hub's `lineage_events` table for the second brain. |
| `GET /api/v1/workspaces` | | `Workspaces {roots}`: the folders on each node that new projects are created in |
| `PUT` / `DELETE /api/v1/workspaces` | `WorkspaceRoot {node, path}` | `Workspaces`. Adds or removes a root. |
| `GET /api/v1/usage` | | `UsageSummary`: each node's plan limits (`PlanUsage`) and tokens for the last 5 hours, today and 7 days; the week's sessions, most tokens first |
| `PUT /api/v1/preferences` | `Preferences {themeMode, palette, accent}` | `Ack`. App settings shared by every client; sent to all of them as a `preferences` frame, and included in `Welcome`. |
| `GET /api/v1/tailnet` | | `Tailnet {devices, error}`. The device registry: every node the caller may see with its `state` and last-seen from heartbeats, placed on its machine from the hub's last background `tailscale status` read, with the apps connected from it; the admin also sees the tailnet's other machines. No request reads Tailscale. See [devices.md](devices.md). |
| `DELETE /api/v1/devices/{id}` | | `Ack`. Revokes the device and closes its connections. |
| `GET /api/v1/pages?session=` | | `PageList`: pages sessions made under `.tether/pages/<name>/`, newest first, each with a 7-day signed `url` to its `index.html` |
| `GET /p/{session}/{name}/{exp}/{sig}/{file}` | | The page's newest version of that file. No token: the signature is the credential. Served with `Content-Security-Policy: sandbox …`, so the page runs as an opaque origin. |
| `GET /api/v1/codebases` | | `CodebaseList`: each codebase with its latest snapshot and its `.env` files as paths and key names; never values |
| `POST /api/v1/codebases/{id}/snapshot` | | `Ack`. Asks the codebase's node for a fresh snapshot. |
| `GET /api/v1/codebases/{id}/snapshots` | | `SnapshotList`, newest first |
| `GET /api/v1/chats` | | `ChatList`, newest first. Also in `Welcome.chats`, and pushed as `chat` frames when one changes. See [chats.md](chats.md). |
| `POST /api/v1/chats` | `CreateChat {prompt, target, attachments, model, capability, permissionMode, title, clientId, profile, mode}` or `{session}` | `Chat`. Starts the chat's first session where `target` says (or makes a chat of an existing session). In v1 this is the canonical hub-owned creation path for every client: `profile` names a core agent profile, `mode` is `main` or `subagent`, and `capability` lets core pick a model. |
| `PATCH /api/v1/chats/{id}` | `UpdateChat {title?, archived?, notify?}` | `Chat`. An empty title hands naming back to the title job. `notify` turns the chat's finished-turn notifications on or off ([notifications](../plans/notifications.md#per-chat-notifications)). A name another of the owner's chats has is refused with `name_taken` 409. |
| `POST /api/v1/chats/merge?apply=true` | | Admin only. Plain JSON `{applied, backup, groups:[{title, keep, fold, active, sessions}], titles:[{session, from, to}]}`. Without `apply`, only says what it would do. See [chats.md](chats.md#merging-chats). |
| `POST /api/v1/chats/{id}/messages` | `SendMessage {text, attachments, clientId}` | `Ack {session}`: the active session, or a new one at the chat's target if that one is gone. |
| `POST /api/v1/chats/{id}/target` | `SetChatTarget {target, move, text}` | `Chat`. With `move`, the conversation carries over to a new session there. |
| `POST /api/v1/chats/{id}/links` | `LinkSession {session, role, unlink}` | `Chat` |
| `GET /api/v1/chats/{id}/context` | | `ChatContext {chat, messages, notes}`: everything said in the chat, kept after its sessions go, plus what post-processing jobs made of it |
| `POST /api/v1/repos` | `{id}` | `{id, path}`. Makes the hub's bare git repository for a project; `/git/<id>.git` is then served by git's `http-backend` to any valid token (apps, agents), for `git clone/fetch/push`. |
| `GET /api/v1/chats/{id}/remote` | | Plain JSON: `{on, repo, remote:{repo, branch, source_node, source_cwd, mirror_node, mirror_cwd, state, error, synced_ms}}`. `repo` is set for a chat in a project folder even when `on` is false. `state`: pending, syncing, synced, failed. |
| `POST /api/v1/chats/{id}/remote` | `{on, node, allow_secrets}` | 202. On: pushes the chat's folder, has `node` pull it, and moves the chat there. Off: stops syncing; both copies stay. |
| `GET /api/v1/projects/{repo}/files` | | `{files:[{path, keys, updated_ms}]}`: the project's setup files by path, with key names for `.env`-style files; never values |
| `PUT /api/v1/projects/{repo}/files` | `{path, content}` | Seals a setup file in the vault. Paths stay inside the project; 256 KB at most. |
| `DELETE /api/v1/projects/{repo}/files?path=` | | |
| `GET /api/v1/projects/{repo}/files/content?node=` | | The files with their contents, for an agent that has pulled the project. 403 unless the device is allowed (`POST /devices`). |
| `GET`, `POST /api/v1/projects/{repo}/devices` | `{node, allow}` | The devices allowed to receive the project's files. |
| `POST /brain/mcp`, `GET /brain/healthz` | one MCP JSON-RPC message or batch | The second brain's MCP server (tether-brain), forwarded by the hub when started with `-brain`; 404 without one, 502 when the brain is down. See [second-brain-rust.md](../plans/second-brain-rust.md). |
| `GET /api/v1/targets?prompt=` | | `TargetSuggestions {candidates, pick}`: the folders the user works in, best match for the prompt first, and what auto would pick |
| `GET` / `PUT /api/v1/profiles` | `AgentProfileList` on PUT | The core-owned CLI profiles clients may name. PUT is admin-only; clients cannot supply a command or arguments of their own. |
| `GET /api/v1/token/status` | | `TokenStatus`: every ranked `ProviderBudget` for the caller, with budget, used and remaining tokens, quota state, privacy notes and the last routing decision. Also in `Welcome.tokenStatus`. |
| `GET /api/v1/token/events` | | `UsageEventList`: the caller's recent model calls, newest first. |
| `PUT /api/v1/token/budgets` | `BudgetSet {provider, model, budgetTokens, rank, enabled, quotaState}` | Admin-only. Changes ranking, budget or quota for one model (or a whole provider when `model` is empty); shared with every client on the next `welcome`. |

Agents also use the `SyncProject` command and its `SyncResult` frame (push the folder to the hub's repository, or pull it; see [remote-projects.md](../plans/remote-projects.md)), and `POST /api/v1/codebases/found` (`FoundCodebases`, what a scan of the workspace roots found), `POST /api/v1/codebases/{id}/manifest` (a `SnapshotManifest`; answers `MissingBlobs`), `PUT /api/v1/blobs/{sha}` (one file, checked against its hash), `POST /api/v1/codebases/{id}/snapshots` (records the snapshot), `POST /api/v1/codebases/{id}/error`, and `PUT /api/v1/codebases/{id}/env` (`EnvFiles`, sealed into the vault). To restore, the hub machine's agent reads `GET /api/v1/snapshots/{id}/manifest`, `GET /api/v1/blobs/{sha}` and `GET /api/v1/codebases/{id}/env/files`; the last one only answers requests from the hub's own machine.

Errors are an `Error {code, message}` body with a matching status: `unauthorized` 401, `invalid_code` 401, `invalid` 400, `unknown_model` 400, `unknown_profile` 400, `quota_exhausted` 503, `not_found` 404, `name_taken` 409, `terminal_active` 409, `busy` 409, `rate_limited` 429, `node_offline` 503.

## Core-owned routing

A client names a profile and, optionally, a capability or a model. It never supplies a CLI command. The hub resolves `AgentProfile` to an installed CLI (`claude`, `agy` or `opencode`), ranks the models in `TokenStatus`, and writes the chosen model into the session. All devices and users see the same catalog and budget state; a pinned model that is exhausted falls back to the next ranked model, then (for a sub-agent) to another profile.

The default main profile is `claude-main` (Claude Code). `opencode-main` makes an OpenCode CLI session the lead agent; `opencode-worker` and `antigravity-worker` are sub-agents. Big Pickle is the highest-ranked OpenCode free model, so it is the automatic pick for a large-context sub-agent and the explicit pick when a main chat names `opencode-main`. OpenCode free models require OpenCode 1.18.0+; if a machine hides them with `OPENCODE_DISABLE_FREE_MODELS=1`, core marks them unavailable and falls back. The `notes` on each `ProviderBudget` carry the privacy caveat (for example, prompts to Big Pickle may be used to improve the model, while DeepSeek Flash and Hy4 Flash list zero retention).

### MCP tools at `/mcp`

`POST /mcp` takes one JSON-RPC message with `Authorization: Bearer <TETHER_TOKEN>`. `tools/list` returns these tools; `hc schema` in Herdr exposes the same OpenRPC view through a bridge.

**Robustness (minimal, #76).** `ping` answers `{}`. `initialize` reports `serverInfo` version plus the hub's core compatibility range. Tool errors return `isError: true` with a readable message (not a crash); the hub audits each call with the caller. **Every tool result is size-capped** (256 KiB, truncated with `...[truncated]`). `list_sessions` reports `chat`, `unlinked_only`, and `attach_session` links/unlinks. `smoke` runs a harmless scratch check on a device. (Idempotent `start_job` client keys and fully structured error codes are not yet provided; OAuth-for-MCP and session resumption are deferred.)

`initialize` returns the capability guide as `instructions`: what this hub can and cannot do, built from live state (tools, profiles, budgets, devices, version), so any model starts from the truth rather than a stale description. `GET /llms.txt` serves the same text as plain text to a token holder; it has no address, account name or secret. `tether_guide` with topic `overview` returns it too.

| Tool | Does |
|---|---|
| `list_profiles` | The core profile catalog: ids, kinds, commands, capabilities and protocol. |
| `pick_model` | Preview the exact auto-picker result for a role, profile, capability or model pin. |
| `token_status` | The caller's shared budgets, quota states, privacy notes, last decision and recent usage events. |
| `budget_set` | Admin only: change rank, budget, enabled flag or quota state for every device. |
| `create_chat` | Start a hub-owned chat: `mode` (`main`/`subagent`), `profile`, `model`, `capability`, target and first prompt. |
| `list_chats` | The caller's chats, each with its sessions oldest first, how each joined, and which one is active. |
| `delegate_task` | Start a bounded sub-agent in an existing chat; accepts the same profile/model/capability choices. |
| `wait_for_subagents`, `collect_results`, `cancel_task` | Wait for, gather or stop delegated work without touching the main session. |
| `tether_guide` | Explain how Tether works and list the live tools; topic `overview` is the capability guide. |
| `job_status`, `job_logs` | See jobs and their state, including `ended_ms` and a short log tail. |
| `wait_for_job`, `wait_for_jobs` | Block until one job, or several (`any` or `all`), finish or the timeout; a timeout returns the state, not an error. |
| `run`, `wait_for` | Run a short command on a device and get its output in the same call, or block until a check on it passes. |
| `read_file`, `write_file`, `edit_file` | One file on a device, without a shell. A file the vault holds is refused. |

A Herdr bridge calls `pick_model` when a pane needs a model, then `create_chat` (or `delegate_task` for a child). `pane.report_agent` and `pane.report_metadata` record the chosen profile and model; Herdr's `session.snapshot` and `events.subscribe` reconcile the pane after reconnect. `hc connect` speaks the same NDJSON JSON-RPC, so `hc send` and `hc wait --children all` work against the mapped sessions. The bridge contract, auth and reconnection rules are in [herdr-bridge.md](herdr-bridge.md). To restore a CLI session outside the hub: `agy --conversation <id>` for Antigravity, or `opencode --session <id>`; a fresh OpenCode task is `opencode run --model opencode/big-pickle "<prompt>"`.

```json
{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{
  "name":"pick_model",
  "arguments":{"mode":"subagent","capability":"long_context"}
}}
```

The result text is JSON: `{"profile":"opencode-worker","provider":"opencode","model":"big-pickle","cli_model":"opencode/big-pickle","reason":"best ranked opencode model for long_context (rank 95, ok)"}`. The same choice is what `delegate_task` makes. To pin Big Pickle as a lead agent:

```json
{"jsonrpc":"2.0","id":2,"method":"tools/call","params":{
  "name":"create_chat",
  "arguments":{"prompt":"Review this repo","mode":"main","profile":"opencode-main","model":"opencode/big-pickle"}
}}
```

Omitting `profile` and `model` keeps Claude Code as the lead. Omitting only `model` lets core auto-pick from the catalog. `budget_set` with `quotaState: "exhausted"` makes core fall back on every device until an admin clears it with `quotaState: "ok"`.

Agents send `usageReport` frames with token usage per assistant message, read from the transcripts they index: input, output, cache writes and cache reads. They send what's new after each scan, and everything again on each new hub connection. The hub keeps one row per message in its `usage` table, holding the largest count seen per field, and applies the same counts to core's `TokenStatus` budgets.

`CreateSession.createCwd` makes the agent create the folder before starting: a new project in a workspace root. On tmux it also accepts Claude Code's folder-trust prompt for that folder, since the user just made it.

Agents also send `planUsage` frames: what `claude -p /usage --no-session-persistence --settings '{"disableAllHooks":true}'` prints for their Claude login.
- It runs every 5 minutes and on connect.
- It's local, so it uses no tokens. The flags keep it out of the session list and stop it firing hooks. (`--bare` would skip hooks too, but also the subscription login.)
- The hub keeps the latest report per node: the "Current …: N% used · resets …" lines as `limits`, plus the raw text, since the format isn't a stable interface.

Sessions carry their lineage, owned by the hub like `archived`: `parent` (the session they split off from), `forkPoint` (the parent's last timeline item at that moment) and `lineage` (`fork`; later `branch`).

Claude Code wraps pasted text in `<pasted_content id="…">…</pasted_content id="…">`. That includes every message an agent pastes into a tmux session for an app. The renderer takes the tags out of user items and queued placeholders, and keeps the ids in `UserText.pasted_ids`, so the text matches what was sent.

User messages carry `source`, set by the hub: the name of the app or tool that sent it through the hub, or `terminal` when it was typed in the session's terminal. It's stored with the message, survives a rebuild, and is part of the history the second brain will read.

A QR code for pairing carries `tether://pair?hub=<ws url>&code=<code>&fp=<certificate sha256>`; `fp` is only there for a hub with a self-signed certificate.

Errors come back as `error {code, message}` with `replyTo`. Codes: `not_found`, `node_offline`, `invalid`, `terminal_active`, `unauthorized`, `internal`.

## Sessions

`sessionInfo` carries the dashboard view of a session (`sessionRemoved {session}` means it no longer exists): title, node, cwd, branch, model, to-dos, last cost, `state` (`idle`, `running`, `awaiting_approval`, `ready`, `terminal_active`, `error`), `host` (`none`, `headless`, `tmux`, `terminal`) and, for tmux sessions, `attachCommand`. `terminalInput` is set on Windows terminal sessions the agent can type into. See [hosting.md](hosting.md).

Interactive (tmux and terminal) sessions have no `result` item at the end of a turn, because the transcript doesn't record one. Clients see the turn end when `state` changes from `running` to `ready`.

## Timeline items

A session is an ordered list of `TimelineItem`s. Clients keep a map keyed by `itemId`, **replace** an item whenever it arrives again, and sort by `ord` (stable, assigned on first sight). `seq` only says which updates a client has seen.

| Kind | Content |
|---|---|
| `user` | A prompt you or a client sent. |
| `markdown` | Assistant text parsed into blocks; `streaming: true` while still arriving. |
| `thinking` | Thinking text, when Claude Code exposes it. |
| `tool` | A tool card (below), updated as it runs and finishes. |
| `notice` | Slash commands, interruptions, compaction, errors. |
| `result` | End of a turn: status, turns, duration, cost. |

`parentToolUseId` is set on items produced inside a sub-agent, so clients can nest them under its card.

### Markdown blocks

`heading`, `paragraph`, `list` (ordered, start, items with optional `checked`), `code {lang, text}`, `table {align, header, rows}`, `quote`, `divider`, `image`. Inline text is a list of `Span {text, bold, italic, code, strike, link}`.

While text streams, the hub re-parses the whole text block on each update and coalesces updates to at most one every 100 ms per session. An unterminated code fence already renders as code. A table appears once its header and separator rows have arrived.

### Tool cards

| Tool | Card detail |
|---|---|
| `Bash`, `PowerShell` | `shell {shell, command, description}` |
| `Edit`, `MultiEdit` | `edit {path, unifiedDiff, added, removed}` |
| `Write` | `write {path, preview, lines}` |
| `Read` | `read {path, offset, limit}` |
| `Grep`, `Glob` | `search {pattern, path, glob}` |
| `TodoWrite` | `todos {todos}`; also copied to the session's `todos` for the dashboard |
| `Task`, `Agent` | `agent {description, subagentType, prompt}` |
| `WebFetch`, `WebSearch` | `web {url, query}` |
| anything else | `generic {inputJson}` |

`status` goes `PENDING` (input still streaming) → `RUNNING` → `SUCCEEDED` / `FAILED`. `output` holds the tool result; long output keeps the first 200 and last 100 lines, with `omittedLines` set.

## Item identity

The live stream and the transcript file describe the same session, so they must produce the same ids:

- assistant blocks: `<message id>:<block index>`
- tools: the `tool_use` id
- user text, notices, results: a prefix plus the line's `uuid`

This makes ingestion idempotent: the hub can feed a session from either source, or both, in any order. A transcript replay never resets a finished tool card.

## Agent ↔ hub

| Body | Direction | Payload |
|---|---|---|
| `agentHello` | agent → hub | token, node status |
| `sessionIndex` | agent → hub | sessions found on disk or run by the agent, with their state |
| `rawEvents` | agent → hub | `source` (`STREAM` or `TRANSCRIPT`), original JSON lines, and for transcripts the byte offset reached |
| `approvalRequested` | agent → hub | a permission prompt (from the hook or a headless run) or a folder-trust dialog |
| `approvalResolved` | agent → hub | a prompt was answered on the node itself, usually in the terminal |
| `nodeStatus` | agent → hub | updated status, e.g. running session count |
| `agentCommand` | hub → agent | `start`, `send`, `interrupt`, `mirror {session, fromOffset}`, `stopMirror` |
| `approvalDecision` | hub → agent | the app's answer |

The hub stores each session's transcript offset, so re-subscribing resumes mirroring where it stopped.

## Jobs

Processes an agent supervises for the hub; see [jobs.md](jobs.md).

| Method and path | Body | Response |
|---|---|---|
| `GET /api/v1/jobs?node=` | | `JobList`, newest first |
| `POST /api/v1/jobs` | `JobSpec {node, cwd, command, name, env, envFrom: [{repo, file, keys}], port, restart, restartLimit, checkpoint, needsGpu, queueWhenBusy, schedule}` | `Job` (state `starting`, or `queued` when it waits for free time). Without `node`, `needsGpu` picks a machine with a GPU. `403 device_window_closed` outside a grant's hours, `409 slot_conflict` when someone else holds the node; a job with `queueWhenBusy`, `schedule: "next_free"` or a slot id waits instead. `503 node_offline`, `409 unsupported` for an agent too old for jobs, `404 not_found` for an unknown slot. |
| `POST /api/v1/jobs/{id}/stop`, `/pause`, `/resume`, `/restart` | | `Job` as it was; the new state follows as a `job` frame. `409` for stop, pause or resume of a job that is not running. A `queued` job can be stopped. |
| `DELETE /api/v1/jobs/{id}` | | `Ack`. Forgets an ended job here and on its device. A `queued` job must be stopped first. |
| `GET /api/v1/jobs/{id}/logs?tail=N` | | `JobLogTail {lines}`: the last N lines the hub has (200 by default, 2000 at most) |

Frames: `job` (hub → app, whenever a job changes; a job without `spec` was forgotten), `jobReport {jobs, full}` and `jobLog {job, lines, replace}` (agent → hub), and `agentCommand.job {id, action, spec, secretEnv}` (hub → agent; actions `start`, `stop`, `pause`, `resume`, `restart`, `forget`).

### Device sharing and slots

A `DeviceGrant` carries `access` (`full` or `jobs`), optional `startHour`, `endHour`, `days` (`mon,tue,...`, empty for all) and `timezone` (empty for the node's local time). Equal start and end hours mean 24/7; a start after the end is an overnight window. Grants are set with `PUT /api/v1/nodes/{node}/grants` and removed with `DELETE /api/v1/nodes/{node}/grants/{user}`, as before.

| Method and path | Body | Response |
|---|---|---|
| `GET /api/v1/nodes/{node}/slots` | | `DeviceSlotList` (earliest start first), in every visible `nodeStatus` too |
| `POST /api/v1/nodes/{node}/slots` | `BookSlotRequest {user, startMs, endMs, notes}` | `DeviceSlot` (at most 48 hours); `409 slot_conflict` when it overlaps another booking |
| `DELETE /api/v1/nodes/{node}/slots/{slot}` | | `Ack`; only the person who booked it, the device owner or a hub admin may cancel |

A booked slot gives its user access for that block; the device owner always keeps priority. The scheduler dispatches waiting jobs when their grant window or booked slot opens, and pauses non-owner jobs when it closes.

MCP tools: `start_job`, `job_status`, `job_logs`, `wait_for_job`, `wait_for_jobs`, `stop_job`, `pause_job`, `resume_job`, `delete_job`. `job_status` reports `ended_ms` and a short `log_tail`, and a hint while the job still runs; `wait_for_job` and `wait_for_jobs` block until it ends (or the timeout, at most 900 seconds) instead of polling.

`job_logs` takes `tail` (the hub's in-memory tail, as before) or `head`, `offset`+`limit`, `match` and `since_offset`, which read the whole log file on the device through `agentCommand.logQuery` → `jobLogPage`. The answer carries `total_lines`, `matched`, `first_line`, `next_offset` and `truncated`.

### Direct commands and files

Work that finishes within the call does not become a job; see [jobs.md](jobs.md#direct-commands-and-files).

Frames: `agentCommand.exec {id, cwd, steps, continueOnError, timeoutSeconds, stdin, env, secretEnv, maxBytes, pipefail}` → `execResult {id, exitCode, stdout, stderr, truncated, timedOut, durationMs, error, steps[]}`; `agentCommand.file {id, op, path, content, oldString, newString, offset, limit, mode, maxBytes, replaceAll, append}` → `fileResult {id, ok, error, content, truncated, size, lines, firstLine, replacements, path}`; `agentCommand.logQuery {id, job, head, tail, offset, limit, match, sinceOffset, maxBytes}` → `jobLogPage {id, lines, firstLine, totalLines, nextOffset, truncated, matched, error}`. Each answer echoes the command's `id`, which is how the waiting hub call finds its own.

MCP tools: `run`, `wait_for`, `read_file`, `write_file`, `edit_file`. They need an agent on **1.1.0** or newer; an older one is refused with `409 unsupported` naming its version, rather than left to time out.

`nodeStatus` also carries the machine's hardware: `gpus [{name, memoryBytes}]`, `memoryBytes`, `cpus`, and the node's `slots` and (to its owner) `grants`.
