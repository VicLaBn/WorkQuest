@echo off
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" (echo WorkQuest virtual environment not found.& pause & exit /b 1)
".venv\Scripts\python.exe" tools\echo_language_lab_2.py
set "rc=%errorlevel%"
pause
exit /b %rc%
