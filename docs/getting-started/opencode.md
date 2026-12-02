# OpenCode as the client

OpenCode is the client; Tether core is its MCP. Nothing app-specific is needed. The Flutter app is discontinued.

## 1. Connect Tether MCP

OpenCode connects to the hub's MCP server at `/mcp`. The hub's WebSocket address `ws://<hub-tailnet-name>:7420/ws` maps to `http://<hub-tailnet-name>:7420`; use the hub's Tailscale name, nothing is public.

```sh
opencode mcp add tether --global --url http://<hub-tailnet-name>:7420/mcp
opencode mcp list        # expect: connected
```

- **Auth.** On a tailnet-trusted setup (`-trust-tailnet-logins`, see [running.md](../operations/running.md)) no token is needed; hands-on tests show `connected`. Otherwise add an auth header carrying `TETHER_TOKEN`. Never put tokens in committed config; keep them in `.local/`.
- **Models and tools.** Switch model in OpenCode, pick any provider, or pin `model` on `start_job`. Tether also routes: `list_profiles`, `pick_model`, `token_status`, `model_set_budget`; `opencode-main` / `opencode-worker` profiles exist. Free OpenCode models need no OpenCode login.
- **Capability discovery.** `tools/list` lists every tool; `tether_guide` (`topic: overview` / `tools` / `jobs` / `sessions` / `security`) and `GET /llms.txt` (any token holder) describe what this hub can do from live state; `initialize.instructions` carries it.

## 2. End-to-end flow

A minimal check, then real work:

1. `tetherctl smoke <node>` or MCP `smoke` — a short harmless scratch job on a device; verifies the agent, job pipeline and cleanup; never starts a Claude session. (`tetherctl smoke <node>`.)
2. `list_nodes` — which machines are online, OS, GPU.
3. `start_job` (`node`, `cwd`, `command`, or a script file; `wait_for_job` / `wait_for_jobs` to block; `job_status`, `job_logs`, `stop_job`) — run a server/script/long job on any device. `start_session` starts a **Claude Code** session (not OpenCode today, #71); use `start_job` to run `opencode run …` on another machine as a job.
4. `wait_for_session`, `read_session`, `send_message` — follow a session.
5. `save_artifact` / `list_artifacts` / `read_artifact` — shared files; `list_sessions` + `attach_session` manage chat linkage; `list_sessions unlinked_only` finds orphan sessions.

## 3. Security posture

Run your own fork of OpenCode against your own hub. Hub + per-device agents on **Tailscale**, nothing public. Keep secrets in the hub secret store and on the target device; never in model context, plugin source, MCP output, or committed files. Don't enable auto-approve; hub-level `trust-tailnet-logins` currently grants trusted logins the **owner's** identity (a follow-up would scope it down) — prefer per-device tokens for least privilege. Tool calls on a target device run as **that device's user**. See [security.md](../architecture/security.md).

## Status

Core 0.20.0 is deployed today; the MCP/guide/job features here (#57, #58, #59, #73, #74, `wait_for_job`, `attach_session`, `smoke`, `list_profiles`, `pick_model`, #76 caps) are in source pending the core 0.21.0 release. `start_session` is Claude-Code-only; an OpenCode worker is a job today (#71 deferred). No Flutter app.
