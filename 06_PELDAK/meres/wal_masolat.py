"""Mi van a másolatban, ha a nyitott, WAL módú SQLite-fájlt egyszerűen lemásoljuk?"""

import os
import shutil
import sqlite3
import tempfile

with tempfile.TemporaryDirectory() as m:
    ut = os.path.join(m, "a.db")
    db = sqlite3.connect(ut, isolation_level=None)
    db.execute("PRAGMA journal_mode = wal")
    db.execute("CREATE TABLE c (id INTEGER PRIMARY KEY, sz TEXT)")
    db.execute("PRAGMA wal_checkpoint(TRUNCATE)")
    db.execute("BEGIN")
    db.executemany("INSERT INTO c (sz) VALUES (?)", [(f"cédula {i}",) for i in range(500)])
    db.execute("COMMIT")
    shutil.copy(ut, os.path.join(m, "masolat.db"))
    db.execute("VACUUM INTO ?", (os.path.join(m, "mentes.db"),))
    for nev in ("a.db", "masolat.db", "mentes.db"):
        k = sqlite3.connect(os.path.join(m, nev))
        print(nev, k.execute("SELECT count(*) FROM c").fetchone()[0])
        k.close()
    db.close()
