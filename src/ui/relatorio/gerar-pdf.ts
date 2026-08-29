import jsPDF from "jspdf";
import autoTable from "jspdf-autotable";
import { ResultadoSimulacao, EmpresaInput } from "@motor/tipos";
const fmt = (v: number) => v.toLocaleString("pt-BR", { style: "currency", currency: "BRL" });
export function gerarRelatorioPDF(resultado: ResultadoSimulacao, empresa: EmpresaInput, evolucao: ResultadoSimulacao[]) {
  const doc = new jsPDF({ unit: "pt", format: "a4" });
  const hoje = new Date().toLocaleDateString("pt-BR");
  doc.setFillColor(15, 23, 42); doc.rect(0, 0, 595, 80, "F");
  doc.setTextColor(255, 255, 255); doc.setFontSize(16); doc.text("Relatorio de Simulacao Tributaria", 40, 35);
  doc.setFontSize(10); doc.text("Reforma Tributaria - EC 132/2023 - LC 214/2025", 40, 55); doc.text(`Data: ${hoje}`, 500, 55);
  doc.setTextColor(0, 0, 0); doc.setFontSize(12); doc.text("1. Dados da empresa", 40, 110);
  autoTable(doc, { startY: 120, head: [["Campo", "Valor"]], body: [["Faturamento mensal", fmt(empresa.faturamentoMensal)], ["Faturamento anual", fmt(empresa.faturamentoMensal * 12)], ["UF/Municipio", `${empresa.uf}/${empresa.municipio}`], ["CNAE", empresa.cnae], ["Regime", empresa.regimeAtual.replace(/_/g, " ")], ["Operacao", empresa.tipoOperacao.replace(/_/g, " ")], ["Margem", `${empresa.margemDesejadaPct}%`]], theme: "striped", headStyles: { fillColor: [59, 130, 246] } });
  const y1 = (doc as any).lastAutoTable.finalY + 20;
  doc.setFontSize(12); doc.text(`2. Resultado comparativo - ${resultado.ano}`, 40, y1);
  autoTable(doc, { startY: y1 + 10, head: [["Indicador", "Atual", "Pos-reforma", "Diferenca"]], body: [["Carga total", fmt(resultado.regimeAtual.total), fmt(resultado.posReforma.total), fmt(resultado.diferencial)], ["% faturamento", `${resultado.regimeAtual.totalPct.toFixed(2)}%`, `${resultado.posReforma.totalPct.toFixed(2)}%`, `${resultado.diferencialPct.toFixed(2)}%`], ["Preco final", "-", fmt(resultado.precoFinalConsumidor), "-"], ["Margem liquida", "-", `${resultado.margemLiquidaPct.toFixed(2)}%`, "-"]], theme: "striped", headStyles: { fillColor: [59, 130, 246] } });
  const y2 = (doc as any).lastAutoTable.finalY + 20; doc.setFontSize(12); doc.text("3. Composicao - Regime atual", 40, y2);
  autoTable(doc, { startY: y2 + 10, head: [["Tributo", "Valor", "%"]], body: Object.entries(resultado.regimeAtual.tributos).map(([k, v]) => [k.replace(/_/g, " ").toUpperCase(), fmt(v), `${((v / resultado.regimeAtual.total) * 100).toFixed(1)}%`]), theme: "striped", headStyles: { fillColor: [100, 116, 139] } });
  const y3 = (doc as any).lastAutoTable.finalY + 20; doc.setFontSize(12); doc.text("4. Composicao - Pos-reforma", 40, y3);
  autoTable(doc, { startY: y3 + 10, head: [["Tributo", "Valor", "%"]], body: Object.entries(resultado.posReforma.tributos).map(([k, v]) => [k.replace(/_/g, " ").toUpperCase(), fmt(v), `${((v / Math.abs(resultado.posReforma.total)) * 100).toFixed(1)}%`]), theme: "striped", headStyles: { fillColor: [59, 130, 246] } });
  doc.addPage(); doc.setFontSize(16); doc.setTextColor(255, 255, 255); doc.setFillColor(15, 23, 42); doc.rect(0, 0, 595, 60, "F"); doc.text("Evolucao 2026-2033", 40, 35);
  doc.setTextColor(0, 0, 0); autoTable(doc, { startY: 80, head: [["Ano", "Atual", "Pos-reforma", "Dif. (R$)", "Dif. (%)"]], body: evolucao.map(r => [r.ano, fmt(r.regimeAtual.total), fmt(r.posReforma.total), fmt(r.diferencial), `${r.diferencialPct.toFixed(2)}%`]), theme: "striped", headStyles: { fillColor: [59, 130, 246] } });
  const y4 = (doc as any).lastAutoTable.finalY + 30; doc.setFontSize(9); doc.setTextColor(100, 116, 139);
  doc.text("Ferramenta educacional - nao substitui consulta profissional. Base: EC 132/2023, LC 214/2025, Decreto 12.955/2026.", 40, y4, { maxWidth: 515 });
  doc.save(`simulacao-${empresa.cnae}-${resultado.ano}.pdf`);
}
