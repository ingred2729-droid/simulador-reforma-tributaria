import { app, BrowserWindow, Menu, ipcMain } from "electron";
import * as path from "path";
import Database from "better-sqlite3";
let win: BrowserWindow | null = null;
let db: Database.Database;
function initDB() {
  const p = path.join(app.getPath("userData"), "simulador.db");
  db = new Database(p);
  db.exec("CREATE TABLE IF NOT EXISTS simulacoes (id TEXT PRIMARY KEY, empresa TEXT, params TEXT, resultado TEXT, cliente TEXT, criado_em TEXT DEFAULT (datetime('now')))");
}
function createWindow() {
  win = new BrowserWindow({ width: 1400, height: 900, minWidth: 1024, minHeight: 720, title: "Simulador Reforma Tributaria", backgroundColor: "#0f172a", webPreferences: { preload: path.join(__dirname, "preload.js"), contextIsolation: true, nodeIntegration: false } });
  if (process.env.NODE_ENV === "development") { win.loadURL("http://localhost:5173"); win.webContents.openDevTools(); } else { win.loadFile(path.join(__dirname, "../dist/index.html")); }
  Menu.setApplicationMenu(null);
}
app.whenReady().then(() => {
  initDB(); createWindow();
  ipcMain.handle("db:salvar", (_e, payload) => { const id = crypto.randomUUID(); db.prepare("INSERT INTO simulacoes (id, empresa, params, resultado, cliente) VALUES (?, ?, ?, ?, ?)").run(id, payload.empresa, payload.params, payload.resultado, payload.cliente ?? null); return { id }; });
  ipcMain.handle("db:listar", () => db.prepare("SELECT id, cliente, criado_em FROM simulacoes ORDER BY criado_em DESC").all());
  ipcMain.handle("db:carregar", (_e, id: string) => db.prepare("SELECT * FROM simulacoes WHERE id = ?").get(id));
  ipcMain.handle("db:excluir", (_e, id: string) => { db.prepare("DELETE FROM simulacoes WHERE id = ?").run(id); return { ok: true }; });
});
app.on("window-all-closed", () => { if (process.platform !== "darwin") app.quit(); });
app.on("activate", () => { if (BrowserWindow.getAllWindows().length === 0) createWindow(); });
