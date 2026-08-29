import { defineConfig } from "vite";
import react from "@vitejs/plugin-react";
import path from "path";
export default defineConfig({
  plugins: [react()], base: "./", build: { outDir: "dist", emptyOutDir: true },
  resolve: { alias: { "@motor": path.resolve(__dirname, "src/motor"), "@ui": path.resolve(__dirname, "src/ui") } },
  server: { port: 5173, strictPort: true },
});
