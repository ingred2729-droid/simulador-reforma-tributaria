import { EmpresaInput, ParamsNormativos, ResultadoCarga } from "./tipos";
import { calcularRegimeAtual } from "./calculadora";
import { calcularPosReforma } from "./pos-reforma";
export interface ItemSimulacao { id: string; descricao: string; tipo: "produto" | "servico"; ncmNbs?: string; valorMensal: number; aliquotaEspecial?: number; regimeEspecifico?: "padrao" | "reduced_rate" | "monofasico" | "isencao"; }
export interface ResultadoItem { item: ItemSimulacao; cargaAtual: ResultadoCarga; cargaPosReforma: ResultadoCarga; }
export function calcularItens(empresa: EmpresaInput, itens: ItemSimulacao[], params: ParamsNormativos): ResultadoItem[] {
  return itens.map(item => {
    const e: EmpresaInput = { ...empresa, faturamentoMensal: item.valorMensal, tipoOperacao: item.tipo === "produto" ? "VENDA_BEM" : "PRESTACAO_SERVICO" };
    const p: ParamsNormativos = { ...params, regimeEspecifico: item.regimeEspecifico === "padrao" ? undefined : item.regimeEspecifico, reducedRatePct: item.aliquotaEspecial };
    return { item, cargaAtual: calcularRegimeAtual(e), cargaPosReforma: calcularPosReforma(e, p) };
  });
}
export function consolidar(itens: ResultadoItem[]): { totalAtual: ResultadoCarga; totalPos: ResultadoCarga } {
  const ta: Record<string, number> = {}, tp: Record<string, number> = {};
  let a = 0, p = 0;
  itens.forEach(r => { Object.entries(r.cargaAtual.tributos).forEach(([k, v]) => ta[k] = (ta[k] ?? 0) + v); Object.entries(r.cargaPosReforma.tributos).forEach(([k, v]) => tp[k] = (tp[k] ?? 0) + v); a += r.cargaAtual.total; p += r.cargaPosReforma.total; });
  const fat = itens.reduce((s, r) => s + r.item.valorMensal, 0) * 12;
  return { totalAtual: { tributos: ta, total: a, totalPct: fat > 0 ? a / fat * 100 : 0 }, totalPos: { tributos: tp, total: p, totalPct: fat > 0 ? p / fat * 100 : 0 } };
}
