"""Request shutdown without killing a PID or unrelated Python processes."""
from pathlib import Path
import time


def main():
    root = Path(__file__).resolve().parents[1] / '.runtime'
    marker = root / 'stop-token'
    try:
        token = marker.read_text(encoding='ascii')
    except FileNotFoundError:
        print('No managed server found. If running, use Ctrl+C in its window.')
        return 1
    if len(token) != 64 or any(c not in '0123456789abcdef' for c in token):
        print('Invalid stop token.')
        return 1
    (root / 'stop-request').write_text(token, encoding='ascii')
    print('Shutdown requested. Waiting for cleanup...')
    deadline = time.monotonic() + 40
    while time.monotonic() < deadline:
        try:
            if marker.read_text(encoding='ascii') != token:
                print('Original runtime released its stop marker.')
                return 0
        except FileNotFoundError:
            print('Runtime released its stop marker.')
            return 0
        time.sleep(.5)
    print('Shutdown not confirmed. No process was forcibly terminated.')
    return 1


if __name__ == '__main__':
    raise SystemExit(main())
