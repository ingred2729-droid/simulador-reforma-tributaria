import { EmpresaInput, ResultadoCarga } from "./tipos";
const PRES: Record<string, number> = { VENDA_BEM: 8, INDUSTRIALIZACAO: 8, PRESTACAO_SERVICO: 32, IMPORTACAO: 8 };
export function calcularLucroPresumido(e: EmpresaInput, icms: number, iss: number): ResultadoCarga {
  const fat = e.faturamentoMensal * 12;
  const t: Record<string, number> = {};
  t["pis"] = fat * 0.0065; t["cofins"] = fat * 0.03;
  if (e.tipoOperacao !== "PRESTACAO_SERVICO") t["icms"] = fat * icms / 100;
  if (e.tipoOperacao === "PRESTACAO_SERVICO") t["iss"] = fat * iss / 100;
  if (e.tipoOperacao === "INDUSTRIALIZACAO") t["ipi"] = fat * 0.05;
  const base = fat * (PRES[e.tipoOperacao] ?? 8) / 100;
  t["irpj"] = base * 0.15;
  if (base > 240000) t["irpj_adicional"] = (base - 240000) * 0.10;
  t["csll"] = base * 0.09;
  const total = Object.values(t).reduce((a, b) => a + b, 0);
  return { tributos: t, total, totalPct: fat > 0 ? total / fat * 100 : 0 };
}
