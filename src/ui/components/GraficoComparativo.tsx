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
