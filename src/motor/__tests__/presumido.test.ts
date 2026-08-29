import { describe, it, expect } from "vitest";
import { calcularLucroPresumido } from "../lucro-presumido";
import { EmpresaInput } from "../tipos";
const base: EmpresaInput = { faturamentoMensal: 100000, uf: "SP", municipio: "SP", cnae: "4711-1/01", regimeAtual: "LUCRO_PRESUMIDO", tipoOperacao: "VENDA_BEM", margemDesejadaPct: 10, insumosPct: 50, servicosPct: 10, aluguelPct: 5, fretePct: 3, bensCapitalPct: 2 };
describe("Lucro Presumido", () => {
  it("comercio presuncao 8%", () => { const r = calcularLucroPresumido(base, 18, 3.5); expect(r.tributos["irpj"]).toBeCloseTo(14400, 0); expect(r.tributos["csll"]).toBeCloseTo(8640, 0); });
  it("servicos presuncao 32%", () => { const r = calcularLucroPresumido({ ...base, tipoOperacao: "PRESTACAO_SERVICO" }, 18, 3.5); expect(r.tributos["irpj"]).toBeCloseTo(57600, 0); expect(r.tributos["irpj_adicional"]).toBeCloseTo(14400, 0); });
  it("PIS/COFINS cumulativo", () => { const r = calcularLucroPresumido(base, 18, 3.5); expect(r.tributos["pis"]).toBeCloseTo(7800, 0); expect(r.tributos["cofins"]).toBeCloseTo(36000, 0); });
});
