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
