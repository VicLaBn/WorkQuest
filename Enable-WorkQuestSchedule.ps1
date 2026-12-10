# Optional, explicitly run by the user. No elevation requested.
$ErrorActionPreference = 'Stop'
$taskName = 'WorkQuest - Regular Campaign'
$root = $PSScriptRoot
$python = Join-Path $root '.venv\Scripts\pythonw.exe'
$main = Join-Path $root 'src\startup.py'
if (!(Test-Path -LiteralPath $python) -or !(Test-Path -LiteralPath $main)) { throw 'WorkQuest files or virtual environment not found.' }
if (Get-ScheduledTask -TaskName $taskName -ErrorAction SilentlyContinue) { throw 'Task already exists. Remove it before recreating it.' }
$account = [System.Security.Principal.WindowsIdentity]::GetCurrent().Name
$action = New-ScheduledTaskAction -Execute $python -Argument ('"' + $main + '" --scheduled') -WorkingDirectory $root
$triggers = @(
    (New-ScheduledTaskTrigger -Weekly -DaysOfWeek Monday,Tuesday,Wednesday,Thursday,Friday -At 7:20AM),
    (New-ScheduledTaskTrigger -Weekly -DaysOfWeek Saturday -At 6:50AM)
)
$principal = New-ScheduledTaskPrincipal -UserId $account -LogonType Interactive -RunLevel Limited
$settings = New-ScheduledTaskSettingsSet -MultipleInstances IgnoreNew -ExecutionTimeLimit ([TimeSpan]::Zero) -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries
Register-ScheduledTask -TaskName $taskName -Action $action -Trigger $triggers -Principal $principal -Settings $settings -Description 'Open WorkQuest before regular scheduled shifts. No wake or missed-start catch-up.' | Out-Null
Write-Host 'WorkQuest schedule registered. Windows local time: Mon-Fri 07:20, Sat 06:50.'
