import { describe, it, expect } from "vitest";
import { calcularPartilhaIBS } from "../partilha-ibs";
describe("Partilha IBS", () => {
  it("SP 60/40", () => { const r = calcularPartilhaIBS("SP", 15.9, 1000000); expect(r.valorEstado).toBeCloseTo(95400, 0); expect(r.valorMunicipio).toBeCloseTo(63600, 0); });
  it("DF 100/0", () => { const r = calcularPartilhaIBS("DF", 15.9, 1000000); expect(r.valorEstado).toBeCloseTo(159000, 0); expect(r.valorMunicipio).toBe(0); });
});
