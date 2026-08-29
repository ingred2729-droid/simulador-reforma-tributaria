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
