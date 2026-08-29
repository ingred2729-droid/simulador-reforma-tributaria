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
