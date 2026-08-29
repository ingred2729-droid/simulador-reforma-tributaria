import { describe, it, expect } from "vitest";
import { simular } from "../calculadora";
import { EmpresaInput } from "../tipos";
import cron from "../../../params/cronograma-transicao.json";
const emp: EmpresaInput = { faturamentoMensal: 100000, uf: "SP", municipio: "SP", cnae: "4711-1/01", regimeAtual: "LUCRO_PRESUMIDO", tipoOperacao: "VENDA_BEM", margemDesejadaPct: 10, insumosPct: 50, servicosPct: 10, aluguelPct: 5, fretePct: 3, bensCapitalPct: 2 };
[2026,2029,2030,2031,2032,2033].forEach(ano => {
  it(`ano ${ano}: simula sem erros`, () => {
    const c = (cron.anos as any)[ano.toString()];
    const r = simular(emp, { aliquotaIVA: 26.5, splitIbsPct: 60, splitCbsPct: 40, ano, cronograma: c });
    expect(r.posReforma.total).toBeGreaterThanOrEqual(0);
    expect(r.regimeAtual.total).toBeGreaterThan(0);
  });
});
it("carga 2033 > 2026", () => {
  const r26 = simular(emp, { aliquotaIVA: 26.5, splitIbsPct: 60, splitCbsPct: 40, ano: 2026, cronograma: (cron.anos as any)["2026"] });
  const r33 = simular(emp, { aliquotaIVA: 26.5, splitIbsPct: 60, splitCbsPct: 40, ano: 2033, cronograma: (cron.anos as any)["2033"] });
  expect(r33.posReforma.total).toBeGreaterThan(r26.posReforma.total);
});
