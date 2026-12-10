@echo off
cd /d "%~dp0"
echo Close all WorkQuest windows and any Echo labs before continuing.
echo If you enabled the optional scheduled task, run Disable-WorkQuestSchedule.ps1 first.
echo After organizing, recreate it using the updated Enable-WorkQuestSchedule.ps1 if desired.
echo This archives known old source files; it does not delete them.
choice /C YN /M "Continue"
if errorlevel 2 exit /b 0
if not exist ".venv\Scripts\python.exe" (echo WorkQuest virtual environment not found.& pause & exit /b 1)
".venv\Scripts\python.exe" src\organize.py
pause
