import { contextBridge, ipcRenderer } from "electron";
contextBridge.exposeInMainWorld("simuladorAPI", {
  versao: "2.0.0", baseNormativa: "EC 132/2023 + LC 214/2025 + Decreto 12.955/2026",
  db: {
    salvar: (p: any) => ipcRenderer.invoke("db:salvar", p),
    listar: () => ipcRenderer.invoke("db:listar"),
    carregar: (id: string) => ipcRenderer.invoke("db:carregar", id),
    excluir: (id: string) => ipcRenderer.invoke("db:excluir", id),
  },
});
