import { describe, it, expect } from "vitest";
import { compararCenarios, Cenario } from "../cenarios";
import { EmpresaInput } from "../tipos";
const emp: EmpresaInput = { faturamentoMensal: 100000, uf: "SP", municipio: "SP", cnae: "4711-1/01", regimeAtual: "LUCRO_PRESUMIDO", tipoOperacao: "VENDA_BEM", margemDesejadaPct: 10, insumosPct: 50, servicosPct: 10, aluguelPct: 5, fretePct: 3, bensCapitalPct: 2 };
const cron = { fase: "vigencia_plena", ibsPct: 100, cbsPct: 100, icmsPct: 0, issPct: 0, pisCofinsIpiVigentes: false };
const cenarios: Cenario[] = [
  { id: "1", nome: "IVA 26.5%", cor: "#3b82f6", empresa: emp, params: { aliquotaIVA: 26.5, splitIbsPct: 60, splitCbsPct: 40, ano: 2033, cronograma: cron as any } },
  { id: "2", nome: "IVA 27.9%", cor: "#10b981", empresa: emp, params: { aliquotaIVA: 27.9, splitIbsPct: 60, splitCbsPct: 40, ano: 2033, cronograma: cron as any } }
];
describe("Comparacao cenarios", () => {
  it("compara 2 cenarios", () => { const r = compararCenarios(cenarios); expect(r.resultados.length).toBe(2); expect(r.melhor).toBe("1"); expect(r.pior).toBe("2"); });
  it("calcula diferencial", () => { const r = compararCenarios(cenarios); expect(r.difs.length).toBeGreaterThan(0); expect(r.difs[0].dif).toBeGreaterThan(0); });
});
