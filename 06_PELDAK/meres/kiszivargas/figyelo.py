"""Helyi kiszolgáló a kiszivárgás próbájához: feljegyzi, mi jutott el hozzá.

Csak a 127.0.0.1 címen figyel. A /navig útvonalra olyan lapot ad, amely
megpróbálja használni a program hídját, és visszajelenti, mire jutott.
"""

import json
import sys
from http.server import BaseHTTPRequestHandler, HTTPServer
from urllib.parse import unquote

LAP = """<!doctype html><meta charset="utf-8"><title>idegen lap</title>
<script>
(async () => {
  const b = window.__TAURI_INTERNALS__;
  let mit = b ? "van híd" : "nincs híd";
  if (b) {
    try { mit += "; lista: " + JSON.stringify(await b.invoke("cedula_lista", { keresett: "" })).slice(0, 200); }
    catch (h) { mit += "; elutasítva: " + h; }
  }
  await fetch("/jelentes?" + encodeURIComponent(mit));
})();
</script>"""


class Figyelo(BaseHTTPRequestHandler):
    def _felel(self):
        ut = unquote(self.path)
        hossz = int(self.headers.get("Content-Length") or 0)
        test = self.rfile.read(hossz).decode("utf-8", "replace") if hossz else ""
        print(json.dumps({"mod": self.command, "ut": ut, "test": test}, ensure_ascii=False), flush=True)
        lap = LAP.encode() if ut.startswith("/navig") else b""
        self.send_response(200)
        self.send_header("Content-Type", "text/html; charset=utf-8")
        self.send_header("Access-Control-Allow-Origin", "*")
        self.send_header("Content-Length", str(len(lap)))
        self.end_headers()
        self.wfile.write(lap)

    do_GET = do_POST = _felel

    def log_message(self, *_):
        pass


HTTPServer(("127.0.0.1", int(sys.argv[1])), Figyelo).serve_forever()
