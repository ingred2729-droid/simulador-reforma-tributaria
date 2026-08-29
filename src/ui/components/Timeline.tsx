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
