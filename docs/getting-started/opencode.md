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

## A new device of yours

One script per OS takes a device from nothing to a Tether node in one run: **Tailscale** (installed and signed in), **OpenSSH** client and server (reachable over the tailnet only), **Claude Code**, **OpenCode**, **`tetherctl`**, and **`tether-agent`** from the latest core release, paired and starting at logon (Windows) or as a systemd user service (Linux). The Tether MCP is registered in OpenCode with the device's own token; the agent registers it with Claude Code itself.

| OS | Script | Notes |
|---|---|---|
| Windows | `deploy/windows/bootstrap-device.ps1` | Asks for admin once itself, for Tailscale, OpenSSH and the tailnet sign-in; the rest runs as you, so Claude Code, OpenCode and the agent land in your profile |
| Linux (x86_64) | `deploy/linux/bootstrap-device.sh` | One `sudo` prompt for the same parts; the Claude token also goes into `~/tether/tether.env`, so the agent's sessions are signed in |
| macOS | `deploy/linux/bootstrap-device.sh` | Claude Code and OpenCode only; Tailscale is installed by hand and there is no macOS agent build yet |

1. On a device that already has a hub token, run `tetherctl pair` (your own next device) or `tetherctl invite "<name>"` (someone else: their own user, with none of your devices or chats). Each prints the one-time code and the exact command for the new device. Also run `claude setup-token` there for a long-lived Claude token for your subscription.
2. On the new device, paste the printed command, approve the admin prompt once, and type the Claude token when asked (hidden input):
   - Windows: `irm <raw>/deploy/windows/bootstrap-device.ps1 -OutFile "$env:TEMP\tether-setup.ps1"; & "$env:TEMP\tether-setup.ps1" -Hub <hub> -Code <code>`
   - Linux: `curl -fsSL <raw>/deploy/linux/bootstrap-device.sh | bash -s -- --hub <hub> --code <code>`
3. An invite adds `-Name "Person"` (Windows) or `--name "Person"` (Linux): the hub takes an invite for a client only, so the script trades it for that person's own token first and then pairs the agent under their new user.

Useful switches: `--no-ssh` / `-NoSsh` (leave OpenSSH alone), `--no-opencode` / `-NoOpenCode`, `--tailscale-auth-key` / `-TailscaleAuthKey` (no browser login), `--ssh-authorized-key` / `-SshAuthorizedKey` (let another device in straight away), `--version` / `-Version` to pin a core release.

What the admin part does, and nothing more: installs Tailscale and runs `tailscale up`; installs the OpenSSH client and server, starts `sshd` at boot, makes PowerShell the shell a remote session gets, and opens port 22 **to the tailnet range only** (`100.64.0.0/10`), leaving the local network shut. Running a script again is safe: what is installed stays and a new code pairs the agent again.

Sign-in, and what it does and does not do:

- **Claude Code** reads the token from the user environment variable `CLAUDE_CODE_OAUTH_TOKEN`. Any process running as that Windows user can read it; revoke it from your Claude account if the device is lost. `-SkipClaudeLogin` leaves it to `claude /login` instead.
- **OpenCode** needs no sign-in for its free models. A paid provider is still `opencode auth login` on the device; provider keys are not copied between devices yet (#64).
- Nothing is written to the repo; the pairing code expires and the device gets its own hub token.

## 3. Security posture

Run your own fork of OpenCode against your own hub. Hub + per-device agents on **Tailscale**, nothing public. Keep secrets in the hub secret store and on the target device; never in model context, plugin source, MCP output, or committed files. Don't enable auto-approve; hub-level `trust-tailnet-logins` currently grants trusted logins the **owner's** identity (a follow-up would scope it down) — prefer per-device tokens for least privilege. Tool calls on a target device run as **that device's user**. See [security.md](../architecture/security.md).

## Status

Everything on this page ships in **core 1.0.0**: the MCP surface and capability guide, waits, `smoke`, the device registry, chats and delegation, budgets and routing, and the one-run device setup. `start_session` starts Claude Code only; an OpenCode worker is a job today ([#71](https://github.com/Mahaveer86619/tether/issues/71), [#79](https://github.com/Mahaveer86619/tether/issues/79) are 1.1). A trusted tailnet login still acts as the owner ([#82](https://github.com/Mahaveer86619/tether/issues/82)). No Flutter app.
