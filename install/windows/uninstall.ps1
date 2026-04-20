$ErrorActionPreference = "Stop"
$TaskName = "__PROJECT__"

$task = Get-ScheduledTask -TaskName $TaskName -ErrorAction SilentlyContinue
if ($null -eq $task) {
  Write-Host "Not installed: $TaskName"
  exit 0
}

Stop-ScheduledTask       -TaskName $TaskName -ErrorAction SilentlyContinue
Unregister-ScheduledTask -TaskName $TaskName -Confirm:$false
Write-Host "Uninstalled task: $TaskName"
Write-Host "(Log folder in $env:LOCALAPPDATA\__PROJECT__\ preserved.)"
