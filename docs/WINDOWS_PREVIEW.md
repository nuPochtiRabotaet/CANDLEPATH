# Windows preview (development only)

This is an experimental branch from develop/v0.9. Do not use an existing financial database for initial acceptance. In Command Prompt, set MOEX_DATA_DIR to a new dedicated directory before running start.bat. The application is Local Paper only; no Demo or Live authorization.

1. Install Python 3.12 or 3.13 from python.org.
2. Run setup.bat. Installation output is saved in .runtime/setup.log.
3. In a command prompt opened in the repository, run:
   ```bat
   set "MOEX_DATA_DIR=%LOCALAPPDATA%\CandlePath-Windows-Preview"
   start.bat
   ```
4. Open http://127.0.0.1:8501 when ready. Keep the console open; Ctrl+C stops the foreground process.

The macOS scripts are unchanged. Windows uses a foreground server initially, not a detached supervisor. Existing database migrations, complete Windows test suite, physical Windows/macOS acceptance and real market connectivity are not yet certified. Do not merge until independent review and acceptance.
