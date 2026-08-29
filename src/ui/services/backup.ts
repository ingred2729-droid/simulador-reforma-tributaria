export function gerarBackup(estado: any, nome: string): void {
  const backup = { versao: "2.0.0", data: new Date().toISOString(), cliente: nome, estado };
  const blob = new Blob([JSON.stringify(backup, null, 2)], { type: "application/json" });
  const url = URL.createObjectURL(blob); const a = document.createElement("a");
  a.href = url; a.download = `backup-${nome}-${new Date().toISOString().slice(0, 10)}.json`; a.click(); URL.revokeObjectURL(url);
}
export async function restaurarBackup(arquivo: File): Promise<any> { return JSON.parse(await arquivo.text()); }
