"""A magyar telepítőszövegek összevetése az angol mintával: kulcsok és változók."""

import re
import sys

MINTA = re.compile(r'^LangString (\w+) \$\{LANG_\w+\} "(.*)"$')
VALTOZO = re.compile(r"\$\{\w+\}|\{\{\w+\}\}|\$[A-Z]\w+|\$\\n")


def beolvas(ut):
    ki = {}
    with open(ut, encoding="utf-8") as f:
        for sor in f:
            m = MINTA.match(sor.strip())
            if not m:
                raise SystemExit(f"{ut}: érthetetlen sor: {sor!r}")
            ki[m[1]] = sorted(VALTOZO.findall(m[2]))
    return ki


angol, magyar = beolvas(sys.argv[1]), beolvas(sys.argv[2])
hiany = angol.keys() ^ magyar.keys()
elter = [k for k in angol.keys() & magyar.keys() if angol[k] != magyar[k]]
print(f"{len(magyar)} szöveg; hiányzó vagy fölös kulcs: {sorted(hiany)}; eltérő változó: {elter}")
raise SystemExit(bool(hiany or elter))
