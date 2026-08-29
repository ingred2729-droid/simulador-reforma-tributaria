import { useSimulador } from "../store";
import { gerarRelatorioPDF } from "../relatorio/gerar-pdf";
export default function BotaoExportarPDF() {
  const { resultado, empresa, resultadosAno } = useSimulador();
  return <button onClick={() => gerarRelatorioPDF(resultado!, empresa, resultadosAno)} className="btn-primary text-sm">Exportar PDF</button>;
}
