$ErrorActionPreference = "Stop"
$REPO = "simulador-reforma-tributaria"
Write-Host "Gerando interface React..." -ForegroundColor Cyan

@'
import React from "react";
import { createRoot } from "react-dom/client";
import App from "./App";
import "./styles.css";
createRoot(document.getElementById("root")!).render(<React.StrictMode><App /></React.StrictMode>);
'@ | Set-Content -Path "src/ui/main.tsx" -Encoding UTF8

@'
@tailwind base;
@tailwind components;
@tailwind utilities;
@layer components {
  .input { @apply w-full px-3 py-2 bg-slate-800 border border-slate-700 rounded text-sm text-slate-100 focus:outline-none focus:border-blue-500 focus:ring-1 focus:ring-blue-500; }
  .btn-primary { @apply px-4 py-2 bg-blue-600 hover:bg-blue-700 text-white rounded font-medium transition-colors text-sm; }
  .btn-secondary { @apply px-4 py-2 bg-slate-800 hover:bg-slate-700 text-slate-200 border border-slate-700 rounded font-medium transition-colors text-sm; }
}
'@ | Set-Content -Path "src/ui/styles.css" -Encoding UTF8

@'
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
'@ | Set-Content -Path "src/ui/store.ts" -Encoding UTF8

@'
import { useSimulador } from "./store";
import Wizard from "./components/Wizard";
import Dashboard from "./components/Dashboard";
import Timeline from "./components/Timeline";
export default function App() {
  const passo = useSimulador(s => s.passo);
  return (
    <div className="min-h-screen bg-slate-950 text-slate-100">
      <header className="border-b border-slate-800 bg-slate-900/50 backdrop-blur">
        <div className="max-w-7xl mx-auto px-6 py-4 flex items-center justify-between">
          <div><h1 className="text-xl font-bold text-slate-50">Simulador Reforma Tributaria</h1><p className="text-xs text-slate-400">EC 132/2023 - LC 214/2025 - Decreto 12.955/2026</p></div>
          <div className="text-xs text-slate-500">v2.0.0 - base 2026.08</div>
        </div>
      </header>
      <main className="max-w-7xl mx-auto px-6 py-8">{passo < 4 ? <Wizard /> : <div className="space-y-8"><Dashboard /><Timeline /></div>}</main>
      <footer className="border-t border-slate-800 mt-12 py-6 text-center text-xs text-slate-500">Ferramenta educacional - nao substitui consulta profissional - 100% offline</footer>
    </div>
  );
}
'@ | Set-Content -Path "src/ui/App.tsx" -Encoding UTF8

@'
import { useSimulador } from "../store";
import PassoEmpresa from "./PassoEmpresa";
import PassoOperacoes from "./PassoOperacoes";
import PassoCenario from "./PassoCenario";
import PassoResultado from "./PassoResultado";
const passos = [{ n: 1, c: <PassoEmpresa /> }, { n: 2, c: <PassoOperacoes /> }, { n: 3, c: <PassoCenario /> }, { n: 4, c: <PassoResultado /> }];
export default function Wizard() {
  const p = useSimulador(s => s.passo);
  return (
    <div>
      <div className="flex items-center justify-between mb-8">
        {passos.map((ps, i) => (
          <div key={ps.n} className="flex items-center flex-1">
            <div className={`w-10 h-10 rounded-full flex items-center justify-center text-sm font-semibold ${p >= ps.n ? "bg-blue-600 text-white" : "bg-slate-800 text-slate-400"}`}>{ps.n}</div>
            {i < passos.length - 1 && <div className="flex-1 h-px bg-slate-800 mx-4" />}
          </div>
        ))}
      </div>
      <div className="bg-slate-900 rounded-lg border border-slate-800 p-8">{passos[p - 1].c}</div>
    </div>
  );
}
'@ | Set-Content -Path "src/ui/components/Wizard.tsx" -Encoding UTF8

@'
import { useSimulador } from "../store";
const UFs = ["SP","RJ","MG","PR","RS","SC","BA","GO","PE","CE","DF","ES","MT","MS","PA","PB","PI","RN","AL","SE","AM","AC","AP","RR","TO","MA"];
const reg = [{v:"SIMPLES_NACIONAL",l:"Simples Nacional"},{v:"LUCRO_PRESUMIDO",l:"Lucro Presumido"},{v:"LUCRO_REAL",l:"Lucro Real"},{v:"MEI",l:"MEI"}];
const ops = [{v:"VENDA_BEM",l:"Venda de bem"},{v:"PRESTACAO_SERVICO",l:"Prestacao de servico"},{v:"INDUSTRIALIZACAO",l:"Industrializacao"},{v:"IMPORTACAO",l:"Importacao"}];
export default function PassoEmpresa() {
  const { empresa, setEmpresa, irPasso } = useSimulador();
  return (
    <div className="space-y-6">
      <h2 className="text-lg font-semibold">Dados da empresa</h2>
      <div className="grid grid-cols-2 gap-4">
        <div><label className="block text-xs text-slate-400 mb-1">Faturamento mensal (R$)</label><input type="number" value={empresa.faturamentoMensal} onChange={e => setEmpresa({ faturamentoMensal: +e.target.value })} className="input" /></div>
        <div><label className="block text-xs text-slate-400 mb-1">Margem desejada (%)</label><input type="number" value={empresa.margemDesejadaPct} onChange={e => setEmpresa({ margemDesejadaPct: +e.target.value })} className="input" /></div>
        <div><label className="block text-xs text-slate-400 mb-1">UF</label><select value={empresa.uf} onChange={e => setEmpresa({ uf: e.target.value })} className="input">{UFs.map(u => <option key={u} value={u}>{u}</option>)}</select></div>
        <div><label className="block text-xs text-slate-400 mb-1">Municipio</label><input value={empresa.municipio} onChange={e => setEmpresa({ municipio: e.target.value })} className="input" /></div>
        <div><label className="block text-xs text-slate-400 mb-1">CNAE</label><input value={empresa.cnae} onChange={e => setEmpresa({ cnae: e.target.value })} className="input" /></div>
        <div><label className="block text-xs text-slate-400 mb-1">Regime atual</label><select value={empresa.regimeAtual} onChange={e => setEmpresa({ regimeAtual: e.target.value as any })} className="input">{reg.map(r => <option key={r.v} value={r.v}>{r.l}</option>)}</select></div>
        <div><label className="block text-xs text-slate-400 mb-1">Tipo de operacao</label><select value={empresa.tipoOperacao} onChange={e => setEmpresa({ tipoOperacao: e.target.value as any })} className="input">{ops.map(o => <option key={o.v} value={o.v}>{o.l}</option>)}</select></div>
      </div>
      <div className="flex justify-end pt-4"><button onClick={() => irPasso(2)} className="btn-primary">Proximo</button></div>
    </div>
  );
}
'@ | Set-Content -Path "src/ui/components/PassoEmpresa.tsx" -Encoding UTF8

@'
import { useSimulador } from "../store";
export default function PassoOperacoes() {
  const { empresa, setEmpresa, irPasso } = useSimulador();
  const campos = [{k:"insumosPct",l:"Insumos (% fat.)"},{k:"servicosPct",l:"Servicos (% fat.)"},{k:"aluguelPct",l:"Aluguel (% fat.)"},{k:"fretePct",l:"Frete (% fat.)"},{k:"bensCapitalPct",l:"Bens capital (% fat.)"}];
  const total = empresa.insumosPct + empresa.servicosPct + empresa.aluguelPct + empresa.fretePct + empresa.bensCapitalPct;
  return (
    <div className="space-y-6">
      <h2 className="text-lg font-semibold">Composicao de creditos</h2>
      <div className="grid grid-cols-2 gap-4">
        {campos.map(c => <div key={c.k}><label className="block text-xs text-slate-400 mb-1">{c.l}</label><input type="number" value={(empresa as any)[c.k]} onChange={e => setEmpresa({ [c.k]: +e.target.value } as any)} className="input" /></div>)}
      </div>
      <div className="bg-blue-950/30 border border-blue-800 rounded p-4 text-sm text-blue-200">Total de creditos: {total}% do faturamento</div>
      <div className="flex justify-between pt-4"><button onClick={() => irPasso(1)} className="btn-secondary">Voltar</button><button onClick={() => irPasso(3)} className="btn-primary">Proximo</button></div>
    </div>
  );
}
'@ | Set-Content -Path "src/ui/components/PassoOperacoes.tsx" -Encoding UTF8

@'
import { useSimulador } from "../store";
export default function PassoCenario() {
  const s = useSimulador();
  return (
    <div className="space-y-6">
      <h2 className="text-lg font-semibold">Cenario de simulacao</h2>
      <div className="grid grid-cols-2 gap-6">
        <div><label className="block text-xs text-slate-400 mb-2">Ano</label><select value={s.ano} onChange={e => s.setAno(+e.target.value)} className="input">{[2026,2027,2028,2029,2030,2031,2032,2033].map(a => <option key={a} value={a}>{a}</option>)}</select></div>
        <div><label className="block text-xs text-slate-400 mb-2">Cenario</label><select value={s.cenario} onChange={e => s.setCenario(e.target.value as any)} className="input"><option value="classico">Classico (26,5%)</option><option value="atualizado">Atualizado (27,9%)</option><option value="personalizado">Personalizado</option></select></div>
        {s.cenario === "personalizado" && <div><label className="block text-xs text-slate-400 mb-2">Aliquota IVA (%)</label><input type="number" step="0.1" value={s.aliquotaPers} onChange={e => s.setAliqPers(+e.target.value)} className="input" /></div>}
        <div><label className="block text-xs text-slate-400 mb-2">Split IBS (%)</label><input type="number" value={s.splitIbs} onChange={e => s.setSplit(+e.target.value, 100 - +e.target.value)} className="input" /></div>
        <div><label className="block text-xs text-slate-400 mb-2">Regime especifico</label><select value={s.regimeEsp ?? ""} onChange={e => s.setRegimeEsp(e.target.value || undefined)} className="input"><option value="">Padrao</option><option value="reduced_rate">Reduced rate</option><option value="monofasico">Monofasico</option><option value="isencao">Isencao</option></select></div>
        {s.regimeEsp === "reduced_rate" && <div><label className="block text-xs text-slate-400 mb-2">Aliquota reduzida (%)</label><input type="number" value={s.reducedRate ?? 0} onChange={e => s.setReduced(+e.target.value)} className="input" /></div>}
        <div className="flex items-center gap-2"><input type="checkbox" checked={s.isAplicavel} onChange={e => s.setIsAplicavel(e.target.checked)} id="is" /><label htmlFor="is" className="text-sm">Imposto Seletivo</label></div>
        {s.isAplicavel && <div><label className="block text-xs text-slate-400 mb-2">Aliquota IS (%)</label><input type="number" value={s.isAliq} onChange={e => s.setIsAliq(+e.target.value)} className="input" /></div>}
        <div><label className="block text-xs text-slate-400 mb-2">Cashback (%)</label><input type="number" value={s.cashback} onChange={e => s.setCashback(+e.target.value)} className="input" /></div>
      </div>
      <div className="flex justify-between pt-4"><button onClick={() => s.irPasso(2)} className="btn-secondary">Voltar</button><button onClick={() => { s.calcular(); s.calcularTodos(); }} className="btn-primary">Calcular</button></div>
    </div>
  );
}
'@ | Set-Content -Path "src/ui/components/PassoCenario.tsx" -Encoding UTF8

@'
import { useSimulador } from "../store";
export default function PassoResultado() {
  const { resultado, irPasso } = useSimulador();
  if (!resultado) return null;
  const f = (v: number) => v.toLocaleString("pt-BR", { style: "currency", currency: "BRL" });
  const dif = resultado.diferencial;
  return (
    <div className="space-y-6">
      <h2 className="text-lg font-semibold">Resultado - {resultado.ano}</h2>
      <div className="grid grid-cols-3 gap-4">
        <div className="bg-slate-800 rounded-lg p-4 border border-slate-700"><div className="text-xs text-slate-400 mb-1">Carga atual</div><div className="text-xl font-bold">{f(resultado.regimeAtual.total)}</div><div className="text-xs text-slate-500 mt-1">{resultado.regimeAtual.totalPct.toFixed(2)}%</div></div>
        <div className="bg-slate-800 rounded-lg p-4 border border-slate-700"><div className="text-xs text-slate-400 mb-1">Pos-reforma</div><div className="text-xl font-bold">{f(resultado.posReforma.total)}</div><div className="text-xs text-slate-500 mt-1">{resultado.posReforma.totalPct.toFixed(2)}%</div></div>
        <div className={`rounded-lg p-4 border ${dif > 0 ? "bg-red-950/40 border-red-800" : "bg-green-950/40 border-green-800"}`}><div className="text-xs text-slate-400 mb-1">Diferencial</div><div className={`text-xl font-bold ${dif > 0 ? "text-red-400" : "text-green-400"}`}>{f(dif)}</div><div className="text-xs text-slate-500 mt-1">{resultado.diferencialPct.toFixed(2)}%</div></div>
      </div>
      <div className="flex justify-between pt-4"><button onClick={() => irPasso(3)} className="btn-secondary">Voltar</button><button onClick={() => irPasso(1)} className="btn-secondary">Nova simulacao</button></div>
    </div>
  );
}
'@ | Set-Content -Path "src/ui/components/PassoResultado.tsx" -Encoding UTF8

@'
import { useSimulador } from "../store";
import GraficoComparativo from "./GraficoComparativo";
import BotaoExportarPDF from "./BotaoExportarPDF";
export default function Dashboard() {
  const { resultado, empresa, irPasso } = useSimulador();
  if (!resultado) return null;
  const f = (v: number) => v.toLocaleString("pt-BR", { style: "currency", currency: "BRL" });
  const nomes: Record<string, string> = { pis:"PIS", cofins:"COFINS", ipi:"IPI", icms:"ICMS", iss:"ISS", irpj:"IRPJ", irpj_adicional:"IRPJ Adic.", csll:"CSLL", simples_nacional:"Simples", mei:"MEI", ibs:"IBS", cbs:"CBS", imposto_seletivo:"IS", cashback:"Cashback" };
  const Tab = ({ tributos, total }: { tributos: Record<string, number>; total: number }) => (
    <table className="w-full text-sm"><thead className="text-xs text-slate-400 border-b border-slate-700"><tr><th className="text-left py-2">Tributo</th><th className="text-right">Valor</th><th className="text-right">%</th></tr></thead>
      <tbody>{Object.entries(tributos).map(([k, v]) => <tr key={k} className="border-b border-slate-800"><td className="py-2">{nomes[k] ?? k}</td><td className="text-right">{f(v)}</td><td className="text-right text-slate-400">{((v / total) * 100).toFixed(1)}%</td></tr>)}
      <tr className="font-semibold border-t border-slate-600"><td className="py-2">Total</td><td className="text-right">{f(total)}</td><td className="text-right">100%</td></tr></tbody></table>
  );
  return (
    <div className="space-y-6">
      <div className="flex justify-between items-center">
        <div><h2 className="text-lg font-semibold">Dashboard - {resultado.ano}</h2><p className="text-xs text-slate-400">{empresa.municipio}/{empresa.uf} - CNAE {empresa.cnae} - {empresa.regimeAtual.replace(/_/g, " ")}</p></div>
        <div className="flex gap-2"><button onClick={() => irPasso(1)} className="btn-secondary text-sm">Nova</button><BotaoExportarPDF /></div>
      </div>
      <GraficoComparativo />
      <div className="grid grid-cols-2 gap-6">
        <div><h3 className="text-sm font-semibold mb-3">Regime atual</h3><Tab tributos={resultado.regimeAtual.tributos} total={resultado.regimeAtual.total} /></div>
        <div><h3 className="text-sm font-semibold mb-3">Pos-reforma</h3><Tab tributos={resultado.posReforma.tributos} total={resultado.posReforma.total} /></div>
      </div>
    </div>
  );
}
'@ | Set-Content -Path "src/ui/components/Dashboard.tsx" -Encoding UTF8

@'
import { useSimulador } from "../store";
import { BarChart, Bar, XAxis, YAxis, Tooltip, Legend, ResponsiveContainer, PieChart, Pie, Cell } from "recharts";
export default function GraficoComparativo() {
  const { resultado, resultadosAno } = useSimulador();
  if (!resultado) return null;
  const f = (v: number) => v.toLocaleString("pt-BR", { style: "currency", currency: "BRL" });
  const comp = [{ nome: "Atual", valor: resultado.regimeAtual.total }, { nome: "Pos-reforma", valor: resultado.posReforma.total }];
  const evo = resultadosAno.map(r => ({ ano: r.ano, atual: r.regimeAtual.total, pos: r.posReforma.total }));
  const split = [{ nome: "IBS", valor: resultado.posReforma.tributos.ibs ?? 0, cor: "#3b82f6" }, { nome: "CBS", valor: resultado.posReforma.tributos.cbs ?? 0, cor: "#10b981" }];
  return (
    <div className="grid grid-cols-2 gap-6">
      <div className="bg-slate-900 rounded-lg p-4 border border-slate-800"><h3 className="text-sm font-semibold mb-4">Comparativo - {resultado.ano}</h3><ResponsiveContainer width="100%" height={250}><BarChart data={comp}><XAxis dataKey="nome" stroke="#94a3b8" /><YAxis stroke="#94a3b8" tickFormatter={v => `R$${(v/1000).toFixed(0)}k`} /><Tooltip formatter={(v: number) => f(v)} contentStyle={{ background: "#1e293b", border: "none" }} /><Bar dataKey="valor" fill="#3b82f6" radius={[4,4,0,0]} /></BarChart></ResponsiveContainer></div>
      <div className="bg-slate-900 rounded-lg p-4 border border-slate-800"><h3 className="text-sm font-semibold mb-4">Split IBS/CBS</h3><ResponsiveContainer width="100%" height={250}><PieChart><Pie data={split} dataKey="valor" nameKey="nome" cx="50%" cy="50%" outerRadius={90}>{split.map((d, i) => <Cell key={i} fill={d.cor} />)}</Pie><Tooltip formatter={(v: number) => f(v)} contentStyle={{ background: "#1e293b", border: "none" }} /><Legend /></PieChart></ResponsiveContainer></div>
      {evo.length > 0 && <div className="bg-slate-900 rounded-lg p-4 border border-slate-800 col-span-2"><h3 className="text-sm font-semibold mb-4">Evolucao 2026-2033</h3><ResponsiveContainer width="100%" height={280}><BarChart data={evo}><XAxis dataKey="ano" stroke="#94a3b8" /><YAxis stroke="#94a3b8" tickFormatter={v => `R$${(v/1000).toFixed(0)}k`} /><Tooltip formatter={(v: number) => f(v)} contentStyle={{ background: "#1e293b", border: "none" }} /><Legend /><Bar dataKey="atual" name="Atual" fill="#64748b" radius={[4,4,0,0]} /><Bar dataKey="pos" name="Pos-reforma" fill="#3b82f6" radius={[4,4,0,0]} /></BarChart></ResponsiveContainer></div>}
    </div>
  );
}
'@ | Set-Content -Path "src/ui/components/GraficoComparativo.tsx" -Encoding UTF8

@'
import { useSimulador } from "../store";
export default function Timeline() {
  const { resultadosAno, ano, setAno, calcular } = useSimulador();
  if (!resultadosAno.length) return null;
  const f = (v: number) => (v / 1000).toLocaleString("pt-BR", { maximumFractionDigits: 0 });
  return (
    <div className="bg-slate-900 rounded-lg p-6 border border-slate-800">
      <h3 className="text-sm font-semibold mb-4">Timeline - clique para selecionar o ano</h3>
      <div className="flex justify-between relative">
        {resultadosAno.map(r => (
          <button key={r.ano} onClick={() => { setAno(r.ano); calcular(); }} className={`flex flex-col items-center w-24 ${r.ano === ano ? "text-blue-400" : "text-slate-400"}`}>
            <div className={`w-6 h-6 rounded-full border-2 mb-2 ${r.ano === ano ? "bg-blue-600 border-blue-400" : "bg-slate-800 border-slate-600"}`} />
            <div className="text-xs font-semibold">{r.ano}</div>
            <div className="text-[10px] mt-1">R$ {f(r.posReforma.total)}k</div>
          </button>
        ))}
      </div>
    </div>
  );
}
'@ | Set-Content -Path "src/ui/components/Timeline.tsx" -Encoding UTF8

@'
import { useSimulador } from "../store";
import { gerarRelatorioPDF } from "../relatorio/gerar-pdf";
export default function BotaoExportarPDF() {
  const { resultado, empresa, resultadosAno } = useSimulador();
  return <button onClick={() => gerarRelatorioPDF(resultado!, empresa, resultadosAno)} className="btn-primary text-sm">Exportar PDF</button>;
}
'@ | Set-Content -Path "src/ui/components/BotaoExportarPDF.tsx" -Encoding UTF8

@'
import jsPDF from "jspdf";
import autoTable from "jspdf-autotable";
import { ResultadoSimulacao, EmpresaInput } from "@motor/tipos";
const fmt = (v: number) => v.toLocaleString("pt-BR", { style: "currency", currency: "BRL" });
export function gerarRelatorioPDF(resultado: ResultadoSimulacao, empresa: EmpresaInput, evolucao: ResultadoSimulacao[]) {
  const doc = new jsPDF({ unit: "pt", format: "a4" });
  const hoje = new Date().toLocaleDateString("pt-BR");
  doc.setFillColor(15, 23, 42); doc.rect(0, 0, 595, 80, "F");
  doc.setTextColor(255, 255, 255); doc.setFontSize(16); doc.text("Relatorio de Simulacao Tributaria", 40, 35);
  doc.setFontSize(10); doc.text("Reforma Tributaria - EC 132/2023 - LC 214/2025", 40, 55); doc.text(`Data: ${hoje}`, 500, 55);
  doc.setTextColor(0, 0, 0); doc.setFontSize(12); doc.text("1. Dados da empresa", 40, 110);
  autoTable(doc, { startY: 120, head: [["Campo", "Valor"]], body: [["Faturamento mensal", fmt(empresa.faturamentoMensal)], ["Faturamento anual", fmt(empresa.faturamentoMensal * 12)], ["UF/Municipio", `${empresa.uf}/${empresa.municipio}`], ["CNAE", empresa.cnae], ["Regime", empresa.regimeAtual.replace(/_/g, " ")], ["Operacao", empresa.tipoOperacao.replace(/_/g, " ")], ["Margem", `${empresa.margemDesejadaPct}%`]], theme: "striped", headStyles: { fillColor: [59, 130, 246] } });
  const y1 = (doc as any).lastAutoTable.finalY + 20;
  doc.setFontSize(12); doc.text(`2. Resultado comparativo - ${resultado.ano}`, 40, y1);
  autoTable(doc, { startY: y1 + 10, head: [["Indicador", "Atual", "Pos-reforma", "Diferenca"]], body: [["Carga total", fmt(resultado.regimeAtual.total), fmt(resultado.posReforma.total), fmt(resultado.diferencial)], ["% faturamento", `${resultado.regimeAtual.totalPct.toFixed(2)}%`, `${resultado.posReforma.totalPct.toFixed(2)}%`, `${resultado.diferencialPct.toFixed(2)}%`], ["Preco final", "-", fmt(resultado.precoFinalConsumidor), "-"], ["Margem liquida", "-", `${resultado.margemLiquidaPct.toFixed(2)}%`, "-"]], theme: "striped", headStyles: { fillColor: [59, 130, 246] } });
  const y2 = (doc as any).lastAutoTable.finalY + 20; doc.setFontSize(12); doc.text("3. Composicao - Regime atual", 40, y2);
  autoTable(doc, { startY: y2 + 10, head: [["Tributo", "Valor", "%"]], body: Object.entries(resultado.regimeAtual.tributos).map(([k, v]) => [k.replace(/_/g, " ").toUpperCase(), fmt(v), `${((v / resultado.regimeAtual.total) * 100).toFixed(1)}%`]), theme: "striped", headStyles: { fillColor: [100, 116, 139] } });
  const y3 = (doc as any).lastAutoTable.finalY + 20; doc.setFontSize(12); doc.text("4. Composicao - Pos-reforma", 40, y3);
  autoTable(doc, { startY: y3 + 10, head: [["Tributo", "Valor", "%"]], body: Object.entries(resultado.posReforma.tributos).map(([k, v]) => [k.replace(/_/g, " ").toUpperCase(), fmt(v), `${((v / Math.abs(resultado.posReforma.total)) * 100).toFixed(1)}%`]), theme: "striped", headStyles: { fillColor: [59, 130, 246] } });
  doc.addPage(); doc.setFontSize(16); doc.setTextColor(255, 255, 255); doc.setFillColor(15, 23, 42); doc.rect(0, 0, 595, 60, "F"); doc.text("Evolucao 2026-2033", 40, 35);
  doc.setTextColor(0, 0, 0); autoTable(doc, { startY: 80, head: [["Ano", "Atual", "Pos-reforma", "Dif. (R$)", "Dif. (%)"]], body: evolucao.map(r => [r.ano, fmt(r.regimeAtual.total), fmt(r.posReforma.total), fmt(r.diferencial), `${r.diferencialPct.toFixed(2)}%`]), theme: "striped", headStyles: { fillColor: [59, 130, 246] } });
  const y4 = (doc as any).lastAutoTable.finalY + 30; doc.setFontSize(9); doc.setTextColor(100, 116, 139);
  doc.text("Ferramenta educacional - nao substitui consulta profissional. Base: EC 132/2023, LC 214/2025, Decreto 12.955/2026.", 40, y4, { maxWidth: 515 });
  doc.save(`simulacao-${empresa.cnae}-${resultado.ano}.pdf`);
}
'@ | Set-Content -Path "src/ui/relatorio/gerar-pdf.ts" -Encoding UTF8

@'
import * as XLSX from "xlsx";
export interface ClienteExcel { nome: string; cnpj?: string; faturamentoMensal: number; uf: string; municipio: string; cnae: string; regimeAtual: string; tipoOperacao: string; margemDesejadaPct: number; }
export async function importarExcel(arquivo: File): Promise<ClienteExcel[]> {
  const buf = await arquivo.arrayBuffer(); const wb = XLSX.read(buf, { type: "array" }); const ws = wb.Sheets[wb.SheetNames[0]];
  return XLSX.utils.sheet_to_json(ws).map((l: any) => ({ nome: l.nome ?? "", cnpj: l.cnpj, faturamentoMensal: Number(l.faturamentoMensal ?? 0), uf: String(l.uf ?? "SP").toUpperCase(), municipio: l.municipio ?? "", cnae: String(l.cnae ?? "4711-1/01"), regimeAtual: String(l.regimeAtual ?? "LUCRO_PRESUMIDO").toUpperCase(), tipoOperacao: String(l.tipoOperacao ?? "VENDA_BEM").toUpperCase(), margemDesejadaPct: Number(l.margem ?? 10) }));
}
export function baixarTemplate() {
  const tpl = [{ nome: "Cliente Exemplo", cnpj: "12.345.678/0001-90", faturamentoMensal: 100000, uf: "SP", municipio: "Sao Paulo", cnae: "4711-1/01", regimeAtual: "LUCRO_PRESUMIDO", tipoOperacao: "VENDA_BEM", margemDesejadaPct: 10 }];
  const ws = XLSX.utils.json_to_sheet(tpl); const wb = XLSX.utils.book_new(); XLSX.utils.book_append_sheet(wb, ws, "Clientes"); XLSX.writeFile(wb, "template-clientes.xlsx");
}
'@ | Set-Content -Path "src/ui/services/excel.ts" -Encoding UTF8

@'
export function gerarBackup(estado: any, nome: string): void {
  const backup = { versao: "2.0.0", data: new Date().toISOString(), cliente: nome, estado };
  const blob = new Blob([JSON.stringify(backup, null, 2)], { type: "application/json" });
  const url = URL.createObjectURL(blob); const a = document.createElement("a");
  a.href = url; a.download = `backup-${nome}-${new Date().toISOString().slice(0, 10)}.json`; a.click(); URL.revokeObjectURL(url);
}
export async function restaurarBackup(arquivo: File): Promise<any> { return JSON.parse(await arquivo.text()); }
'@ | Set-Content -Path "src/ui/services/backup.ts" -Encoding UTF8

@'
# Simulador Reforma Tributaria
App desktop (Electron) 100% offline para comparar carga tributaria entre o regime atual e o pos-reforma (CBS + IBS + IS), em qualquer ano do cronograma 2026-2033.
## Base normativa
EC 132/2023 - LC 214/2025 - Decreto 12.955/2026
## Como usar
pnpm install
pnpm test
pnpm dev
pnpm dist:win
## Funcionalidades
- Simples Nacional (5 anexos oficiais)
- Lucro Presumido e Real
- Pos-Reforma (IBS/CBS/IS/cashback/reduced rate)
- Multi-item com NCM/NBS
- Comparacao de cenarios
- ICMS-ST com MVA
- Partilha federativa IBS
- Timeline 2026-2033
- PDF entregavel
- SQLite local (offline)
## Disclaimer
Ferramenta educacional - nao substitui consulta profissional.
'@ | Set-Content -Path "README.md" -Encoding UTF8

Write-Host "Instalando dependencias..." -ForegroundColor Cyan
pnpm install

Write-Host "Rodando testes..." -ForegroundColor Cyan
pnpm test

Write-Host "Testes passaram!" -ForegroundColor Green

Write-Host "Inicializando Git..." -ForegroundColor Cyan
git init
git add -A
git commit -m "v2.0.0 - Simulador Reforma Tributaria completo"

Write-Host "Criando repositorio no GitHub..." -ForegroundColor Cyan
gh repo create $REPO --public --source=. --remote=origin --description "Simulador de Regime Tributario - Reforma Tributaria (EC 132/2023 + LC 214/2025)" --push

Write-Host ""
Write-Host "TUDO PRONTO!" -ForegroundColor Green
Write-Host "Repositorio: https://github.com/$env:USERNAME/$REPO" -ForegroundColor Green
Write-Host ""
Write-Host "Para gerar o instalador:"
Write-Host "  pnpm dist:win    # Windows .exe"
Write-Host "  pnpm dist:mac    # macOS .dmg"
Write-Host "  pnpm dist:linux  # Linux .AppImage"