# Installs tether-agent for the current Windows user as a task that starts at logon.
# Usage: .\install-agent.ps1 -Binary .\tether-agent.exe -Hub ws://<hub-tailnet-name>:7420/ws [-Node laptop] [-PairCode ABCDE-FGHJK] [-Fingerprint <sha256>]
# -PairCode (from `tetherctl pair`) gives the node its own token;
# without it the hub's admin token is asked for once. -Fingerprint pins a self-signed hub certificate.
param(
    [Parameter(Mandatory)] [string] $Binary,
    [Parameter(Mandatory)] [string] $Hub,
    [string] $Node = $env:COMPUTERNAME.ToLower(),
    [string] $PairCode = '',
    [string] $Fingerprint = ''
)
$ErrorActionPreference = 'Stop'

$dir = Join-Path $env:USERPROFILE '.tether'
$exe = Join-Path $dir 'bin\tether-agent.exe'
New-Item -ItemType Directory -Force (Join-Path $dir 'bin') | Out-Null
Stop-ScheduledTask -TaskName 'Tether Agent' -ErrorAction SilentlyContinue
Get-Process tether-agent -ErrorAction SilentlyContinue | Stop-Process -Force -PassThru | Wait-Process -Timeout 10 -ErrorAction SilentlyContinue
# Windows can hold the old binary open for a moment after the process exits.
foreach ($try in 1..10) {
    try { Copy-Item $Binary $exe -Force; break }
    catch { if ($try -eq 10) { throw }; Start-Sleep -Milliseconds 500 }
}
Remove-Item (Join-Path $dir 'run-agent.ps1') -ErrorAction SilentlyContinue

$tokenFile = Join-Path $dir 'token'
if ($PairCode) {
    # Built as a list: PowerShell drops an empty string argument, and the code would land in -fingerprint.
    $pairArgs = @('pair', '-hub', $Hub, '-node', $Node, '-token-file', $tokenFile)
    if ($Fingerprint) { $pairArgs += @('-fingerprint', $Fingerprint) }
    $pairArgs += $PairCode
    & $exe @pairArgs
    if ($LASTEXITCODE -ne 0) { throw 'Pairing failed' }
    if (-not (Test-Path $tokenFile)) { throw "pairing wrote no token to $tokenFile" }
}
elseif (-not (Test-Path $tokenFile)) {
    $token = Read-Host 'Hub token (TETHER_TOKEN from the hub machine)'
    Set-Content -Path $tokenFile -Value $token -NoNewline -Encoding ascii
}

# Run the agent directly, not through a PowerShell wrapper: a wrapper's
# console can close and take the agent down with Ctrl+C (0xC000013A).
# The task runs as the logged-in user so the agent sees your Claude Code
# login and PATH.
$log = Join-Path $dir 'agent.log'
$agentArgs = "-hub `"$Hub`" -node `"$Node`" -token-file `"$tokenFile`" -log `"$log`""
if ($Fingerprint) { $agentArgs += " -fingerprint $Fingerprint" }
$action = New-ScheduledTaskAction -Execute $exe -Argument $agentArgs -WorkingDirectory $dir
$settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -StartWhenAvailable `
    -RestartCount 999 -RestartInterval (New-TimeSpan -Minutes 1) -ExecutionTimeLimit ([TimeSpan]::Zero) -MultipleInstances IgnoreNew
# Not $env:USERDOMAIN: over ssh it reads WORKGROUP, which doesn't resolve to the account.
$user = [Security.Principal.WindowsIdentity]::GetCurrent().Name
$trigger = New-ScheduledTaskTrigger -AtLogOn -User $user
$principal = New-ScheduledTaskPrincipal -UserId $user -LogonType Interactive -RunLevel Limited
Register-ScheduledTask -TaskName 'Tether Agent' -Action $action -Trigger $trigger -Principal $principal -Settings $settings -Force -ErrorAction Stop | Out-Null
Start-ScheduledTask -TaskName 'Tether Agent'
Write-Host "Tether agent installed as '$Node'. Logs: $log"
