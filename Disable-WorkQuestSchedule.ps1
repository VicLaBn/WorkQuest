$ErrorActionPreference = 'Stop'
$taskName = 'WorkQuest - Regular Campaign'
if (Get-ScheduledTask -TaskName $taskName -ErrorAction SilentlyContinue) {
    Unregister-ScheduledTask -TaskName $taskName -Confirm:$false
    Write-Host 'WorkQuest schedule removed.'
} else { Write-Host 'No WorkQuest schedule found.' }
