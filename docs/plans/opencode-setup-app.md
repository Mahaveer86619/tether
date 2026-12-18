# Tether setup app and the OpenCode bridge

Status: plan. Part of [hub-central-v1.md](hub-central-v1.md). Replaces the Flutter apps and the Tether chat with a small setup and admin app, and makes OpenCode the place where chats happen.

## Decision

- **Chats are OpenCode's.** Tether core no longer owns a chat object. A conversation is an OpenCode session. Tether keeps what OpenCode does not have: devices, jobs, workspaces, token budgets, model ranking, the second brain and delegation to other machines.
- **A small Rust app** does setup and administration. It is not a chat client. Everything else a user does happens in OpenCode with the Tether MCP connected.
- **Every device can be bridged.** On any machine with the app, OpenCode is installed and wired to Tether core, so the model there sees the other devices, the budgets and the memory.

## The app

One Rust binary, `tether`, that serves a local web page and opens it in the browser (an optional tray icon can come later). A local page needs no webview and works the same on Windows, macOS and Linux. It drives the existing core binaries (`tether-hub`, `tether-agent`, `tetherctl`) and does not reimplement them.

### Onboarding: four steps at most

1. **Role.** This machine is the hub, or it joins a hub. To join, the app lists the machines on the tailnet (from the local Tailscale status) and the owner picks the hub; a pairing code is only asked for when the hub does not already trust this machine through Tailscale.
2. **Install.** The app checks what is there and installs what is missing: OpenCode (the v2 installer), `tether-agent` (and `tether-hub` and the brain on the hub), with a start at logon. Each check shows ok, fix or skip.
3. **Connect.** The app registers the Tether MCP (and the brain) in OpenCode, and in Claude Code if it is installed, and starts OpenCode's background service so it is ready. OpenCode's own login is a button that opens its sign-in; free models need no key. It never turns on auto-approve by default.
4. **Test.** A one-click check: the model lists the devices through the MCP and a short job runs on another machine. Then "Open OpenCode".

### Admin page

Devices (online state, GPU, version, last seen), pairing codes and trusted logins, token budgets and the model ranking, delegation workers and their limits, the brain (status, scope, backup), logs, updates, and uninstall. No chat.

## The bridge

- **OpenCode to core:** the MCP registration (`opencode mcp add --global tether --url <hub>/mcp`, with a header only when the hub needs a token). The agent already does the same for Claude Code.
- **Core to OpenCode:** the agent can start OpenCode sessions as workers on its machine (`opencode run`, its server or its ACP mode), so the main agent anywhere can delegate to a free model on any device. A finished worker wakes the delegating session through the MCP, not through a chat.
- **Context:** the hub's brain is registered with OpenCode on every device so they share one memory, scoped per workspace.

## What gets removed from core

The chat object and its routes, chat targets, chat sharing, the per-chat remote mirror and the chat parts of the render timeline that only the app used. Sessions stay as the unit that runs on a device. This is a large change and happens after the bridge works, so that nothing is lost on the way.

## Order

1. Bridge: OpenCode registration in the agent, OpenCode workers, wake through the MCP.
2. The setup app (Rust): the four steps first, then the admin page.
3. Remove chats from core, and mark the Flutter app discontinued.
4. Release as core 0.21.0 (the bridge and the installer) and a later core for the removal.

## Test results (2026-12-02, by hand, no code changed)

| Check | Result |
|---|---|
| OpenCode registers the hub's MCP (laptop 2.4.2, hub machine 2.4.3) | `connected`, no token (tailnet trust) |
| A free OpenCode model finds the tools and calls `list_nodes` | works; correct devices, GPU, online state |
| Claude through OpenCode starts a job via Tether and monitors it | works: the job ran OpenCode with a small free model on the hub's machine, no OpenCode login needed, exit 0 in about 3 s |
| The same job started from a Claude Code session | works |
| Hub services start by themselves on Linux | tether-hub, tether-agent, tether-brain enabled, active, linger on |

Found, now tracked:

- ~~The deployed hub (0.20.0) has 23 MCP tools; `list_profiles`, `pick_model` and `token_status` exist only in source. Needs the release (#69).~~ Shipped: core 1.0.0 serves 37 tools, those three among them.
- `start_session` and `list_sessions` are Claude Code only; an OpenCode worker is only possible as a job, with no budget or usage attached (#71).
- Jobs cannot be waited on, so a delegating model polls in a burst (#73).
- The capability text a model sees is short and Claude-specific (#74).
- No way to manage Tailscale from Tether (#75).
- MCP robustness: auth modes, retries, limits (#76). Automated version of these tests: #77.
