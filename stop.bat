@echo off
setlocal
cd /d "%~dp0" || goto fail
if not exist ".venv\Scripts\python.exe" goto fail
".venv\Scripts\python.exe" -m moex_intelligence.windows_stop
if errorlevel 1 goto fail
pause
exit /b 0
:fail
echo Stop not confirmed. Use Ctrl+C in the original server window.
pause
exit /b 1
