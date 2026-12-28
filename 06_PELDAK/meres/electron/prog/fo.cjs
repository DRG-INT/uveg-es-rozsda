// Ugyanaz a mérőlap Electronnal: a híd, az indulás és a memória összevetéséhez.
const { app, BrowserWindow, ipcMain } = require("electron");
const fs = require("node:fs");
const path = require("node:path");

const t0 = Number(process.env.INDULT ?? Date.now());
let setup = 0;
app.dock?.hide();
ipcMain.handle("ures", () => null);
ipcMain.handle("bajtok", (_e, n) => new Uint8Array(n).fill(7));
ipcMain.handle("kap", (_e, b) => b.byteLength);
ipcMain.handle("feladat", () => process.env.MERES ?? "");
ipcMain.handle("jelent", (_e, adat) => {
  adat.ossz_ms = Date.now() - t0;
  adat.setup_ms = setup;
  fs.writeFileSync(process.env.KI, JSON.stringify(adat));
  if (!process.env.MARAD) app.exit(0);
});
app.whenReady().then(() => {
  setup = Date.now() - t0;
  const w = new BrowserWindow({
    width: 260,
    height: 120,
    x: 20,
    y: 700,
    show: false,
    webPreferences: {
      preload: path.join(__dirname, "elo.cjs"),
      contextIsolation: true,
      sandbox: true,
      backgroundThrottling: false,
    },
  });
  w.showInactive();
  void w.loadFile("index.html");
});
