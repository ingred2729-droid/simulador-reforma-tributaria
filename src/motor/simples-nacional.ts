import { EmpresaInput } from "./tipos";
export interface FaixaSimples { limiteInferior: number; limiteSuperior: number; aliquota: number; valorDeduzir: number; }
export type AnexoSimples = "I" | "II" | "III" | "IV" | "V";
const TABELAS: Record<AnexoSimples, FaixaSimples[]> = {
  I: [{limiteInferior:0,limiteSuperior:180000,aliquota:4,valorDeduzir:0},{limiteInferior:180000,limiteSuperior:360000,aliquota:7.3,valorDeduzir:5940},{limiteInferior:360000,limiteSuperior:720000,aliquota:9.5,valorDeduzir:13860},{limiteInferior:720000,limiteSuperior:1800000,aliquota:10.7,valorDeduzir:22500},{limiteInferior:1800000,limiteSuperior:3600000,aliquota:12.5,valorDeduzir:54900},{limiteInferior:3600000,limiteSuperior:4800000,aliquota:15,valorDeduzir:144900}],
  II: [{limiteInferior:0,limiteSuperior:180000,aliquota:4,valorDeduzir:0},{limiteInferior:180000,limiteSuperior:360000,aliquota:7.8,valorDeduzir:6660},{limiteInferior:360000,limiteSuperior:720000,aliquota:10,valorDeduzir:14580},{limiteInferior:720000,limiteSuperior:1800000,aliquota:11.2,valorDeduzir:23220},{limiteInferior:1800000,limiteSuperior:3600000,aliquota:14,valorDeduzir:73920},{limiteInferior:3600000,limiteSuperior:4800000,aliquota:17,valorDeduzir:181500}],
  III: [{limiteInferior:0,limiteSuperior:180000,aliquota:6,valorDeduzir:0},{limiteInferior:180000,limiteSuperior:360000,aliquota:8.21,valorDeduzir:3978},{limiteInferior:360000,limiteSuperior:720000,aliquota:10,valorDeduzir:10422},{limiteInferior:720000,limiteSuperior:1800000,aliquota:11,valorDeduzir:17622},{limiteInferior:1800000,limiteSuperior:3600000,aliquota:15.5,valorDeduzir:98232},{limiteInferior:3600000,limiteSuperior:4800000,aliquota:19,valorDeduzir:223500}],
  IV: [{limiteInferior:0,limiteSuperior:180000,aliquota:6,valorDeduzir:0},{limiteInferior:180000,limiteSuperior:360000,aliquota:8.21,valorDeduzir:3978},{limiteInferior:360000,limiteSuperior:720000,aliquota:10,valorDeduzir:10422},{limiteInferior:720000,limiteSuperior:1800000,aliquota:11,valorDeduzir:17622},{limiteInferior:1800000,limiteSuperior:3600000,aliquota:15.5,valorDeduzir:98232},{limiteInferior:3600000,limiteSuperior:4800000,aliquota:19,valorDeduzir:223500}],
  V: [{limiteInferior:0,limiteSuperior:180000,aliquota:15.5,valorDeduzir:0},{limiteInferior:180000,limiteSuperior:360000,aliquota:18,valorDeduzir:4500},{limiteInferior:360000,limiteSuperior:720000,aliquota:19.5,valorDeduzir:9900},{limiteInferior:720000,limiteSuperior:1800000,aliquota:20.5,valorDeduzir:17100},{limiteInferior:1800000,limiteSuperior:3600000,aliquota:23,valorDeduzir:62100},{limiteInferior:3600000,limiteSuperior:4800000,aliquota:30.5,valorDeduzir:332100}]
};
const LIMITE = 4800000;
export function mapearAnexo(e: EmpresaInput): AnexoSimples {
  if (e.tipoOperacao === "INDUSTRIALIZACAO") return "II";
  if (e.tipoOperacao === "PRESTACAO_SERVICO") {
    if (e.cnae.startsWith("69") || e.cnae.startsWith("70") || e.cnae.startsWith("86") || e.cnae.startsWith("87")) return "V";
    return "III";
  }
  return "I";
}
export function calcularSimplesNacional(e: EmpresaInput, anexo?: AnexoSimples) {
  const rec = e.faturamentoMensal * 12;
  const a = anexo ?? mapearAnexo(e);
  if (rec > LIMITE) throw new Error("Faturamento excede limite do Simples");
  const f = TABELAS[a].find(x => rec > x.limiteInferior && rec <= x.limiteSuperior) ?? TABELAS[a][5];
  const aliq = (rec * f.aliquota / 100 - f.valorDeduzir) / rec * 100;
  const das = rec * aliq / 100;
  return { aliquotaEfetiva: aliq, valorDAS: das, faixa: f, tributos: { simples_nacional: das } };
}
export { TABELAS, LIMITE };
