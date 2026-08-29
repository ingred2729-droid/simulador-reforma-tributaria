import { describe, it, expect } from "vitest";
import { calcularItens, consolidar, ItemSimulacao } from "../itens";
import { EmpresaInput, ParamsNormativos } from "../tipos";
const emp: EmpresaInput = { faturamentoMensal: 0, uf: "SP", municipio: "SP", cnae: "4711-1/01", regimeAtual: "LUCRO_PRESUMIDO", tipoOperacao: "VENDA_BEM", margemDesejadaPct: 10, insumosPct: 50, servicosPct: 10, aluguelPct: 5, fretePct: 3, bensCapitalPct: 2 };
const params: ParamsNormativos = { aliquotaIVA: 26.5, splitIbsPct: 60, splitCbsPct: 40, ano: 2033, cronograma: { fase: "vigencia_plena", ibsPct: 100, cbsPct: 100, icmsPct: 0, issPct: 0, pisCofinsIpiVigentes: false } };
describe("Multi-item", () => {
  it("soma cargas", () => {
    const itens: ItemSimulacao[] = [{ id: "1", descricao: "A", tipo: "produto", valorMensal: 50000 }, { id: "2", descricao: "B", tipo: "produto", valorMensal: 30000 }, { id: "3", descricao: "C", tipo: "servico", valorMensal: 20000 }];
    const r = calcularItens(emp, itens, params); expect(r.length).toBe(3);
    const c = consolidar(r); expect(c.totalPos.total).toBeGreaterThan(0);
  });
  it("reduced rate por item", () => {
    const itens: ItemSimulacao[] = [{ id: "1", descricao: "P", tipo: "produto", valorMensal: 50000, regimeEspecifico: "padrao" }, { id: "2", descricao: "R", tipo: "produto", valorMensal: 50000, regimeEspecifico: "reduced_rate", aliquotaEspecial: 0 }];
    const r = calcularItens(emp, itens, params); expect(r[1].cargaPosReforma.total).toBeLessThan(r[0].cargaPosReforma.total);
  });
});
