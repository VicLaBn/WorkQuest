@echo off
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" (
 echo WorkQuest virtual environment not found.
 pause
 exit /b 1
)
".venv\Scripts\python.exe" src\startup.py --debug
if errorlevel 1 pause
