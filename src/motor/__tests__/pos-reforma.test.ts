import { describe, it, expect } from "vitest";
import { calcularPosReforma } from "../pos-reforma";
import { EmpresaInput, ParamsNormativos } from "../tipos";
const emp: EmpresaInput = { faturamentoMensal: 100000, uf: "SP", municipio: "SP", cnae: "4711-1/01", regimeAtual: "LUCRO_REAL", tipoOperacao: "VENDA_BEM", margemDesejadaPct: 10, insumosPct: 50, servicosPct: 10, aluguelPct: 5, fretePct: 3, bensCapitalPct: 2 };
const p2033: ParamsNormativos = { aliquotaIVA: 26.5, splitIbsPct: 60, splitCbsPct: 40, ano: 2033, cronograma: { fase: "vigencia_plena", ibsPct: 100, cbsPct: 100, icmsPct: 0, issPct: 0, pisCofinsIpiVigentes: false } };
describe("Pos-Reforma", () => {
  it("2033: ICMS/PIS zerados", () => { const r = calcularPosReforma(emp, p2033); expect(r.tributos["icms"] ?? 0).toBe(0); expect(r.tributos["pis"] ?? 0).toBe(0); });
  it("IBS = 60% de 26.5%", () => { const r = calcularPosReforma(emp, p2033); expect(r.tributos["ibs"]).toBeCloseTo(57240, 0); });
  it("CBS = 40% de 26.5%", () => { const r = calcularPosReforma(emp, p2033); expect(r.tributos["cbs"]).toBeCloseTo(38160, 0); });
  it("Reduced rate reduz IVA", () => { const r = calcularPosReforma(emp, { ...p2033, regimeEspecifico: "reduced_rate", reducedRatePct: 10 }); expect(r.total).toBeLessThan(calcularPosReforma(emp, p2033).total); });
  it("Imposto Seletivo", () => { const r = calcularPosReforma(emp, { ...p2033, isAplicavel: true, isAliquotaPct: 200 }); expect(r.tributos["imposto_seletivo"]).toBeCloseTo(2400000, 0); });
  it("2026: IBS+CBS teste", () => { const r = calcularPosReforma(emp, { ...p2033, ano: 2026, cronograma: { fase: "ano_teste", ibsPct: 0.1, cbsPct: 0.9, icmsPct: 100, issPct: 100, pisCofinsIpiVigentes: true } }); expect(r.tributos["pis"]).toBeGreaterThan(0); expect(r.tributos["ibs"]).toBeGreaterThan(0); });
});
