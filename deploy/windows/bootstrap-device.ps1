# Sets up a Windows device for Tether in one run: Tailscale, OpenSSH (client and server), Claude Code,
# OpenCode, tetherctl, and tether-agent paired to the hub and starting at logon.
#
# On the new device, in a normal PowerShell window. It asks for admin once, itself:
#   irm https://raw.githubusercontent.com/Mahaveer86619/tether/main/deploy/windows/bootstrap-device.ps1 -OutFile "$env:TEMP\tether-setup.ps1"
#   & "$env:TEMP\tether-setup.ps1" -Hub ws://<hub-tailnet-name>:7420/ws -Code ABCDE-FGHJK
#
# -Code is a pairing code from `tetherctl pair`: another device of yours, under the same user.
# For someone else, -Code is an invite from `tetherctl invite` and -Name is the name of the person joining.
# Running this again is safe: what is installed stays, and a new code pairs the agent again.
param(
    [string] $Hub = $env:TETHER_HUB,
    [string] $Code = $env:TETHER_CODE,
    [string] $Name = '',
    [string] $Node = $env:COMPUTERNAME.ToLower(),
    [string] $Version = '',
    [string] $TailscaleAuthKey = '',
    [string] $Fingerprint = '',
    [string] $SshAuthorizedKey = '',
    [switch] $NoSsh,
    [switch] $NoOpenCode,
    [switch] $SkipClaudeLogin,
    # Set by the script when it runs itself with admin rights; not for you.
    [string] $AdminStage = ''
)
$ErrorActionPreference = 'Stop'
$repo = 'Mahaveer86619/tether'
$work = Join-Path $env:TEMP 'tether-setup'
New-Item -ItemType Directory -Force $work | Out-Null
$tailscaleExe = Join-Path $env:ProgramFiles 'Tailscale\tailscale.exe'
$tetherDir = Join-Path $env:USERPROFILE '.tether'

function Step([string] $text) { Write-Host "`n== $text" -ForegroundColor Cyan }
function Note([string] $text) { Write-Host "   $text" -ForegroundColor DarkGray }
function Have([string] $cmd) { [bool](Get-Command $cmd -ErrorAction SilentlyContinue) }

function Test-Admin {
    $id = [Security.Principal.WindowsIdentity]::GetCurrent()
    (New-Object Security.Principal.WindowsPrincipal $id).IsInRole([Security.Principal.WindowsBuiltinRole]::Administrator)
}

function Get-TailscaleCli {
    if (Test-Path $tailscaleExe) { return $tailscaleExe }
    if (Have tailscale) { return 'tailscale' }
    return ''
}

function Get-TailscaleState {
    $cli = Get-TailscaleCli
    if (-not $cli) { return 'missing' }
    try { $status = & $cli status --json 2>$null | ConvertFrom-Json } catch { return 'unknown' }
    if (-not $status) { return 'unknown' }
    return $status.BackendState
}

function Add-UserPath([string] $dir) {
    $current = [Environment]::GetEnvironmentVariable('Path', 'User')
    if (($current -split ';') -notcontains $dir) {
        [Environment]::SetEnvironmentVariable('Path', ($current.TrimEnd(';') + ';' + $dir), 'User')
    }
    if (($env:Path -split ';') -notcontains $dir) { $env:Path += ';' + $dir }
}

function Get-HubBase([string] $wsURL) {
    ($wsURL -replace '^wss://', 'https://' -replace '^ws://', 'http://') -replace '/ws$', ''
}

# ---- the part that needs admin: Tailscale, OpenSSH, the tailnet login ----

function Install-Tailscale {
    if (Get-TailscaleCli) { Note 'already installed'; return }
    $arch = if ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') { 'arm64' } else { 'amd64' }
    $msi = Join-Path $work "tailscale-$arch.msi"
    Invoke-WebRequest "https://pkgs.tailscale.com/stable/tailscale-setup-latest-$arch.msi" -OutFile $msi -UseBasicParsing
    $p = Start-Process msiexec -Wait -PassThru -ArgumentList '/i', "`"$msi`"", '/qn', '/norestart'
    if ($p.ExitCode -ne 0 -and $p.ExitCode -ne 3010) { throw "the Tailscale installer exited $($p.ExitCode)" }
}

function Connect-Tailscale([string] $authKey) {
    $cli = Get-TailscaleCli
    if (-not $cli) { throw 'Tailscale is not installed' }
    if ((Get-TailscaleState) -eq 'Running') { Note 'already signed in'; return }
    if ($authKey) { & $cli up "--auth-key=$authKey" --accept-routes }
    else {
        Note 'a browser window opens for the Tailscale login; this waits until it is done'
        & $cli up --accept-routes
    }
    if ($LASTEXITCODE -ne 0) { throw 'tailscale up failed' }
}

function Add-AdminAuthorizedKey([string] $key) {
    $key = $key.Trim()
    $path = Join-Path $env:ProgramData 'ssh\administrators_authorized_keys'
    New-Item -ItemType Directory -Force (Split-Path $path) | Out-Null
    $have = if (Test-Path $path) { Get-Content $path } else { @() }
    if ($have -notcontains $key) { Add-Content -Path $path -Value $key -Encoding ascii }
    # sshd ignores this file unless only Administrators and SYSTEM can write it. SIDs, not names: the
    # groups are called something else on a non-English Windows.
    icacls $path /inheritance:r /grant '*S-1-5-32-544:F' /grant '*S-1-5-18:F' | Out-Null
}

function Enable-Ssh([string] $authorizedKey) {
    foreach ($cap in 'OpenSSH.Client', 'OpenSSH.Server') {
        $state = (Get-WindowsCapability -Online -Name "$cap~~~~0.0.1.0").State
        if ($state -ne 'Installed') { Add-WindowsCapability -Online -Name "$cap~~~~0.0.1.0" | Out-Null }
    }
    Set-Service sshd -StartupType Automatic
    Start-Service sshd
    Set-Service ssh-agent -StartupType Automatic -ErrorAction SilentlyContinue
    # A remote session gets PowerShell: cmd's one-line quoting surprises callers, as Tether's own jobs found.
    if (-not (Test-Path HKLM:\SOFTWARE\OpenSSH)) { New-Item -Path HKLM:\SOFTWARE\OpenSSH | Out-Null }
    New-ItemProperty -Path HKLM:\SOFTWARE\OpenSSH -Name DefaultShell -PropertyType String -Force `
        -Value (Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe') | Out-Null
    # Reachable over the tailnet only; port 22 stays shut to the local network.
    Get-NetFirewallRule -Name 'OpenSSH-Server-In-TCP' -ErrorAction SilentlyContinue | Disable-NetFirewallRule
    Remove-NetFirewallRule -Name 'Tether-SSH-Tailnet' -ErrorAction SilentlyContinue
    New-NetFirewallRule -Name 'Tether-SSH-Tailnet' -DisplayName 'SSH over Tailscale (Tether)' -Enabled True `
        -Direction Inbound -Protocol TCP -LocalPort 22 -Action Allow -RemoteAddress '100.64.0.0/10' | Out-Null
    if ($authorizedKey) { Add-AdminAuthorizedKey $authorizedKey }
}

if ($AdminStage) {
    $opts = Get-Content $AdminStage -Raw | ConvertFrom-Json
    Remove-Item $AdminStage -Force
    $log = Join-Path $opts.Work 'admin.log'
    Start-Transcript -Path $log -Force | Out-Null
    try {
        Step 'Tailscale'
        Install-Tailscale
        if ($opts.Ssh) { Step 'OpenSSH client and server'; Enable-Ssh $opts.SshKey }
        Step 'Tailscale sign-in'
        Connect-Tailscale $opts.AuthKey
        Write-Host "`nThe admin part is done; this window closes." -ForegroundColor Green
        Start-Sleep 2
    }
    finally { Stop-Transcript | Out-Null }
    exit 0
}

# ---- everything below runs as you, so Claude, OpenCode and the agent land in your profile ----

if (-not $Hub -or -not $Code) {
    throw "usage: .\bootstrap-device.ps1 -Hub ws://<hub>:7420/ws -Code <code from tetherctl pair> [-Name 'Person' for an invite]"
}
if (-not $PSCommandPath) {
    throw 'run this from a file so it can ask for admin: irm <url> -OutFile "$env:TEMP\tether-setup.ps1"; & "$env:TEMP\tether-setup.ps1" ...'
}
if (Test-Admin) {
    Write-Warning 'This window is already elevated. Claude Code, OpenCode and the agent will be set up for this account.'
}

Write-Host "Setting up '$Node' for the hub at $Hub." -ForegroundColor Green

Step 'Admin part: Tailscale, OpenSSH, tailnet sign-in'
$sshd = Get-Service sshd -ErrorAction SilentlyContinue
$wantSsh = (-not $NoSsh) -and (($sshd.Status -ne 'Running') -or $SshAuthorizedKey)
$wantTailscale = (-not (Get-TailscaleCli)) -or ((Get-TailscaleState) -ne 'Running')
if (-not ($wantSsh -or $wantTailscale)) { Note 'nothing to do' }
else {
    $optsFile = Join-Path $work 'admin.json'
    @{ Work = $work; Ssh = $wantSsh; SshKey = $SshAuthorizedKey; AuthKey = $TailscaleAuthKey } |
        ConvertTo-Json | Set-Content $optsFile -Encoding utf8
    $psArgs = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', "`"$PSCommandPath`"", '-AdminStage', "`"$optsFile`"")
    if (Test-Admin) { $p = Start-Process powershell -Wait -PassThru -ArgumentList $psArgs }
    else { $p = Start-Process powershell -Verb RunAs -Wait -PassThru -ArgumentList $psArgs }
    $log = Join-Path $work 'admin.log'
    if ($p.ExitCode -ne 0) {
        if (Test-Path $log) { Get-Content $log -Tail 30 }
        throw "the admin part failed (exit $($p.ExitCode)); its log is $log"
    }
    Note "admin log: $log"
}

Step 'Tailnet'
$state = Get-TailscaleState
if ($state -ne 'Running') { throw "Tailscale is $state; sign in to Tailscale and run this again" }
& (Get-TailscaleCli) status | Select-Object -First 5

Step 'The hub'
$base = Get-HubBase $Hub
if ($Fingerprint) { Note "$base (certificate pinned; not checked from here)" }
else {
    try {
        Invoke-WebRequest "$base/healthz" -UseBasicParsing -TimeoutSec 15 | Out-Null
        Note "$base answers"
    }
    catch { throw "cannot reach the hub at $base : $($_.Exception.Message)" }
}

Step 'Claude Code'
if (-not (Have claude)) {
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

if (-not $NoOpenCode) {
    Step 'OpenCode'
    $ocDir = Join-Path $env:USERPROFILE '.opencode\bin'
    if (-not (Have opencode)) {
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
}

Step 'Tether binaries'
$tag = if ($Version) { "core-v$Version" } else { (Invoke-RestMethod "https://api.github.com/repos/$repo/releases/latest").tag_name }
$release = "https://github.com/$repo/releases/download/$tag"
$agentExe = Join-Path $work 'tether-agent-windows-amd64.exe'
$installer = Join-Path $work 'install-agent.ps1'
Invoke-WebRequest "$release/tether-agent-windows-amd64.exe" -OutFile $agentExe -UseBasicParsing
Invoke-WebRequest "https://raw.githubusercontent.com/$repo/$tag/deploy/windows/install-agent.ps1" -OutFile $installer -UseBasicParsing
New-Item -ItemType Directory -Force (Join-Path $tetherDir 'bin') | Out-Null
Invoke-WebRequest "$release/tetherctl-windows-amd64.exe" -OutFile (Join-Path $tetherDir 'bin\tetherctl.exe') -UseBasicParsing
Add-UserPath (Join-Path $tetherDir 'bin')
Note "$tag"

# A pairing code pairs this device under the user who made it. An invite makes a new user: the hub
# takes an invite for a client only, so this trades it for the person's own token first, then asks
# that user for a pairing code for the agent.
$userToken = ''
$nodeCode = $Code
if ($Name) {
    Step "Joining the hub as $Name"
    $body = @{ code = $Code; kind = 'client'; name = $Node; platform = 'windows'; userName = $Name } | ConvertTo-Json
    $paired = Invoke-RestMethod -Method Post -Uri "$base/api/v1/pair" -ContentType 'application/json' -Body $body
    $userToken = $paired.token
    Set-Content -Path (Join-Path $tetherDir 'user-token') -Value $userToken -NoNewline -Encoding ascii
    Note "user $($paired.user.name) ($($paired.user.id.Substring(0,8))); token in $tetherDir\user-token"
    $made = Invoke-RestMethod -Method Post -Uri "$base/api/v1/pairing-codes" -Headers @{ Authorization = "Bearer $userToken" }
    $nodeCode = $made.code
}

Step 'tether-agent'
# Claude must be on PATH here: the agent registers the hub's MCP with it on start.
if ($Fingerprint) { & $installer -Binary $agentExe -Hub $Hub -Node $Node -PairCode $nodeCode -Fingerprint $Fingerprint }
else { & $installer -Binary $agentExe -Hub $Hub -Node $Node -PairCode $nodeCode }

$nodeToken = (Get-Content (Join-Path $tetherDir 'token') -Raw).Trim()
$cliToken = if ($userToken) { $userToken } else { $nodeToken }
[Environment]::SetEnvironmentVariable('TETHER_HUB', $Hub, 'User')
[Environment]::SetEnvironmentVariable('TETHER_TOKEN', $cliToken, 'User')

if (-not $NoOpenCode) {
    Step 'Tether MCP in OpenCode'
    opencode mcp add tether --global --url "$base/mcp" --header "Authorization=Bearer $nodeToken"
    opencode mcp list
}
Remove-Variable nodeToken, userToken, cliToken -ErrorAction SilentlyContinue

Step 'Done'
$task = Get-ScheduledTask -TaskName 'Tether Agent' -ErrorAction SilentlyContinue
$taskState = if ($task) { $task.State } else { 'not registered' }
$sshState = if ($NoSsh) { 'skipped' } else { (Get-Service sshd -ErrorAction SilentlyContinue).Status }
Write-Host ("{0,-16} {1}" -f 'tailnet:', (Get-TailscaleState))
Write-Host ("{0,-16} {1}" -f 'agent task:', $taskState)
Write-Host ("{0,-16} {1}" -f 'ssh server:', $sshState)
Write-Host "`n'$Node' is on the hub. Open a new terminal so PATH, TETHER_HUB and the Claude token apply." -ForegroundColor Green
Write-Host "From another device: tetherctl smoke $Node"
