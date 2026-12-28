import { defineConfig } from "vitest/config";

export default defineConfig({
  clearScreen: false,
  server: {
    port: 1420,
    strictPort: true,
    watch: { ignored: ["**/src-tauri/**"] },
  },
  build: {
    target: ["es2022", "safari16", "chrome111"],
    rolldownOptions: { input: ["index.html", "beallitasok.html"] },
  },
  test: { environment: "happy-dom" },
});
