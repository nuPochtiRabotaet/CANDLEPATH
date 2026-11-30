@echo off
setlocal
cd /d "%~dp0" || goto fail
set "PYTHONUTF8=1"
if not exist ".venv\Scripts\python.exe" goto missing
echo Open http://127.0.0.1:8501 in your browser when ready.
echo Keep this window open. Press Ctrl+C to stop.
".venv\Scripts\python.exe" -m moex_intelligence.server_runtime 8501
if errorlevel 1 goto fail
pause
exit /b 0
:missing
echo Run setup.bat first.
pause
exit /b 1
:fail
echo Start failed. Copy the error above.
pause
exit /b 1
