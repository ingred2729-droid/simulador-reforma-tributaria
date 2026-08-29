import { EmpresaInput, ParamsNormativos, ResultadoCarga, ResultadoSimulacao } from "./tipos";
import { calcularSimplesNacional } from "./simples-nacional";
import { calcularLucroPresumido } from "./lucro-presumido";
import { calcularLucroReal } from "./lucro-real";
import { calcularPosReforma } from "./pos-reforma";
const ICMS: Record<string, number> = { SP:18,RJ:20,MG:18,PR:18,RS:18,SC:17,BA:18,GO:17,PE:18,CE:18,DF:18,ES:17,MT:17,MS:17,PA:17,PB:18,PI:18,RN:18,AL:18,SE:18,AM:18,AC:17,AP:18,RR:17,TO:18,MA:18 };
export function calcularRegimeAtual(e: EmpresaInput, margemReal?: number): ResultadoCarga {
  const icms = ICMS[e.uf] ?? 17.5;
  switch (e.regimeAtual) {
    case "SIMPLES_NACIONAL": { const r = calcularSimplesNacional(e); return { tributos: r.tributos, total: r.valorDAS, totalPct: r.aliquotaEfetiva }; }
    case "LUCRO_PRESUMIDO": return calcularLucroPresumido(e, icms, 3.5);
    case "LUCRO_REAL": return calcularLucroReal(e, margemReal ?? e.margemDesejadaPct, icms, 3.5);
    case "MEI": return { tributos: { mei: 840 }, total: 840, totalPct: 840 / (e.faturamentoMensal * 12) * 100 };
    default: throw new Error("Regime nao suportado: " + e.regimeAtual);
  }
}
export function simular(e: EmpresaInput, p: ParamsNormativos, margemReal?: number): ResultadoSimulacao {
  const atual = calcularRegimeAtual(e, margemReal);
  const pos = calcularPosReforma(e, p);
  const dif = pos.total - atual.total;
  const difPct = atual.total > 0 ? dif / atual.total * 100 : 0;
  const fat = e.faturamentoMensal * 12;
  const m = e.margemDesejadaPct / 100;
  const custo = fat * (1 - m);
  const preco = custo + pos.total + fat * m;
  const margem = preco > 0 ? (preco - custo - pos.total) / preco * 100 : 0;
  return { ano: p.ano, regimeAtual: atual, posReforma: pos, diferencial: dif, diferencialPct: difPct, precoFinalConsumidor: preco, margemLiquidaPct: margem, snapshot: p };
}
