"""Start protection before Streamlit accepts browser sessions; no system service."""
import sys
import socket
import threading
import time
import webbrowser
from urllib.request import build_opener, ProxyHandler
from pathlib import Path
from streamlit.web import bootstrap
from .crypto.runtime import start, shutdown


def _open_when_ready(port, cancelled):
    url = f'http://127.0.0.1:{port}'
    opener = build_opener(ProxyHandler({}))
    deadline = time.monotonic() + 60
    while not cancelled.is_set() and time.monotonic() < deadline:
        try:
            with opener.open(url + '/_stcore/health', timeout=1) as response:
                ready = response.read() == b'ok'
            if ready and not cancelled.is_set():
                webbrowser.open(url)
                return
        except OSError:
            pass
        cancelled.wait(.5)


def main():
    port = int(sys.argv[1]) if len(sys.argv) > 1 else 8501
    if not 1024 <= port <= 65535:
        raise ValueError('Invalid server port')
    auto_open = '--open-browser' in sys.argv[2:]
    cancelled = threading.Event()
    if auto_open:
        with socket.socket() as probe:
            probe.bind(('127.0.0.1', port))
    start()
    try:
        if auto_open:
            threading.Thread(target=_open_when_ready, args=(port, cancelled), daemon=True).start()
        bootstrap.run(str(Path(__file__).resolve().parents[1] / 'app.py'), False, [],
                      {'server.address': '127.0.0.1', 'server.port': port,
                       'server.headless': True})
    finally:
        cancelled.set()
        shutdown()


if __name__ == '__main__':
    main()
