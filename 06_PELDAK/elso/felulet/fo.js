const { invoke } = window.__TAURI__.core;

const urlap = document.querySelector("#urlap");
const nev = document.querySelector("#nev");
const valasz = document.querySelector("#valasz");

urlap.addEventListener("submit", async (esemeny) => {
  esemeny.preventDefault();
  try {
    valasz.textContent = await invoke("koszon", { nev: nev.value });
  } catch (hiba) {
    valasz.textContent = `Hiba: ${hiba}`;
  }
});
