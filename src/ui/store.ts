import { create } from "zustand";
import { EmpresaInput, ParamsNormativos, ResultadoSimulacao } from "@motor/tipos";
import { simular } from "@motor/calculadora";
import { ItemSimulacao, calcularItens, consolidar, ResultadoItem } from "@motor/itens";
import cronJson from "../../params/cronograma-transicao.json";
import aliqJson from "../../params/aliquotas-referencia.json";
interface SimuladorState {
  empresa: EmpresaInput; itens: ItemSimulacao[]; ano: number;
  cenario: "classico" | "atualizado" | "personalizado"; aliquotaPers: number;
  splitIbs: number; splitCbs: number; regimeEsp?: string; reducedRate?: number;
  isAplicavel: boolean; isAliq: number; cashback: number;
  passo: 1|2|3|4; resultado: ResultadoSimulacao | null;
  resultadosAno: ResultadoSimulacao[]; resultadosItens: ResultadoItem[];
  setEmpresa: (p: Partial<EmpresaInput>) => void;
  addItem: (i: ItemSimulacao) => void; updateItem: (id: string, p: Partial<ItemSimulacao>) => void; removeItem: (id: string) => void;
  setAno: (a: number) => void; setCenario: (c: any) => void; setAliqPers: (v: number) => void;
  setSplit: (i: number, c: number) => void; setRegimeEsp: (r?: string) => void; setReduced: (v?: number) => void;
  setIsAplicavel: (v: boolean) => void; setIsAliq: (v: number) => void; setCashback: (v: number) => void;
  irPasso: (p: 1|2|3|4) => void; calcular: () => void; calcularTodos: () => void;
}
function getAliq(cenario: string, pers: number) { return cenario === "personalizado" ? pers : (aliqJson.cenarios as any)[cenario].iva_total; }
function getParams(s: SimuladorState, ano: number): ParamsNormativos {
  const c = (cronJson.anos as any)[ano.toString()];
  return { aliquotaIVA: getAliq(s.cenario, s.aliquotaPers), splitIbsPct: s.splitIbs, splitCbsPct: s.splitCbs, ano, cronograma: { fase: c.fase, ibsPct: c.ibs_pct, cbsPct: c.cbs_pct, icmsPct: c.icms_pct, issPct: c.iss_pct, pisCofinsIpiVigentes: c.pis_cofins_ipi_vigentes ?? false }, regimeEspecifico: s.regimeEsp, reducedRatePct: s.reducedRate, isAplicavel: s.isAplicavel, isAliquotaPct: s.isAliq, cashbackPct: s.cashback };
}
export const useSimulador = create<SimuladorState>((set, get) => ({
  empresa: { faturamentoMensal: 100000, uf: "SP", municipio: "Sao Paulo", cnae: "4711-1/01", regimeAtual: "LUCRO_PRESUMIDO", tipoOperacao: "VENDA_BEM", margemDesejadaPct: 10, insumosPct: 50, servicosPct: 10, aluguelPct: 5, fretePct: 3, bensCapitalPct: 2 },
  itens: [{ id: "1", descricao: "Produto padrao", tipo: "produto", valorMensal: 100000 }],
  ano: 2033, cenario: "classico", aliquotaPers: 26.5, splitIbs: 60, splitCbs: 40,
  isAplicavel: false, isAliq: 0, cashback: 0, passo: 1, resultado: null, resultadosAno: [], resultadosItens: [],
  setEmpresa: (p) => set(s => ({ empresa: { ...s.empresa, ...p } })),
  addItem: (i) => set(s => ({ itens: [...s.itens, i] })),
  updateItem: (id, p) => set(s => ({ itens: s.itens.map(i => i.id === id ? { ...i, ...p } : i) })),
  removeItem: (id) => set(s => ({ itens: s.itens.filter(i => i.id !== id) })),
  setAno: (a) => set({ ano: a }), setCenario: (c) => set({ cenario: c }), setAliqPers: (v) => set({ aliquotaPers: v }),
  setSplit: (i, c) => set({ splitIbs: i, splitCbs: c }), setRegimeEsp: (r) => set({ regimeEsp: r }), setReduced: (v) => set({ reducedRate: v }),
  setIsAplicavel: (v) => set({ isAplicavel: v }), setIsAliq: (v) => set({ isAliq: v }), setCashback: (v) => set({ cashback: v }),
  irPasso: (p) => set({ passo: p }),
  calcular: () => { const s = get(); const params = getParams(s, s.ano); const rItens = calcularItens(s.empresa, s.itens, params); const con = consolidar(rItens); const fat = s.itens.reduce((a, i) => a + i.valorMensal, 0) * 12; const dif = con.totalPos.total - con.totalAtual.total; const res: ResultadoSimulacao = { ano: s.ano, regimeAtual: con.totalAtual, posReforma: con.totalPos, diferencial: dif, diferencialPct: con.totalAtual.total > 0 ? dif / con.totalAtual.total * 100 : 0, precoFinalConsumidor: fat + con.totalPos.total, margemLiquidaPct: s.empresa.margemDesejadaPct, snapshot: params }; set({ resultado: res, resultadosItens: rItens, passo: 4 }); },
  calcularTodos: () => { const s = get(); const anos = [2026,2027,2028,2029,2030,2031,2032,2033]; set({ resultadosAno: anos.map(a => simular(s.empresa, getParams(s, a))) }); },
}));
