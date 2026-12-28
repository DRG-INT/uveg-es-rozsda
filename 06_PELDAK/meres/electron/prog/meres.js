const kozep = (L) => [...L].sort((a, b) => a - b)[L.length >> 1];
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
(async () => {
  const { hiv } = window.hid;
  const ki = {};
  if ((await hiv("feladat")) === "hid") {
    ki.ures = await ido(1000, () => hiv("ures"));
    ki.parhuzamos_1000 = await ido(1, () =>
      Promise.all(Array.from({ length: 1000 }, () => hiv("ures"))),
    );
    for (const [n, k] of [
      [1024, 200],
      [65536, 50],
      [1048576, 10],
      [10485760, 2],
    ]) {
      ki[`le_nyers_${n}`] = await ido(k, () => hiv("bajtok", n));
      const adat = new Uint8Array(n).fill(7);
      ki[`fel_nyers_${n}`] = await ido(k, () => hiv("kap", adat));
    }
  }
  await hiv("jelent", ki);
})();
