@echo off
setlocal
cd /d "%~dp0" || goto fail
set "PYTHONUTF8=1"
if not defined LOCALAPPDATA goto fail
if not defined MOEX_DATA_DIR set "MOEX_DATA_DIR=%LOCALAPPDATA%\CandlePath-Windows-Preview"
set "NO_COLOR=1"
if not exist ".venv\Scripts\python.exe" goto missing
echo Browser should open automatically. If not, open http://127.0.0.1:8501.
echo Data directory: "%MOEX_DATA_DIR%"
echo Keep this window open. Press Ctrl+C to stop.
".venv\Scripts\python.exe" -m moex_intelligence.server_runtime 8501 --open-browser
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
