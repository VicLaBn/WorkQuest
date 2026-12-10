@echo off
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" (echo WorkQuest virtual environment not found.& pause & exit /b 1)
setlocal
set "PYTHONPATH=%~dp0src"
".venv\Scripts\python.exe" -m unittest discover -s tests -v
pause
