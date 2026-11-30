# Windows preview (development only)

This is an experimental branch from develop/v0.9. Do not use an existing financial database for initial acceptance. By default start.bat uses the dedicated %LOCALAPPDATA%\CandlePath-Windows-Preview directory; an explicitly set MOEX_DATA_DIR overrides it. The application is Local Paper only; no Demo or Live authorization.

1. Install Python 3.12 or 3.13 from python.org.
2. Run setup.bat. Installation output is saved in .runtime/setup.log.
3. Double-click start.bat. The browser opens after the local health check.
4. If the browser does not open, visit http://127.0.0.1:8501 manually. Keep the console open; Ctrl+C stops the foreground process.

The macOS scripts are unchanged. Windows uses a foreground server initially, not a detached supervisor. Existing database migrations, complete Windows test suite, physical Windows/macOS acceptance and real market connectivity are not yet certified. Do not merge until independent review and acceptance.
