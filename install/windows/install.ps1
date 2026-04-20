# Install __PROJECT__ as a Scheduled Task that runs at user logon.
# Usage:  .\install.ps1 [-BinaryPath <path>] [-DataDir <path>]

param(
  [string]$BinaryPath = (Join-Path (Get-Location) "__PROJECT__-windows.exe"),
  [string]$DataDir = ""
)
$ErrorActionPreference = "Stop"

if (-not (Test-Path $BinaryPath)) {
  Write-Error "Binary not found: $BinaryPath"
}
$BinaryPath = (Resolve-Path $BinaryPath).Path

# Comment out the DataDir block if your project doesn't write data files.
$DefaultDataDir = Join-Path $env:LOCALAPPDATA "__PROJECT__"
if (-not $DataDir) {
  $entered = Read-Host "Data directory [$DefaultDataDir]"
  if ($entered) { $DataDir = $entered } else { $DataDir = $DefaultDataDir }
}
New-Item -ItemType Directory -Force -Path $DataDir | Out-Null

$TaskName = "__PROJECT__"
$LogDir   = Join-Path $env:LOCALAPPDATA "__PROJECT__"
$LogFile  = Join-Path $LogDir "__PROJECT__-run.log"
New-Item -ItemType Directory -Force -Path $LogDir | Out-Null

$Cmd = "/c `"`"$BinaryPath`" --data-dir `"$DataDir`" >> `"$LogFile`" 2>&1`""

$Action    = New-ScheduledTaskAction    -Execute "cmd.exe" -Argument $Cmd
$Trigger   = New-ScheduledTaskTrigger   -AtLogon -User $env:USERNAME
$Settings  = New-ScheduledTaskSettingsSet -StartWhenAvailable `
                -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries `
                -ExecutionTimeLimit ([TimeSpan]::Zero)
$Principal = New-ScheduledTaskPrincipal -UserId $env:USERNAME -LogonType Interactive

Register-ScheduledTask -TaskName $TaskName -Action $Action -Trigger $Trigger `
  -Settings $Settings -Principal $Principal -Force | Out-Null

Start-ScheduledTask -TaskName $TaskName

Write-Host "Installed."
Write-Host "  task:    $TaskName"
Write-Host "  data:    $DataDir"
Write-Host "  run log: $LogFile"
