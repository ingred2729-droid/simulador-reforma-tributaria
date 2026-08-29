import { EmpresaInput, ParamsNormativos, ResultadoCarga } from "./tipos";
export function calcularPosReforma(e: EmpresaInput, p: ParamsNormativos): ResultadoCarga {
  const fat = e.faturamentoMensal * 12;
  const t: Record<string, number> = {};
  const iva = (p.regimeEspecifico === "reduced_rate" ? (p.reducedRatePct ?? p.aliquotaIVA) : p.aliquotaIVA) / 100;
  const ibs = iva * p.splitIbsPct / 100;
  const cbs = iva * p.splitCbsPct / 100;
  const cred = (e.insumosPct + e.servicosPct + e.aluguelPct + e.fretePct + e.bensCapitalPct) / 100 * fat;
  const fIbs = (p.cronograma.ibsPct ?? 100) / 100;
  const fCbs = (p.cronograma.cbsPct ?? 100) / 100;
  if (p.cronograma.pisCofinsIpiVigentes) { t["pis"] = fat * 0.0165; t["cofins"] = fat * 0.076; if (e.tipoOperacao === "INDUSTRIALIZACAO") t["ipi"] = fat * 0.05; }
  if (p.cronograma.icmsPct > 0 && e.tipoOperacao !== "PRESTACAO_SERVICO") t["icms"] = fat * 0.18 * p.cronograma.icmsPct / 100;
  if (p.cronograma.issPct > 0 && e.tipoOperacao === "PRESTACAO_SERVICO") t["iss"] = fat * 0.05 * p.cronograma.issPct / 100;
  t["ibs"] = Math.max(0, fat * ibs - cred * ibs) * fIbs;
  t["cbs"] = Math.max(0, fat * cbs - cred * cbs) * fCbs;
  if (p.isAplicavel && p.isAliquotaPct) t["imposto_seletivo"] = fat * p.isAliquotaPct / 100;
  if (p.cashbackPct) t["cashback"] = -fat * p.cashbackPct / 100;
  const total = Object.values(t).reduce((a, b) => a + b, 0);
  return { tributos: t, total, totalPct: fat > 0 ? total / fat * 100 : 0 };
}
