"""Helyi kiszolgáló a próbához: a /1 címen megy a két elkülönítő fejléc, a /0 címen nem."""

import http.server
import sys
from pathlib import Path

LAP = (Path(__file__).parent / "lap.html").read_bytes()


class Kezelo(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.send_header("Content-Type", "text/html; charset=utf-8")
        if self.path == "/1":
            self.send_header("Cross-Origin-Opener-Policy", "same-origin")
            self.send_header("Cross-Origin-Embedder-Policy", "require-corp")
        self.end_headers()
        self.wfile.write(LAP)

    def log_message(self, *_):
        pass


if __name__ == "__main__":
    http.server.HTTPServer(("127.0.0.1", int(sys.argv[1])), Kezelo).serve_forever()
