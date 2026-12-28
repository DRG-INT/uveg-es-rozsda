import type { Beallitas } from "./hid";

export function szinez(b: Beallitas): void {
  document.documentElement.dataset["tema"] = b.tema;
}
