const { contextBridge, ipcRenderer } = require("electron");
contextBridge.exposeInMainWorld("hid", {
  hiv: (nev, adat) => ipcRenderer.invoke(nev, adat),
});
