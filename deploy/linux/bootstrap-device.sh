#!/usr/bin/env bash
# Sets up a new Linux device of yours: Claude Code, OpenCode and tether-agent, signed in and connected to the hub.
# Usage: bootstrap-device.sh --hub ws://<hub-tailnet-name>:7420/ws --code ABCDE-FGHJK [--node NAME] [--version 0.21.1] [--skip-claude-login]
# --code comes from `tetherctl pair`; the Claude token from `claude setup-token` on a device where you are logged in.
# On macOS it installs Claude Code and OpenCode only: core releases have no macOS agent yet.
set -euo pipefail

hub= code= node=$(hostname -s | tr '[:upper:]' '[:lower:]') version= skip_login=
while [ $# -gt 0 ]; do
  case $1 in
    --hub) hub=$2; shift 2 ;;
    --code) code=$2; shift 2 ;;
    --node) node=$2; shift 2 ;;
    --version) version=$2; shift 2 ;;
    --skip-claude-login) skip_login=1; shift ;;
    *) echo "unknown option $1" >&2; exit 2 ;;
  esac
done
[ -n "$hub" ] && [ -n "$code" ] || { sed -n '3,4p' "$0" >&2; exit 2; }

repo=Mahaveer86619/tether
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export PATH="$HOME/.local/bin:$HOME/.opencode/bin:$PATH"

if command -v tailscale >/dev/null && ! tailscale status >/dev/null 2>&1; then
  echo "Tailscale is installed but not connected; run 'tailscale up' first." >&2
  exit 1
fi

echo "== Claude Code"
command -v claude >/dev/null || curl -fsSL https://claude.ai/install.sh | bash
claude --version
claude_token=
if [ -z "$skip_login" ] && [ ! -f ~/.claude-token ]; then
  # Read from the terminal: under `curl | bash` stdin is the script itself.
  read -rsp 'Claude token from `claude setup-token` (hidden; empty to skip): ' claude_token </dev/tty; echo
  if [ -n "$claude_token" ]; then
    (umask 077; printf '%s' "$claude_token" > ~/.claude-token)
    line='[ -f ~/.claude-token ] && export CLAUDE_CODE_OAUTH_TOKEN="$(cat ~/.claude-token)"'
    for rc in ~/.bashrc ~/.zshrc; do
      if [ -f "$rc" ] && ! grep -qF "$line" "$rc"; then echo "$line" >> "$rc"; fi
    done
  fi
fi
if [ -f ~/.claude-token ]; then claude_token=$(cat ~/.claude-token); fi

echo "== OpenCode"
command -v opencode >/dev/null || curl -fsSL https://opencode.ai/v2/install | bash
opencode --version

if [ "$(uname -s)" != Linux ] || [ "$(uname -m)" != x86_64 ]; then
  echo "No tether-agent build for $(uname -s)/$(uname -m) yet; stopping after Claude Code and OpenCode." >&2
  exit 0
fi

echo "== tether-agent"
if [ -n "$version" ]; then tag=core-v$version; else
  tag=$(curl -fsSL "https://api.github.com/repos/$repo/releases/latest" | sed -n 's/.*"tag_name": *"\([^"]*\)".*/\1/p')
fi
mkdir -p "$work/bin" "$work/deploy"
curl -fsSL -o "$work/bin/tether-agent" "https://github.com/$repo/releases/download/$tag/tether-agent-linux-amd64"
curl -fsSL -o "$work/bin/tetherctl" "https://github.com/$repo/releases/download/$tag/tetherctl-linux-amd64"
chmod +x "$work/bin/"*
for f in install.sh tether-agent.service tether.env.example; do
  curl -fsSL -o "$work/deploy/$f" "https://raw.githubusercontent.com/$repo/$tag/deploy/linux/$f"
done
mkdir -p ~/tether
"$work/bin/tether-agent" pair -hub "$hub" -node "$node" -token-file ~/tether/token "$code"
(umask 077; {
  echo "TETHER_HUB=$hub"
  echo "TETHER_NODE=$node"
  echo "TETHER_AGENT_FLAGS=-token-file $HOME/tether/token"
  if [ -n "$claude_token" ]; then echo "CLAUDE_CODE_OAUTH_TOKEN=$claude_token"; fi
} > ~/tether/tether.env)
bash "$work/deploy/install.sh" "$work/bin" agent
sudo -n loginctl enable-linger "$USER" 2>/dev/null || true

echo "== Tether MCP in OpenCode"
mcp_url=$(printf '%s' "$hub" | sed -e 's#^wss://#https://#' -e 's#^ws://#http://#' -e 's#/ws$##')/mcp
opencode mcp add tether --global --url "$mcp_url" --header "Authorization=Bearer $(cat ~/tether/token)" || echo "tether MCP was already registered; see the list below"
opencode mcp list

echo "Done. '$node' runs tether-agent as a systemd user service; open a new shell for PATH and the Claude token."
