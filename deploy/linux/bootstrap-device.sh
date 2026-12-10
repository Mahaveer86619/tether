#!/usr/bin/env bash
# Sets up a Linux device for Tether in one run: Tailscale, OpenSSH (client and server), Claude Code,
# OpenCode, tetherctl, and tether-agent paired to the hub and running as a systemd user service.
#
# On the new device, as yourself (it asks for your sudo password once):
#   curl -fsSL https://raw.githubusercontent.com/Mahaveer86619/tether/main/deploy/linux/bootstrap-device.sh \
#     | bash -s -- --hub ws://<hub-tailnet-name>:7420/ws --code ABCDE-FGHJK
#
# --code is a pairing code from `tetherctl pair`: another device of yours, under the same user.
# For someone else, --code is an invite from `tetherctl invite` and --name is the person joining.
# On macOS it sets up Claude Code and OpenCode only: core releases have no macOS agent yet.
# Running this again is safe: what is installed stays, and a new code pairs the agent again.
set -euo pipefail

hub=${TETHER_HUB:-} code=${TETHER_CODE:-} person= version= fingerprint= authkey= sshkey=
node=$(hostname -s | tr '[:upper:]' '[:lower:]')
no_ssh= no_opencode= skip_login=
while [ $# -gt 0 ]; do
  case $1 in
    --hub) hub=$2; shift 2 ;;
    --code) code=$2; shift 2 ;;
    --name) person=$2; shift 2 ;;
    --node) node=$2; shift 2 ;;
    --version) version=$2; shift 2 ;;
    --fingerprint) fingerprint=$2; shift 2 ;;
    --tailscale-auth-key) authkey=$2; shift 2 ;;
    --ssh-authorized-key) sshkey=$2; shift 2 ;;
    --no-ssh) no_ssh=1; shift ;;
    --no-opencode) no_opencode=1; shift ;;
    --skip-claude-login) skip_login=1; shift ;;
    *) echo "unknown option $1" >&2; exit 2 ;;
  esac
done
if [ -z "$hub" ] || [ -z "$code" ]; then
  echo "usage: bootstrap-device.sh --hub ws://<hub>:7420/ws --code <code from tetherctl pair> [--name 'Person' for an invite]" >&2
  exit 2
fi

repo=Mahaveer86619/tether
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export PATH="$HOME/.local/bin:$HOME/.opencode/bin:$HOME/.tether/bin:$PATH"
os=$(uname -s)
step() { printf '\n== %s\n' "$1"; }
note() { printf '   %s\n' "$1"; }
have() { command -v "$1" >/dev/null 2>&1; }
hub_base=$(printf '%s' "$hub" | sed -e 's#^wss://#https://#' -e 's#^ws://#http://#' -e 's#/ws$##')

# A plain `sudo` with no terminal cannot ask for a password; under `curl | bash` stdin is the script.
sudo_run() { sudo -p 'sudo password for %u: ' "$@" </dev/tty; }

step "Tailscale"
if have tailscale; then
  note "already installed"
elif [ "$os" = Darwin ]; then
  echo "Install Tailscale for macOS from the App Store or tailscale.com/download, then run this again." >&2
  exit 1
else
  # Not piped into sudo: sudo reads its password from the terminal, which would eat the script.
  curl -fsSL -o "$work/tailscale-install.sh" https://tailscale.com/install.sh
  sudo_run sh "$work/tailscale-install.sh"
fi
if ! tailscale status >/dev/null 2>&1; then
  if [ -n "$authkey" ]; then
    sudo_run tailscale up --auth-key="$authkey" --operator="$USER"
  else
    note "open the login link it prints; this waits until the device is signed in"
    sudo_run tailscale up --operator="$USER"
  fi
fi
tailscale status | head -3

if [ -z "$no_ssh" ] && [ "$os" = Linux ]; then
  step "OpenSSH client and server"
  if ! have sshd && ! [ -x /usr/sbin/sshd ]; then
    if have apt-get; then sudo_run apt-get update -qq && sudo_run apt-get install -y openssh-server openssh-client
    elif have dnf; then sudo_run dnf install -y openssh-server openssh-clients
    elif have pacman; then sudo_run pacman -Sy --noconfirm openssh
    elif have zypper; then sudo_run zypper -n install openssh
    else echo "install openssh-server with your package manager, then run this again" >&2; exit 1
    fi
  fi
  sudo_run systemctl enable --now ssh 2>/dev/null || sudo_run systemctl enable --now sshd
  # Reachable over the tailnet only, where a firewall is in the way.
  if have ufw && sudo_run ufw status | grep -q '^Status: active'; then
    sudo_run ufw allow from 100.64.0.0/10 to any port 22 proto tcp
  fi
  if [ -n "$sshkey" ]; then
    mkdir -p ~/.ssh && chmod 700 ~/.ssh
    touch ~/.ssh/authorized_keys && chmod 600 ~/.ssh/authorized_keys
    grep -qxF "$sshkey" ~/.ssh/authorized_keys || printf '%s\n' "$sshkey" >> ~/.ssh/authorized_keys
  fi
fi

step "The hub"
if [ -n "$fingerprint" ]; then
  note "$hub_base (certificate pinned; not checked from here)"
elif curl -fsS --max-time 15 "$hub_base/healthz" >/dev/null; then
  note "$hub_base answers"
else
  echo "cannot reach the hub at $hub_base from this device" >&2
  exit 1
fi

step "Claude Code"
have claude || curl -fsSL https://claude.ai/install.sh | bash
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

if [ -z "$no_opencode" ]; then
  step "OpenCode"
  have opencode || curl -fsSL https://opencode.ai/v2/install | bash
  opencode --version
fi

if [ "$os" != Linux ] || [ "$(uname -m)" != x86_64 ]; then
  echo
  echo "No tether-agent build for $os/$(uname -m) yet; stopping after Claude Code and OpenCode." >&2
  exit 0
fi

step "Tether binaries"
if [ -n "$version" ]; then tag=core-v$version; else
  tag=$(curl -fsSL "https://api.github.com/repos/$repo/releases/latest" | sed -n 's/.*"tag_name": *"\([^"]*\)".*/\1/p')
fi
release="https://github.com/$repo/releases/download/$tag"
mkdir -p "$work/bin" "$work/deploy" ~/.tether/bin ~/tether
curl -fsSL -o "$work/bin/tether-agent" "$release/tether-agent-linux-amd64"
curl -fsSL -o "$work/bin/tetherctl" "$release/tetherctl-linux-amd64"
chmod +x "$work/bin/"*
cp "$work/bin/tetherctl" ~/.tether/bin/tetherctl
for f in install.sh tether-agent.service tether.env.example; do
  curl -fsSL -o "$work/deploy/$f" "https://raw.githubusercontent.com/$repo/$tag/deploy/linux/$f"
done
note "$tag"

# A pairing code pairs this device under the user who made it. An invite makes a new user: the hub
# takes an invite for a client only, so this trades it for the person's own token first, then asks
# that user for a pairing code for the agent.
user_token= node_code=$code
if [ -n "$person" ]; then
  step "Joining the hub as $person"
  paired=$(curl -fsS -X POST "$hub_base/api/v1/pair" -H 'Content-Type: application/json' \
    -d "{\"code\":\"$code\",\"kind\":\"client\",\"name\":\"$node\",\"platform\":\"linux\",\"userName\":\"$person\"}")
  user_token=$(printf '%s' "$paired" | sed -n 's/.*"token":"\([^"]*\)".*/\1/p')
  [ -n "$user_token" ] || { echo "the hub did not accept the invite: $paired" >&2; exit 1; }
  (umask 077; printf '%s' "$user_token" > ~/.tether/user-token)
  note "token in ~/.tether/user-token"
  made=$(curl -fsS -X POST "$hub_base/api/v1/pairing-codes" -H "Authorization: Bearer $user_token")
  node_code=$(printf '%s' "$made" | sed -n 's/.*"code":"\([^"]*\)".*/\1/p')
  [ -n "$node_code" ] || { echo "the hub gave no pairing code: $made" >&2; exit 1; }
fi

step "tether-agent"
"$work/bin/tether-agent" pair -hub "$hub" -node "$node" -token-file ~/tether/token -fingerprint "$fingerprint" "$node_code"
(umask 077; {
  echo "TETHER_HUB=$hub"
  echo "TETHER_NODE=$node"
  echo "TETHER_AGENT_FLAGS=-token-file $HOME/tether/token"
  if [ -n "$fingerprint" ]; then echo "TETHER_HUB_FINGERPRINT=$fingerprint"; fi
  if [ -n "$claude_token" ]; then echo "CLAUDE_CODE_OAUTH_TOKEN=$claude_token"; fi
} > ~/tether/tether.env)
bash "$work/deploy/install.sh" "$work/bin" agent
# Without linger the agent stops when you log out, so the device drops off the hub.
sudo_run loginctl enable-linger "$USER" || true

node_token=$(cat ~/tether/token)
if [ -n "$user_token" ]; then token_file=$HOME/.tether/user-token; else token_file=$HOME/tether/token; fi
rc_line="export TETHER_HUB=\"$hub\"; export TETHER_TOKEN=\"\$(cat $token_file)\"; export PATH=\"\$HOME/.tether/bin:\$PATH\""
for rc in ~/.bashrc ~/.zshrc; do
  if [ -f "$rc" ] && ! grep -qF 'TETHER_TOKEN' "$rc"; then echo "$rc_line" >> "$rc"; fi
done

if [ -z "$no_opencode" ]; then
  step "Tether MCP in OpenCode"
  opencode mcp add tether --global --url "$hub_base/mcp" --header "Authorization=Bearer $node_token" \
    || note "already registered"
  opencode mcp list
fi
unset node_token user_token claude_token

step "Done"
printf '%-16s %s\n' 'tailnet:' "$(tailscale status --json 2>/dev/null | sed -n 's/.*"BackendState": *"\([^"]*\)".*/\1/p' | head -1)"
printf '%-16s %s\n' 'agent:' "$(systemctl --user is-active tether-agent 2>/dev/null || echo unknown)"
if [ -z "$no_ssh" ]; then
  printf '%-16s %s\n' 'ssh server:' "$(systemctl is-active ssh 2>/dev/null || systemctl is-active sshd 2>/dev/null || echo unknown)"
fi
printf "\n'%s' is on the hub. Open a new shell so PATH, TETHER_HUB and the Claude token apply.\n" "$node"
printf 'From another device: tetherctl smoke %s\n' "$node"
