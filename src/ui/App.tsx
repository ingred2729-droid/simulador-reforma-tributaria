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
