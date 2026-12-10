@echo off
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" (echo WorkQuest virtual environment not found.& pause & exit /b 1)
if not "%~1"=="" goto custom
".venv\Scripts\python.exe" src\echo_menu.py
exit /b
:custom
".venv\Scripts\python.exe" src\echo_lab.py %*
pause
