const { invoke, Channel, convertFileSrc } = window.__TAURI__.core;
const { listen } = window.__TAURI__.event;
const { getCurrentWebviewWindow } = window.__TAURI__.webviewWindow;
const { getCurrentWindow } = window.__TAURI__.window;
const { getCurrentWebview } = window.__TAURI__.webview;

// az első hívás, még mielőtt bármi más történne
const elsoHivas = invoke("mikor");

const var_ = (ms) => new Promise((r) => setTimeout(r, ms));
const kozep = (L) => [...L].sort((a, b) => a - b)[L.length >> 1];

/** Egy művelet ideje ezredmásodpercben: öt kör, körönként `n` hívás. */
async function ido(n, f) {
  for (let i = 0; i < Math.min(n, 20); i++) await f();
  const L = [];
  for (let k = 0; k < 5; k++) {
    const t = performance.now();
    for (let i = 0; i < n; i++) await f();
    L.push((performance.now() - t) / n);
  }
  return kozep(L);
}

const feladatok = {
  /** Hány alvó aszinkron parancs fér el egyszerre a háttérszálakon? */
  async tele() {
    const ki = { magok: navigator.hardwareConcurrency };
    for (const n of [1, 8, 9, 16, 17]) {
      ki[`db_${n}`] = await ido(1, () =>
        Promise.all(
          Array.from({ length: n }, () => invoke("alszik_async", { ms: 200 })),
        ),
      );
    }
    return ki;
  },

  async setup() {
    return { mikor_a_setup_utan_ms: await elsoHivas };
  },

  async hid() {
    const ki = {};
    ki.ures = await ido(1000, () => invoke("ures"));
    ki.ures_async = await ido(1000, () => invoke("ures_async"));
    ki.parhuzamos_1000 = await ido(1, () =>
      Promise.all(Array.from({ length: 1000 }, () => invoke("ures"))),
    );
    for (const [n, k] of [
      [1024, 200],
      [65536, 50],
      [1048576, 10],
      [10485760, 2],
    ]) {
      ki[`le_nyers_${n}`] = await ido(k, () => invoke("bajtok", { n }));
      ki[`le_json_${n}`] = await ido(k, () => invoke("szamok", { n }));
      ki[`le_szoveg_${n}`] = await ido(k, () => invoke("szoveg", { n }));
      const adat = new Uint8Array(n).fill(7);
      ki[`fel_nyers_${n}`] = await ido(k, () => invoke("kap", adat));
      const tomb = Array.from(adat);
      ki[`fel_json_${n}`] = await ido(k, () =>
        invoke("kap_json", { adat: tomb }),
      );
    }
    ki.kapott_nyers = await invoke("kap", new Uint8Array(5));
    const var1000 = (parancs, tobbi) =>
      new Promise((kesz) => {
        let i = 0;
        const c = new Channel(() => ++i === 1000 && kesz());
        void invoke(parancs, { ki: c, db: 1000, ...tobbi });
      });
    ki.csatorna_1000 = await ido(1, () => var1000("csatorna", {}));
    ki.csatorna_nyers_1000x1000 = await ido(1, () =>
      var1000("csatorna_nyers", { n: 1000 }),
    );
    ki.csatorna_nyers_1000x65536 = await ido(1, () =>
      var1000("csatorna_nyers", { n: 65536 }),
    );
    let i = 0;
    let kesz;
    await listen("szam", () => ++i === 1000 && kesz());
    ki.esemeny_1000 = await ido(1, () => {
      i = 0;
      return new Promise((r) => {
        kesz = r;
        void invoke("esemeny", { db: 1000 });
      });
    });
    const mappa = await invoke("atmeneti");
    const src = convertFileSrc(`${mappa}/tiz.bin`);
    ki.asset_src = src;
    ki.asset_10485760 = await ido(2, async () => {
      const v = await fetch(src);
      return (await v.arrayBuffer()).byteLength;
    });
    return ki;
  },

  async szal() {
    const ki = {};
    for (const p of ["alszik", "alszik_async"]) {
      const t = performance.now();
      const alvo = invoke(p, { ms: 500 });
      await var_(20);
      const t2 = performance.now();
      await invoke("ures");
      ki[`${p}_kozben_ures`] = performance.now() - t2;
      const t3 = performance.now();
      await invoke("ures_async");
      ki[`${p}_kozben_ures_async`] = performance.now() - t3;
      await alvo;
      ki[`${p}_ossz`] = performance.now() - t;
      const t4 = performance.now();
      await Promise.all([1, 2, 3, 4].map(() => invoke(p, { ms: 200 })));
      ki[`${p}_negyszer_200`] = performance.now() - t4;
    }
    return ki;
  },

  async asset() {
    const mappa = await invoke("atmeneti");
    const ki = { mappa };
    for (const ut of [
      "tiz.bin",
      "al/mely.txt",
      ".rejtett",
      "../hidmeres_kinn.txt",
      "al/../tiz.bin",
    ]) {
      try {
        const v = await fetch(convertFileSrc(`${mappa}/${ut}`));
        ki[ut] = v.status;
      } catch (h) {
        ki[ut] = String(h);
      }
    }
    return ki;
  },

  async cel() {
    const nev = getCurrentWindow().label;
    const L = [];
    const be = (hol) => (e) => L.push([hol, e.payload]);
    await listen("cel", be("listen"));
    await getCurrentWebviewWindow().listen("cel", be("webviewWindow"));
    await getCurrentWindow().listen("cel", be("window"));
    await getCurrentWebview().listen("cel", be("webview"));
    if (nev === "b") {
      await var_(1500);
      localStorage.setItem("b", JSON.stringify(L));
      return null;
    }
    await var_(600);
    await invoke("celoz");
    await var_(1800);
    return { a: L, b: JSON.parse(localStorage.getItem("b")) };
  },

  async indul() {
    return {};
  },
};

const mit = await invoke("feladat");
try {
  const adat = await (feladatok[mit] ?? feladatok.indul)();
  if (adat) await invoke("jelent", { adat });
} catch (h) {
  await invoke("jelent", { adat: { hiba: String(h?.stack ?? h) } });
}
