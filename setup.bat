@echo off
setlocal
cd /d "%~dp0" || goto fail
if not exist ".runtime" mkdir ".runtime"
set "PYTHONUTF8=1"
set "PYTHON_CMD="
py -3.12 -c "import sys; assert sys.version_info[:2] == (3,12)" >nul 2>&1
if not errorlevel 1 set "PYTHON_CMD=py -3.12"
if defined PYTHON_CMD goto found
py -3.13 -c "import sys; assert sys.version_info[:2] == (3,13)" >nul 2>&1
if not errorlevel 1 set "PYTHON_CMD=py -3.13"
if defined PYTHON_CMD goto found
python -c "import sys; assert sys.version_info[:2] in ((3,12),(3,13))" >nul 2>&1
if not errorlevel 1 set "PYTHON_CMD=python"
if not defined PYTHON_CMD goto missing
:found
echo Installing CandlePath. See .runtime\setup.log for details.
if not exist ".venv\Scripts\python.exe" (
  %PYTHON_CMD% -m venv .venv >".runtime\setup.log" 2>&1
  if errorlevel 1 goto fail
)
".venv\Scripts\python.exe" -c "import sys; assert sys.version_info[:2] in ((3,12),(3,13))" >".runtime\setup.log" 2>&1
if errorlevel 1 goto fail
".venv\Scripts\python.exe" -m pip install --require-hashes -r requirements.txt >>".runtime\setup.log" 2>&1
if errorlevel 1 goto fail
".venv\Scripts\python.exe" -c "import numpy,pandas,streamlit,mcp,websockets" >>".runtime\setup.log" 2>&1
if errorlevel 1 goto fail
echo Setup complete. Run start.bat.
pause
exit /b 0
:missing
echo Python 3.12 or 3.13 is required. Install from python.org.
pause
exit /b 1
:fail
echo Setup failed.
if exist ".runtime\setup.log" type ".runtime\setup.log"
pause
exit /b 1
