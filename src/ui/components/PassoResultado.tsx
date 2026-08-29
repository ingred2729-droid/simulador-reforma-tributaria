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
