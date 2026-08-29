import * as XLSX from "xlsx";
export interface ClienteExcel { nome: string; cnpj?: string; faturamentoMensal: number; uf: string; municipio: string; cnae: string; regimeAtual: string; tipoOperacao: string; margemDesejadaPct: number; }
export async function importarExcel(arquivo: File): Promise<ClienteExcel[]> {
  const buf = await arquivo.arrayBuffer(); const wb = XLSX.read(buf, { type: "array" }); const ws = wb.Sheets[wb.SheetNames[0]];
  return XLSX.utils.sheet_to_json(ws).map((l: any) => ({ nome: l.nome ?? "", cnpj: l.cnpj, faturamentoMensal: Number(l.faturamentoMensal ?? 0), uf: String(l.uf ?? "SP").toUpperCase(), municipio: l.municipio ?? "", cnae: String(l.cnae ?? "4711-1/01"), regimeAtual: String(l.regimeAtual ?? "LUCRO_PRESUMIDO").toUpperCase(), tipoOperacao: String(l.tipoOperacao ?? "VENDA_BEM").toUpperCase(), margemDesejadaPct: Number(l.margem ?? 10) }));
}
export function baixarTemplate() {
  const tpl = [{ nome: "Cliente Exemplo", cnpj: "12.345.678/0001-90", faturamentoMensal: 100000, uf: "SP", municipio: "Sao Paulo", cnae: "4711-1/01", regimeAtual: "LUCRO_PRESUMIDO", tipoOperacao: "VENDA_BEM", margemDesejadaPct: 10 }];
  const ws = XLSX.utils.json_to_sheet(tpl); const wb = XLSX.utils.book_new(); XLSX.utils.book_append_sheet(wb, ws, "Clientes"); XLSX.writeFile(wb, "template-clientes.xlsx");
}
