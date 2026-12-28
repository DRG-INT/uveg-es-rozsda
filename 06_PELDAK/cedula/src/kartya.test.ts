import { expect, test } from "vitest";
import { kartya } from "./kartya";

// #resz proba
test("a cédula szövege nem válik HTML-lé", () => {
  const c = {
    id: 1,
    cim: "<img src=x onerror=alert(1)>",
    szoveg: "",
    cimkek: ["egy", "két"],
    modositva: 0,
  };
  const li = kartya(c, true, () => undefined);
  expect(li.querySelector("img")).toBeNull();
  expect(li.querySelector("strong")?.textContent).toBe(c.cim);
  expect(li.querySelector("small")?.textContent).toContain("#egy #két");
});
// #vege
