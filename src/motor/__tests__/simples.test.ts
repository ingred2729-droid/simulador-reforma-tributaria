import { describe, it, expect } from "vitest";
import { calcularSimplesNacional, mapearAnexo } from "../simples-nacional";
import { EmpresaInput } from "../tipos";
const base: EmpresaInput = { faturamentoMensal: 30000, uf: "SP", municipio: "SP", cnae: "4711-1/01", regimeAtual: "SIMPLES_NACIONAL", tipoOperacao: "VENDA_BEM", margemDesejadaPct: 10, insumosPct: 50, servicosPct: 10, aluguelPct: 5, fretePct: 3, bensCapitalPct: 2 };
describe("Simples Nacional", () => {
  it("mapeia Anexo I", () => { expect(mapearAnexo(base)).toBe("I"); });
  it("calcula DAS faixa 2", () => { const r = calcularSimplesNacional(base); expect(r.valorDAS).toBeCloseTo(20340, 1); expect(r.aliquotaEfetiva).toBeCloseTo(5.65, 1); });
  it("faixa 1 (4%)", () => { const r = calcularSimplesNacional({ ...base, faturamentoMensal: 10000 }); expect(r.aliquotaEfetiva).toBeCloseTo(4, 1); });
  it("rejeita acima do limite", () => { expect(() => calcularSimplesNacional({ ...base, faturamentoMensal: 500000 })).toThrow(/excede/); });
});
