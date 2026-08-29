import { EmpresaInput, ResultadoCarga } from "./tipos";
export function calcularLucroReal(e: EmpresaInput, margem: number, icms: number, iss: number): ResultadoCarga {
  const fat = e.faturamentoMensal * 12;
  const t: Record<string, number> = {};
  const cred = (e.insumosPct + e.servicosPct + e.aluguelPct + e.fretePct + e.bensCapitalPct) / 100 * fat;
  t["pis"] = Math.max(0, fat * 0.0165 - cred * 0.0165);
  t["cofins"] = Math.max(0, fat * 0.076 - cred * 0.076);
  if (e.tipoOperacao !== "PRESTACAO_SERVICO") t["icms"] = Math.max(0, fat * icms / 100 - cred * icms / 100);
  if (e.tipoOperacao === "PRESTACAO_SERVICO") t["iss"] = fat * iss / 100;
  if (e.tipoOperacao === "INDUSTRIALIZACAO") t["ipi"] = fat * 0.05;
  const lr = fat * margem / 100;
  t["irpj"] = lr * 0.15;
  if (lr > 240000) t["irpj_adicional"] = (lr - 240000) * 0.10;
  t["csll"] = lr * 0.09;
  const total = Object.values(t).reduce((a, b) => a + b, 0);
  return { tributos: t, total, totalPct: fat > 0 ? total / fat * 100 : 0 };
}
