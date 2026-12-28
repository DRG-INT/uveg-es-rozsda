"""Indulási idő és memória mérése macOS-en.
meres.py indul <címke> <program> [paraméter…]    12 indítás, az első eldobva
meres.py memoria <címke> <program> [paraméter…]  8 másodperc nyugalom után
A program a KI fájlba jelent, ha a felülete elkészült."""

import ctypes
import json
import os
import re
import statistics
import subprocess
import sys
import tempfile
import time

ADAT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../05_KUTATAS/adat")
libproc = ctypes.CDLL("/usr/lib/libproc.dylib")


def labnyom(pid):
    """Fizikai lábnyom bájtban: ugyanaz, amit a Tevékenységfigyelő mutat."""
    puffer = (ctypes.c_uint64 * 64)()
    if libproc.proc_pid_rusage(pid, 4, ctypes.byref(puffer)) != 0:
        return None
    return puffer[2 + 7]  # uuid (16 bájt) után a nyolcadik mező


def folyamatok():
    ki = {}
    for s in subprocess.run(["ps", "-axo", "pid=,ppid=,rss=,command="], capture_output=True, text=True, check=True).stdout.splitlines():
        a, b, r, c = s.split(None, 3)
        ki[int(a)] = (int(b), int(r), c)
    return ki


def indit(prog, extra):
    ki = tempfile.mktemp(suffix=".json")
    env = {**os.environ, "MERES": "indul", "KI": ki, **extra}
    env["INDULT"] = str(time.time() * 1000)
    f = subprocess.Popen(prog, env=env, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    for _ in range(600):
        if os.path.exists(ki) and os.path.getsize(ki):
            break
        time.sleep(0.05)
    time.sleep(0.1)
    with open(ki, encoding="utf-8") as h:
        j = json.load(h)
    os.unlink(ki)
    return f, j


def indul(cimke, prog):
    L = []
    for i in range(12):
        f, j = indit(prog, {})
        f.wait(20)
        if i:
            L.append(j)
        time.sleep(0.6)
    r = {k: [round(x[k], 1) for x in L] for k in ("setup_ms", "ossz_ms") if k in L[0]}
    r["kozep"] = {k: round(statistics.median(v), 1) for k, v in r.items()}
    return r


def memoria(cimke, prog):
    elott = set(folyamatok())
    f, j = indit(prog, {"MARAD": "1"})
    time.sleep(8)
    F = folyamatok()
    sajat = {f.pid}
    for _ in range(4):
        sajat |= {p for p, (pp, _, _) in F.items() if pp in sajat}
    uj = {p for p in F if p not in elott and (p in sajat or "com.apple.WebKit" in F[p][2])}
    ki = []
    for p in sorted(uj):
        nev = re.sub(r".*/", "", F[p][2].split(" --")[0].split(" /")[0])
        ki.append({"nev": nev[:60], "labnyom_mb": round((labnyom(p) or 0) / 1e6, 1), "rss_mb": round(F[p][1] / 1000, 1)})
    f.terminate()
    f.wait(20)
    return {"folyamatok": ki, "osszes_labnyom_mb": round(sum(x["labnyom_mb"] for x in ki), 1), "osszes_rss_mb": round(sum(x["rss_mb"] for x in ki), 1)}


if __name__ == "__main__":
    mit, cimke, prog = sys.argv[1], sys.argv[2], sys.argv[3:]
    r = {"indul": indul, "memoria": memoria}[mit](cimke, prog)
    with open(f"{ADAT}/{'m3_indul' if mit == 'indul' else 'm4_memoria'}_{cimke}.json", "w", encoding="utf-8") as h:
        json.dump(r, h, ensure_ascii=False, indent=1)
    print(json.dumps(r, ensure_ascii=False))
