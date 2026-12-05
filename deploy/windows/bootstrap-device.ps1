# Sets up a new Windows device of yours: Claude Code, OpenCode and tether-agent, signed in and connected to the hub.
# Usage, on the new device in a normal (not admin) PowerShell:
#   .\bootstrap-device.ps1 -Hub ws://<hub-tailnet-name>:7420/ws -PairCode ABCDE-FGHJK [-Node my-laptop] [-Version 0.21.1]
# -PairCode comes from `tetherctl pair` on any device that already has a hub token.
# The Claude token comes from `claude setup-token` on a device where you are already logged in; it is asked for
# here (hidden input) unless CLAUDE_CODE_OAUTH_TOKEN is already set. -SkipClaudeLogin leaves login to `claude /login`.
# -EnableSsh turns on the OpenSSH server (one UAC prompt) so your other devices can manage this one over the tailnet.
param(
    [Parameter(Mandatory)] [string] $Hub,
    [Parameter(Mandatory)] [string] $PairCode,
    [string] $Node = $env:COMPUTERNAME.ToLower(),
    [string] $Version = '',
    [switch] $SkipClaudeLogin,
    [switch] $EnableSsh
)
$ErrorActionPreference = 'Stop'
$work = Join-Path $env:TEMP 'tether-bootstrap'
New-Item -ItemType Directory -Force $work | Out-Null

$tailscale = 'C:\Program Files\Tailscale\tailscale.exe'
if (Test-Path $tailscale) {
    & $tailscale status *> $null
    if ($LASTEXITCODE -ne 0) { throw 'Tailscale is installed but not connected; sign in to Tailscale first.' }
}

if ($EnableSsh) {
    Write-Host '== OpenSSH server'
    $ssh = 'Add-WindowsCapability -Online -Name OpenSSH.Server~~~~0.0.1.0 | Out-Null; Set-Service sshd -StartupType Automatic; Start-Service sshd'
    Start-Process powershell -Verb RunAs -Wait -ArgumentList '-NoProfile', '-Command', $ssh
}

function Add-UserPath([string] $dir) {
    $current = [Environment]::GetEnvironmentVariable('Path', 'User')
    if (($current -split ';') -notcontains $dir) {
        [Environment]::SetEnvironmentVariable('Path', ($current.TrimEnd(';') + ';' + $dir), 'User')
    }
    if (($env:Path -split ';') -notcontains $dir) { $env:Path += ';' + $dir }
}

Write-Host '== Claude Code'
if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
    Invoke-RestMethod https://claude.ai/install.ps1 | Invoke-Expression
    Add-UserPath (Join-Path $env:USERPROFILE '.local\bin')
}
claude --version
if (-not $SkipClaudeLogin -and -not [Environment]::GetEnvironmentVariable('CLAUDE_CODE_OAUTH_TOKEN', 'User')) {
    $secure = Read-Host 'Claude token from `claude setup-token` (hidden; empty to skip)' -AsSecureString
    $token = [Runtime.InteropServices.Marshal]::PtrToStringUni([Runtime.InteropServices.Marshal]::SecureStringToGlobalAllocUnicode($secure))
    if ($token) {
        [Environment]::SetEnvironmentVariable('CLAUDE_CODE_OAUTH_TOKEN', $token, 'User')
        $env:CLAUDE_CODE_OAUTH_TOKEN = $token
    }
    Remove-Variable token
}

Write-Host '== OpenCode'
$ocDir = Join-Path $env:USERPROFILE '.opencode\bin'
if (-not (Get-Command opencode -ErrorAction SilentlyContinue)) {
    # Windows package managers are not supported upstream; the release zip is.
    $rel = Invoke-RestMethod 'https://api.github.com/repos/anomalyco/opencode/releases/latest'
    $asset = $rel.assets | Where-Object { $_.name -eq 'opencode-windows-x64.zip' }
    $zip = Join-Path $work 'opencode.zip'
    Invoke-WebRequest $asset.browser_download_url -OutFile $zip -UseBasicParsing
    New-Item -ItemType Directory -Force $ocDir | Out-Null
    Expand-Archive -Path $zip -DestinationPath $ocDir -Force
    Add-UserPath $ocDir
}
opencode --version

Write-Host '== tether-agent'
$tag = if ($Version) { "core-v$Version" } else { (Invoke-RestMethod 'https://api.github.com/repos/Mahaveer86619/tether/releases/latest').tag_name }
$base = "https://github.com/Mahaveer86619/tether/releases/download/$tag"
$agentExe = Join-Path $work 'tether-agent-windows-amd64.exe'
$installer = Join-Path $work 'install-agent.ps1'
Invoke-WebRequest "$base/tether-agent-windows-amd64.exe" -OutFile $agentExe -UseBasicParsing
Invoke-WebRequest "https://raw.githubusercontent.com/Mahaveer86619/tether/$tag/deploy/windows/install-agent.ps1" -OutFile $installer -UseBasicParsing
# Claude must already be on PATH here: the agent registers the hub's MCP with it on start.
& $installer -Binary $agentExe -Hub $Hub -Node $Node -PairCode $PairCode

Write-Host '== Tether MCP in OpenCode'
$deviceToken = (Get-Content (Join-Path $env:USERPROFILE '.tether\token') -Raw).Trim()
$mcpUrl = ($Hub -replace '^wss://', 'https://' -replace '^ws://', 'http://' -replace '/ws$', '') + '/mcp'
opencode mcp add tether --global --url $mcpUrl --header "Authorization=Bearer $deviceToken"
Remove-Variable deviceToken
opencode mcp list

Write-Host "Done. '$Node' runs tether-agent at logon; open a new terminal for PATH and the Claude token to apply."
