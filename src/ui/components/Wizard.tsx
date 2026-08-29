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
