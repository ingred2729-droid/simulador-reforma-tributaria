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
