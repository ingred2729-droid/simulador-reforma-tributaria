import { describe, it, expect } from "vitest";
import { calcularST } from "../icms-st";
describe("ICMS-ST", () => {
  it("nao aplica ST", () => { const r = calcularST({ valorOperacaoPropria: 1000, mvaPct: 30, aliquotaInternaPct: 18, aliquotaInterestadualPct: 12, produtoST: false }); expect(r.valorST).toBe(0); });
  it("calcula ST MVA 30%", () => { const r = calcularST({ valorOperacaoPropria: 1000, mvaPct: 30, aliquotaInternaPct: 18, aliquotaInterestadualPct: 12, produtoST: true }); expect(r.baseST).toBeCloseTo(1300, 1); expect(r.valorST).toBeCloseTo(114, 1); });
  it("nao gera ST negativo", () => { const r = calcularST({ valorOperacaoPropria: 1000, mvaPct: 5, aliquotaInternaPct: 7, aliquotaInterestadualPct: 18, produtoST: true }); expect(r.valorST).toBe(0); });
});
