$ErrorActionPreference = "Stop"
Write-Host "Gerando parametros normativos JSON..." -ForegroundColor Cyan

@'
{"versao":"2026.08.29","fonte":"MF 2024 / CGIBS jul/2026","cenarios":{"classico":{"iva_total":26.5,"split_ibs_pct":60,"split_cbs_pct":40},"atualizado":{"iva_total":27.9,"split_ibs_pct":60,"split_cbs_pct":40},"personalizado":{"iva_total":null,"split_ibs_pct":60,"split_cbs_pct":40}}}
'@ | Set-Content -Path "params/aliquotas-referencia.json" -Encoding UTF8

@'
{"versao":"2026.08.29","fonte":"EC 132/2023 + LC 214/2025","anos":{"2026":{"fase":"ano_teste","ibs_pct":0.1,"cbs_pct":0.9,"icms_pct":100,"iss_pct":100,"pis_cofins_ipi_vigentes":true},"2027":{"fase":"entrada_cbs","ibs_pct":0.1,"cbs_pct":100,"icms_pct":100,"iss_pct":100,"pis_cofins_ipi_vigentes":false},"2028":{"fase":"consolidacao","icms_pct":100,"iss_pct":100,"pis_cofins_ipi_vigentes":false},"2029":{"fase":"trans_inicio","ibs_pct":10,"cbs_pct":100,"icms_pct":90,"iss_pct":90,"pis_cofins_ipi_vigentes":false},"2030":{"fase":"trans","ibs_pct":30,"cbs_pct":100,"icms_pct":70,"iss_pct":70,"pis_cofins_ipi_vigentes":false},"2031":{"fase":"trans","ibs_pct":50,"cbs_pct":100,"icms_pct":50,"iss_pct":50,"pis_cofins_ipi_vigentes":false},"2032":{"fase":"trans","ibs_pct":75,"cbs_pct":100,"icms_pct":25,"iss_pct":25,"pis_cofins_ipi_vigentes":false},"2033":{"fase":"vigencia_plena","ibs_pct":100,"cbs_pct":100,"icms_pct":0,"iss_pct":0,"pis_cofins_ipi_vigentes":false}}}
'@ | Set-Content -Path "params/cronograma-transicao.json" -Encoding UTF8

@'
{"versao":"2026.08.29","fonte":"Receita Federal 2026","pis_cofins":{"nao_cumulativo":{"pis":1.65,"cofins":7.60},"cumulativo":{"pis":0.65,"cofins":3.00}},"irpj_csll":{"irpj_base":15,"irpj_adicional":10,"irpj_adicional_limite_anual":240000,"csll":9,"presuncao":{"comercio_industria":8,"servicos_geral":32}},"icms":{"aliquotas":{"SP":18,"RJ":20,"MG":18,"PR":18,"RS":18,"SC":17,"BA":18,"GO":17,"PE":18,"CE":18,"DF":18,"ES":17,"MT":17,"MS":17,"PA":17,"PB":18,"PI":18,"RN":18,"AL":18,"SE":18,"AM":18,"AC":17,"AP":18,"RR":17,"TO":18,"MA":18}},"iss":{"aliquota_media":3.5},"ipi":{"aliquota_media":5},"simples_nacional":{"limite":4800000,"anexo_i":[{"limite_inf":0,"limite_sup":180000,"aliquota":4,"deduzir":0},{"limite_inf":180000,"limite_sup":360000,"aliquota":7.3,"deduzir":5940},{"limite_inf":360000,"limite_sup":720000,"aliquota":9.5,"deduzir":13860},{"limite_inf":720000,"limite_sup":1800000,"aliquota":10.7,"deduzir":22500},{"limite_inf":1800000,"limite_sup":3600000,"aliquota":12.5,"deduzir":54900},{"limite_inf":3600000,"limite_sup":4800000,"aliquota":15,"deduzir":144900}],"anexo_ii":[{"limite_inf":0,"limite_sup":180000,"aliquota":4,"deduzir":0},{"limite_inf":180000,"limite_sup":360000,"aliquota":7.8,"deduzir":6660},{"limite_inf":360000,"limite_sup":720000,"aliquota":10,"deduzir":14580},{"limite_inf":720000,"limite_sup":1800000,"aliquota":11.2,"deduzir":23220},{"limite_inf":1800000,"limite_sup":3600000,"aliquota":14,"deduzir":73920},{"limite_inf":3600000,"limite_sup":4800000,"aliquota":17,"deduzir":181500}],"anexo_iii":[{"limite_inf":0,"limite_sup":180000,"aliquota":6,"deduzir":0},{"limite_inf":180000,"limite_sup":360000,"aliquota":8.21,"deduzir":3978},{"limite_inf":360000,"limite_sup":720000,"aliquota":10,"deduzir":10422},{"limite_inf":720000,"limite_sup":1800000,"aliquota":11,"deduzir":17622},{"limite_inf":1800000,"limite_sup":3600000,"aliquota":15.5,"deduzir":98232},{"limite_inf":3600000,"limite_sup":4800000,"aliquota":19,"deduzir":223500}],"anexo_iv":[{"limite_inf":0,"limite_sup":180000,"aliquota":6,"deduzir":0},{"limite_inf":180000,"limite_sup":360000,"aliquota":8.21,"deduzir":3978},{"limite_inf":360000,"limite_sup":720000,"aliquota":10,"deduzir":10422},{"limite_inf":720000,"limite_sup":1800000,"aliquota":11,"deduzir":17622},{"limite_inf":1800000,"limite_sup":3600000,"aliquota":15.5,"deduzir":98232},{"limite_inf":3600000,"limite_sup":4800000,"aliquota":19,"deduzir":223500}],"anexo_v":[{"limite_inf":0,"limite_sup":180000,"aliquota":15.5,"deduzir":0},{"limite_inf":180000,"limite_sup":360000,"aliquota":18,"deduzir":4500},{"limite_inf":360000,"limite_sup":720000,"aliquota":19.5,"deduzir":9900},{"limite_inf":720000,"limite_sup":1800000,"aliquota":20.5,"deduzir":17100},{"limite_inf":1800000,"limite_sup":3600000,"aliquota":23,"deduzir":62100},{"limite_inf":3600000,"limite_sup":4800000,"aliquota":30.5,"deduzir":332100}]}}
'@ | Set-Content -Path "params/tabelas-tributarias-2026.json" -Encoding UTF8

@'
{"versao":"2026.08.29","regimes":{"monofasico":{"credito_pleno":false},"reduced_rate":{"aliquota_reduzida_pct":[0,5,10],"credito_pleno":true},"isencao":{"credito_pleno":true},"favorecidos":{"credito_pleno":true}},"imposto_seletivo":{"tabaco":200,"bebidas_alcoolicas":100,"bebidas_acucaradas":30},"cashback":{"ativo":true,"percentual_max_pct":10}}
'@ | Set-Content -Path "params/regimes-especificos.json" -Encoding UTF8

@'
{"versao":"2026.08.29","split_padrao":{"estado_pct":60,"municipio_pct":40},"uf_especificos":{"DF":{"estado_pct":100,"municipio_pct":0}}}
'@ | Set-Content -Path "params/aliquotas-ibs-uf.json" -Encoding UTF8

@'
{"versao":"2026.08.29","mva_padrao_pct":30,"mva_por_setor":{"autopecas":38,"bebidas":41.32,"cigarros":32,"combustiveis":30,"cosmeticos":38,"eletrodomesticos":35,"farmaceuticos":30,"moveis":35,"roupas":38,"veiculos":35}}
'@ | Set-Content -Path "params/st-mva-setores.json" -Encoding UTF8

Write-Host "Gerando motor de calculo TypeScript..." -ForegroundColor Cyan

@'
export type RegimeAtual = "LUCRO_REAL" | "LUCRO_PRESUMIDO" | "SIMPLES_NACIONAL" | "MEI";
export type TipoOperacao = "VENDA_BEM" | "PRESTACAO_SERVICO" | "INDUSTRIALIZACAO" | "IMPORTACAO";
export interface EmpresaInput { faturamentoMensal: number; uf: string; municipio: string; cnae: string; regimeAtual: RegimeAtual; tipoOperacao: TipoOperacao; margemDesejadaPct: number; insumosPct: number; servicosPct: number; aluguelPct: number; fretePct: number; bensCapitalPct: number; }
export interface AnoCronograma { fase: string; ibsPct?: number; cbsPct?: number; icmsPct: number; issPct: number; pisCofinsIpiVigentes: boolean; }
export interface ParamsNormativos { aliquotaIVA: number; splitIbsPct: number; splitCbsPct: number; ano: number; cronograma: AnoCronograma; regimeEspecifico?: string; reducedRatePct?: number; isAplicavel?: boolean; isAliquotaPct?: number; cashbackPct?: number; }
export interface ResultadoCarga { tributos: Record<string, number>; total: number; totalPct: number; }
export interface ResultadoSimulacao { ano: number; regimeAtual: ResultadoCarga; posReforma: ResultadoCarga; diferencial: number; diferencialPct: number; precoFinalConsumidor: number; margemLiquidaPct: number; snapshot: ParamsNormativos; }
'@ | Set-Content -Path "src/motor/tipos.ts" -Encoding UTF8

@'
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
'@ | Set-Content -Path "src/motor/simples-nacional.ts" -Encoding UTF8

@'
import { EmpresaInput, ResultadoCarga } from "./tipos";
const PRES: Record<string, number> = { VENDA_BEM: 8, INDUSTRIALIZACAO: 8, PRESTACAO_SERVICO: 32, IMPORTACAO: 8 };
export function calcularLucroPresumido(e: EmpresaInput, icms: number, iss: number): ResultadoCarga {
  const fat = e.faturamentoMensal * 12;
  const t: Record<string, number> = {};
  t["pis"] = fat * 0.0065; t["cofins"] = fat * 0.03;
  if (e.tipoOperacao !== "PRESTACAO_SERVICO") t["icms"] = fat * icms / 100;
  if (e.tipoOperacao === "PRESTACAO_SERVICO") t["iss"] = fat * iss / 100;
  if (e.tipoOperacao === "INDUSTRIALIZACAO") t["ipi"] = fat * 0.05;
  const base = fat * (PRES[e.tipoOperacao] ?? 8) / 100;
  t["irpj"] = base * 0.15;
  if (base > 240000) t["irpj_adicional"] = (base - 240000) * 0.10;
  t["csll"] = base * 0.09;
  const total = Object.values(t).reduce((a, b) => a + b, 0);
  return { tributos: t, total, totalPct: fat > 0 ? total / fat * 100 : 0 };
}
'@ | Set-Content -Path "src/motor/lucro-presumido.ts" -Encoding UTF8

@'
import { EmpresaInput, ResultadoCarga } from "./tipos";
export function calcularLucroReal(e: EmpresaInput, margem: number, icms: number, iss: number): ResultadoCarga {
  const fat = e.faturamentoMensal * 12;
  const t: Record<string, number> = {};
  const cred = (e.insumosPct + e.servicosPct + e.aluguelPct + e.fretePct + e.bensCapitalPct) / 100 * fat;
  t["pis"] = Math.max(0, fat * 0.0165 - cred * 0.0165);
  t["cofins"] = Math.max(0, fat * 0.076 - cred * 0.076);
  if (e.tipoOperacao !== "PRESTACAO_SERVICO") t["icms"] = Math.max(0, fat * icms / 100 - cred * icms / 100);
  if (e.tipoOperacao === "PRESTACAO_SERVICO") t["iss"] = fat * iss / 100;
  if (e.tipoOperacao === "INDUSTRIALIZACAO") t["ipi"] = fat * 0.05;
  const lr = fat * margem / 100;
  t["irpj"] = lr * 0.15;
  if (lr > 240000) t["irpj_adicional"] = (lr - 240000) * 0.10;
  t["csll"] = lr * 0.09;
  const total = Object.values(t).reduce((a, b) => a + b, 0);
  return { tributos: t, total, totalPct: fat > 0 ? total / fat * 100 : 0 };
}
'@ | Set-Content -Path "src/motor/lucro-real.ts" -Encoding UTF8

@'
import { EmpresaInput, ParamsNormativos, ResultadoCarga } from "./tipos";
export function calcularPosReforma(e: EmpresaInput, p: ParamsNormativos): ResultadoCarga {
  const fat = e.faturamentoMensal * 12;
  const t: Record<string, number> = {};
  const iva = (p.regimeEspecifico === "reduced_rate" ? (p.reducedRatePct ?? p.aliquotaIVA) : p.aliquotaIVA) / 100;
  const ibs = iva * p.splitIbsPct / 100;
  const cbs = iva * p.splitCbsPct / 100;
  const cred = (e.insumosPct + e.servicosPct + e.aluguelPct + e.fretePct + e.bensCapitalPct) / 100 * fat;
  const fIbs = (p.cronograma.ibsPct ?? 100) / 100;
  const fCbs = (p.cronograma.cbsPct ?? 100) / 100;
  if (p.cronograma.pisCofinsIpiVigentes) { t["pis"] = fat * 0.0165; t["cofins"] = fat * 0.076; if (e.tipoOperacao === "INDUSTRIALIZACAO") t["ipi"] = fat * 0.05; }
  if (p.cronograma.icmsPct > 0 && e.tipoOperacao !== "PRESTACAO_SERVICO") t["icms"] = fat * 0.18 * p.cronograma.icmsPct / 100;
  if (p.cronograma.issPct > 0 && e.tipoOperacao === "PRESTACAO_SERVICO") t["iss"] = fat * 0.05 * p.cronograma.issPct / 100;
  t["ibs"] = Math.max(0, fat * ibs - cred * ibs) * fIbs;
  t["cbs"] = Math.max(0, fat * cbs - cred * cbs) * fCbs;
  if (p.isAplicavel && p.isAliquotaPct) t["imposto_seletivo"] = fat * p.isAliquotaPct / 100;
  if (p.cashbackPct) t["cashback"] = -fat * p.cashbackPct / 100;
  const total = Object.values(t).reduce((a, b) => a + b, 0);
  return { tributos: t, total, totalPct: fat > 0 ? total / fat * 100 : 0 };
}
'@ | Set-Content -Path "src/motor/pos-reforma.ts" -Encoding UTF8

@'
import { EmpresaInput, ParamsNormativos, ResultadoCarga, ResultadoSimulacao } from "./tipos";
import { calcularSimplesNacional } from "./simples-nacional";
import { calcularLucroPresumido } from "./lucro-presumido";
import { calcularLucroReal } from "./lucro-real";
import { calcularPosReforma } from "./pos-reforma";
const ICMS: Record<string, number> = { SP:18,RJ:20,MG:18,PR:18,RS:18,SC:17,BA:18,GO:17,PE:18,CE:18,DF:18,ES:17,MT:17,MS:17,PA:17,PB:18,PI:18,RN:18,AL:18,SE:18,AM:18,AC:17,AP:18,RR:17,TO:18,MA:18 };
export function calcularRegimeAtual(e: EmpresaInput, margemReal?: number): ResultadoCarga {
  const icms = ICMS[e.uf] ?? 17.5;
  switch (e.regimeAtual) {
    case "SIMPLES_NACIONAL": { const r = calcularSimplesNacional(e); return { tributos: r.tributos, total: r.valorDAS, totalPct: r.aliquotaEfetiva }; }
    case "LUCRO_PRESUMIDO": return calcularLucroPresumido(e, icms, 3.5);
    case "LUCRO_REAL": return calcularLucroReal(e, margemReal ?? e.margemDesejadaPct, icms, 3.5);
    case "MEI": return { tributos: { mei: 840 }, total: 840, totalPct: 840 / (e.faturamentoMensal * 12) * 100 };
    default: throw new Error("Regime nao suportado: " + e.regimeAtual);
  }
}
export function simular(e: EmpresaInput, p: ParamsNormativos, margemReal?: number): ResultadoSimulacao {
  const atual = calcularRegimeAtual(e, margemReal);
  const pos = calcularPosReforma(e, p);
  const dif = pos.total - atual.total;
  const difPct = atual.total > 0 ? dif / atual.total * 100 : 0;
  const fat = e.faturamentoMensal * 12;
  const m = e.margemDesejadaPct / 100;
  const custo = fat * (1 - m);
  const preco = custo + pos.total + fat * m;
  const margem = preco > 0 ? (preco - custo - pos.total) / preco * 100 : 0;
  return { ano: p.ano, regimeAtual: atual, posReforma: pos, diferencial: dif, diferencialPct: difPct, precoFinalConsumidor: preco, margemLiquidaPct: margem, snapshot: p };
}
'@ | Set-Content -Path "src/motor/calculadora.ts" -Encoding UTF8

@'
import { EmpresaInput, ParamsNormativos, ResultadoCarga } from "./tipos";
import { calcularRegimeAtual } from "./calculadora";
import { calcularPosReforma } from "./pos-reforma";
export interface ItemSimulacao { id: string; descricao: string; tipo: "produto" | "servico"; ncmNbs?: string; valorMensal: number; aliquotaEspecial?: number; regimeEspecifico?: "padrao" | "reduced_rate" | "monofasico" | "isencao"; }
export interface ResultadoItem { item: ItemSimulacao; cargaAtual: ResultadoCarga; cargaPosReforma: ResultadoCarga; }
export function calcularItens(empresa: EmpresaInput, itens: ItemSimulacao[], params: ParamsNormativos): ResultadoItem[] {
  return itens.map(item => {
    const e: EmpresaInput = { ...empresa, faturamentoMensal: item.valorMensal, tipoOperacao: item.tipo === "produto" ? "VENDA_BEM" : "PRESTACAO_SERVICO" };
    const p: ParamsNormativos = { ...params, regimeEspecifico: item.regimeEspecifico === "padrao" ? undefined : item.regimeEspecifico, reducedRatePct: item.aliquotaEspecial };
    return { item, cargaAtual: calcularRegimeAtual(e), cargaPosReforma: calcularPosReforma(e, p) };
  });
}
export function consolidar(itens: ResultadoItem[]): { totalAtual: ResultadoCarga; totalPos: ResultadoCarga } {
  const ta: Record<string, number> = {}, tp: Record<string, number> = {};
  let a = 0, p = 0;
  itens.forEach(r => { Object.entries(r.cargaAtual.tributos).forEach(([k, v]) => ta[k] = (ta[k] ?? 0) + v); Object.entries(r.cargaPosReforma.tributos).forEach(([k, v]) => tp[k] = (tp[k] ?? 0) + v); a += r.cargaAtual.total; p += r.cargaPosReforma.total; });
  const fat = itens.reduce((s, r) => s + r.item.valorMensal, 0) * 12;
  return { totalAtual: { tributos: ta, total: a, totalPct: fat > 0 ? a / fat * 100 : 0 }, totalPos: { tributos: tp, total: p, totalPct: fat > 0 ? p / fat * 100 : 0 } };
}
'@ | Set-Content -Path "src/motor/itens.ts" -Encoding UTF8

@'
export interface STInput { valorOperacaoPropria: number; mvaPct: number; aliquotaInternaPct: number; aliquotaInterestadualPct: number; produtoST: boolean; }
export interface STResultado { baseST: number; valorST: number; valorComST: number; }
export function calcularST(i: STInput): STResultado {
  if (!i.produtoST) return { baseST: 0, valorST: 0, valorComST: i.valorOperacaoPropria };
  const base = i.valorOperacaoPropria * (1 + i.mvaPct / 100);
  const st = base * i.aliquotaInternaPct / 100 - i.valorOperacaoPropria * i.aliquotaInterestadualPct / 100;
  return { baseST: base, valorST: Math.max(0, st), valorComST: i.valorOperacaoPropria + Math.max(0, st) };
}
'@ | Set-Content -Path "src/motor/icms-st.ts" -Encoding UTF8

@'
import splitData from "../../params/aliquotas-ibs-uf.json";
export function calcularPartilhaIBS(uf: string, aliquotaIBSPct: number, base: number) {
  const cfg = (splitData.uf_especificos as any)[uf] ?? splitData.split_padrao;
  const aliq = aliquotaIBSPct / 100;
  return { aliquotaIBS: aliq, valorEstado: base * aliq * cfg.estado_pct / 100, valorMunicipio: base * aliq * cfg.municipio_pct / 100, uf };
}
'@ | Set-Content -Path "src/motor/partilha-ibs.ts" -Encoding UTF8

@'
import { EmpresaInput, ParamsNormativos, ResultadoSimulacao } from "./tipos";
import { simular } from "./calculadora";
export interface Cenario { id: string; nome: string; cor: string; empresa: EmpresaInput; params: ParamsNormativos; }
export interface Comparacao { resultados: ResultadoSimulacao[]; difs: { de: string; para: string; dif: number; pct: number }[]; melhor: string; pior: string; }
export function compararCenarios(cenarios: Cenario[]): Comparacao {
  const resultados = cenarios.map(c => simular(c.empresa, c.params));
  const difs: Comparacao["difs"] = [];
  for (let i = 0; i < resultados.length; i++) for (let j = i + 1; j < resultados.length; j++) {
    const d = resultados[j].posReforma.total - resultados[i].posReforma.total;
    difs.push({ de: cenarios[i].nome, para: cenarios[j].nome, dif: d, pct: resultados[i].posReforma.total > 0 ? d / resultados[i].posReforma.total * 100 : 0 });
  }
  const ord = [...resultados].sort((a, b) => a.posReforma.total - b.posReforma.total);
  return { resultados, difs, melhor: cenarios[resultados.indexOf(ord[0])].id, pior: cenarios[resultados.indexOf(ord[ord.length - 1])].id };
}
'@ | Set-Content -Path "src/motor/cenarios.ts" -Encoding UTF8

@'
export * from "./tipos";
export * from "./calculadora";
export * from "./simples-nacional";
export * from "./lucro-presumido";
export * from "./lucro-real";
export * from "./pos-reforma";
export * from "./itens";
export * from "./icms-st";
export * from "./partilha-ibs";
export * from "./cenarios";
'@ | Set-Content -Path "src/motor/index.ts" -Encoding UTF8

Write-Host "Gerando testes..." -ForegroundColor Cyan

@'
import { describe, it, expect } from "vitest";
import { calcularSimplesNacional, mapearAnexo } from "../simples-nacional";
import { EmpresaInput } from "../tipos";
const base: EmpresaInput = { faturamentoMensal: 30000, uf: "SP", municipio: "SP", cnae: "4711-1/01", regimeAtual: "SIMPLES_NACIONAL", tipoOperacao: "VENDA_BEM", margemDesejadaPct: 10, insumosPct: 50, servicosPct: 10, aluguelPct: 5, fretePct: 3, bensCapitalPct: 2 };
describe("Simples Nacional", () => {
  it("mapeia Anexo I", () => { expect(mapearAnexo(base)).toBe("I"); });
  it("calcula DAS faixa 2", () => { const r = calcularSimplesNacional(base); expect(r.valorDAS).toBeCloseTo(20340, 1); expect(r.aliquotaEfetiva).toBeCloseTo(5.65, 1); });
  it("faixa 1 (4%)", () => { const r = calcularSimplesNacional({ ...base, faturamentoMensal: 10000 }); expect(r.aliquotaEfetiva).toBeCloseTo(4, 1); });
  it("rejeita acima do limite", () => { expect(() => calcularSimplesNacional({ ...base, faturamentoMensal: 500000 })).toThrow(/excede/); });
});
'@ | Set-Content -Path "src/motor/__tests__/simples.test.ts" -Encoding UTF8

@'
import { describe, it, expect } from "vitest";
import { calcularLucroPresumido } from "../lucro-presumido";
import { EmpresaInput } from "../tipos";
const base: EmpresaInput = { faturamentoMensal: 100000, uf: "SP", municipio: "SP", cnae: "4711-1/01", regimeAtual: "LUCRO_PRESUMIDO", tipoOperacao: "VENDA_BEM", margemDesejadaPct: 10, insumosPct: 50, servicosPct: 10, aluguelPct: 5, fretePct: 3, bensCapitalPct: 2 };
describe("Lucro Presumido", () => {
  it("comercio presuncao 8%", () => { const r = calcularLucroPresumido(base, 18, 3.5); expect(r.tributos["irpj"]).toBeCloseTo(14400, 0); expect(r.tributos["csll"]).toBeCloseTo(8640, 0); });
  it("servicos presuncao 32%", () => { const r = calcularLucroPresumido({ ...base, tipoOperacao: "PRESTACAO_SERVICO" }, 18, 3.5); expect(r.tributos["irpj"]).toBeCloseTo(57600, 0); expect(r.tributos["irpj_adicional"]).toBeCloseTo(14400, 0); });
  it("PIS/COFINS cumulativo", () => { const r = calcularLucroPresumido(base, 18, 3.5); expect(r.tributos["pis"]).toBeCloseTo(7800, 0); expect(r.tributos["cofins"]).toBeCloseTo(36000, 0); });
});
'@ | Set-Content -Path "src/motor/__tests__/presumido.test.ts" -Encoding UTF8

@'
import { describe, it, expect } from "vitest";
import { calcularPosReforma } from "../pos-reforma";
import { EmpresaInput, ParamsNormativos } from "../tipos";
const emp: EmpresaInput = { faturamentoMensal: 100000, uf: "SP", municipio: "SP", cnae: "4711-1/01", regimeAtual: "LUCRO_REAL", tipoOperacao: "VENDA_BEM", margemDesejadaPct: 10, insumosPct: 50, servicosPct: 10, aluguelPct: 5, fretePct: 3, bensCapitalPct: 2 };
const p2033: ParamsNormativos = { aliquotaIVA: 26.5, splitIbsPct: 60, splitCbsPct: 40, ano: 2033, cronograma: { fase: "vigencia_plena", ibsPct: 100, cbsPct: 100, icmsPct: 0, issPct: 0, pisCofinsIpiVigentes: false } };
describe("Pos-Reforma", () => {
  it("2033: ICMS/PIS zerados", () => { const r = calcularPosReforma(emp, p2033); expect(r.tributos["icms"] ?? 0).toBe(0); expect(r.tributos["pis"] ?? 0).toBe(0); });
  it("IBS = 60% de 26.5%", () => { const r = calcularPosReforma(emp, p2033); expect(r.tributos["ibs"]).toBeCloseTo(57240, 0); });
  it("CBS = 40% de 26.5%", () => { const r = calcularPosReforma(emp, p2033); expect(r.tributos["cbs"]).toBeCloseTo(38160, 0); });
  it("Reduced rate reduz IVA", () => { const r = calcularPosReforma(emp, { ...p2033, regimeEspecifico: "reduced_rate", reducedRatePct: 10 }); expect(r.total).toBeLessThan(calcularPosReforma(emp, p2033).total); });
  it("Imposto Seletivo", () => { const r = calcularPosReforma(emp, { ...p2033, isAplicavel: true, isAliquotaPct: 200 }); expect(r.tributos["imposto_seletivo"]).toBeCloseTo(2400000, 0); });
  it("2026: IBS+CBS teste", () => { const r = calcularPosReforma(emp, { ...p2033, ano: 2026, cronograma: { fase: "ano_teste", ibsPct: 0.1, cbsPct: 0.9, icmsPct: 100, issPct: 100, pisCofinsIpiVigentes: true } }); expect(r.tributos["pis"]).toBeGreaterThan(0); expect(r.tributos["ibs"]).toBeGreaterThan(0); });
});
'@ | Set-Content -Path "src/motor/__tests__/pos-reforma.test.ts" -Encoding UTF8

@'
import { describe, it, expect } from "vitest";
import { simular } from "../calculadora";
import { EmpresaInput } from "../tipos";
import cron from "../../../params/cronograma-transicao.json";
const emp: EmpresaInput = { faturamentoMensal: 100000, uf: "SP", municipio: "SP", cnae: "4711-1/01", regimeAtual: "LUCRO_PRESUMIDO", tipoOperacao: "VENDA_BEM", margemDesejadaPct: 10, insumosPct: 50, servicosPct: 10, aluguelPct: 5, fretePct: 3, bensCapitalPct: 2 };
[2026,2029,2030,2031,2032,2033].forEach(ano => {
  it(`ano ${ano}: simula sem erros`, () => {
    const c = (cron.anos as any)[ano.toString()];
    const r = simular(emp, { aliquotaIVA: 26.5, splitIbsPct: 60, splitCbsPct: 40, ano, cronograma: c });
    expect(r.posReforma.total).toBeGreaterThanOrEqual(0);
    expect(r.regimeAtual.total).toBeGreaterThan(0);
  });
});
it("carga 2033 > 2026", () => {
  const r26 = simular(emp, { aliquotaIVA: 26.5, splitIbsPct: 60, splitCbsPct: 40, ano: 2026, cronograma: (cron.anos as any)["2026"] });
  const r33 = simular(emp, { aliquotaIVA: 26.5, splitIbsPct: 60, splitCbsPct: 40, ano: 2033, cronograma: (cron.anos as any)["2033"] });
  expect(r33.posReforma.total).toBeGreaterThan(r26.posReforma.total);
});
'@ | Set-Content -Path "src/motor/__tests__/transicao.test.ts" -Encoding UTF8

@'
import { describe, it, expect } from "vitest";
import { calcularItens, consolidar, ItemSimulacao } from "../itens";
import { EmpresaInput, ParamsNormativos } from "../tipos";
const emp: EmpresaInput = { faturamentoMensal: 0, uf: "SP", municipio: "SP", cnae: "4711-1/01", regimeAtual: "LUCRO_PRESUMIDO", tipoOperacao: "VENDA_BEM", margemDesejadaPct: 10, insumosPct: 50, servicosPct: 10, aluguelPct: 5, fretePct: 3, bensCapitalPct: 2 };
const params: ParamsNormativos = { aliquotaIVA: 26.5, splitIbsPct: 60, splitCbsPct: 40, ano: 2033, cronograma: { fase: "vigencia_plena", ibsPct: 100, cbsPct: 100, icmsPct: 0, issPct: 0, pisCofinsIpiVigentes: false } };
describe("Multi-item", () => {
  it("soma cargas", () => {
    const itens: ItemSimulacao[] = [{ id: "1", descricao: "A", tipo: "produto", valorMensal: 50000 }, { id: "2", descricao: "B", tipo: "produto", valorMensal: 30000 }, { id: "3", descricao: "C", tipo: "servico", valorMensal: 20000 }];
    const r = calcularItens(emp, itens, params); expect(r.length).toBe(3);
    const c = consolidar(r); expect(c.totalPos.total).toBeGreaterThan(0);
  });
  it("reduced rate por item", () => {
    const itens: ItemSimulacao[] = [{ id: "1", descricao: "P", tipo: "produto", valorMensal: 50000, regimeEspecifico: "padrao" }, { id: "2", descricao: "R", tipo: "produto", valorMensal: 50000, regimeEspecifico: "reduced_rate", aliquotaEspecial: 0 }];
    const r = calcularItens(emp, itens, params); expect(r[1].cargaPosReforma.total).toBeLessThan(r[0].cargaPosReforma.total);
  });
});
'@ | Set-Content -Path "src/motor/__tests__/itens.test.ts" -Encoding UTF8

@'
import { describe, it, expect } from "vitest";
import { calcularST } from "../icms-st";
describe("ICMS-ST", () => {
  it("nao aplica ST", () => { const r = calcularST({ valorOperacaoPropria: 1000, mvaPct: 30, aliquotaInternaPct: 18, aliquotaInterestadualPct: 12, produtoST: false }); expect(r.valorST).toBe(0); });
  it("calcula ST MVA 30%", () => { const r = calcularST({ valorOperacaoPropria: 1000, mvaPct: 30, aliquotaInternaPct: 18, aliquotaInterestadualPct: 12, produtoST: true }); expect(r.baseST).toBeCloseTo(1300, 1); expect(r.valorST).toBeCloseTo(114, 1); });
  it("nao gera ST negativo", () => { const r = calcularST({ valorOperacaoPropria: 1000, mvaPct: 5, aliquotaInternaPct: 7, aliquotaInterestadualPct: 18, produtoST: true }); expect(r.valorST).toBe(0); });
});
'@ | Set-Content -Path "src/motor/__tests__/icms-st.test.ts" -Encoding UTF8

@'
import { describe, it, expect } from "vitest";
import { calcularPartilhaIBS } from "../partilha-ibs";
describe("Partilha IBS", () => {
  it("SP 60/40", () => { const r = calcularPartilhaIBS("SP", 15.9, 1000000); expect(r.valorEstado).toBeCloseTo(95400, 0); expect(r.valorMunicipio).toBeCloseTo(63600, 0); });
  it("DF 100/0", () => { const r = calcularPartilhaIBS("DF", 15.9, 1000000); expect(r.valorEstado).toBeCloseTo(159000, 0); expect(r.valorMunicipio).toBe(0); });
});
'@ | Set-Content -Path "src/motor/__tests__/partilha.test.ts" -Encoding UTF8

@'
import { describe, it, expect } from "vitest";
import { compararCenarios, Cenario } from "../cenarios";
import { EmpresaInput } from "../tipos";
const emp: EmpresaInput = { faturamentoMensal: 100000, uf: "SP", municipio: "SP", cnae: "4711-1/01", regimeAtual: "LUCRO_PRESUMIDO", tipoOperacao: "VENDA_BEM", margemDesejadaPct: 10, insumosPct: 50, servicosPct: 10, aluguelPct: 5, fretePct: 3, bensCapitalPct: 2 };
const cron = { fase: "vigencia_plena", ibsPct: 100, cbsPct: 100, icmsPct: 0, issPct: 0, pisCofinsIpiVigentes: false };
const cenarios: Cenario[] = [
  { id: "1", nome: "IVA 26.5%", cor: "#3b82f6", empresa: emp, params: { aliquotaIVA: 26.5, splitIbsPct: 60, splitCbsPct: 40, ano: 2033, cronograma: cron as any } },
  { id: "2", nome: "IVA 27.9%", cor: "#10b981", empresa: emp, params: { aliquotaIVA: 27.9, splitIbsPct: 60, splitCbsPct: 40, ano: 2033, cronograma: cron as any } }
];
describe("Comparacao cenarios", () => {
  it("compara 2 cenarios", () => { const r = compararCenarios(cenarios); expect(r.resultados.length).toBe(2); expect(r.melhor).toBe("1"); expect(r.pior).toBe("2"); });
  it("calcula diferencial", () => { const r = compararCenarios(cenarios); expect(r.difs.length).toBeGreaterThan(0); expect(r.difs[0].dif).toBeGreaterThan(0); });
});
'@ | Set-Content -Path "src/motor/__tests__/cenarios.test.ts" -Encoding UTF8

Write-Host "Gerando Electron..." -ForegroundColor Cyan

@'
import { app, BrowserWindow, Menu, ipcMain } from "electron";
import * as path from "path";
import Database from "better-sqlite3";
let win: BrowserWindow | null = null;
let db: Database.Database;
function initDB() {
  const p = path.join(app.getPath("userData"), "simulador.db");
  db = new Database(p);
  db.exec("CREATE TABLE IF NOT EXISTS simulacoes (id TEXT PRIMARY KEY, empresa TEXT, params TEXT, resultado TEXT, cliente TEXT, criado_em TEXT DEFAULT (datetime('now')))");
}
function createWindow() {
  win = new BrowserWindow({ width: 1400, height: 900, minWidth: 1024, minHeight: 720, title: "Simulador Reforma Tributaria", backgroundColor: "#0f172a", webPreferences: { preload: path.join(__dirname, "preload.js"), contextIsolation: true, nodeIntegration: false } });
  if (process.env.NODE_ENV === "development") { win.loadURL("http://localhost:5173"); win.webContents.openDevTools(); } else { win.loadFile(path.join(__dirname, "../dist/index.html")); }
  Menu.setApplicationMenu(null);
}
app.whenReady().then(() => {
  initDB(); createWindow();
  ipcMain.handle("db:salvar", (_e, payload) => { const id = crypto.randomUUID(); db.prepare("INSERT INTO simulacoes (id, empresa, params, resultado, cliente) VALUES (?, ?, ?, ?, ?)").run(id, payload.empresa, payload.params, payload.resultado, payload.cliente ?? null); return { id }; });
  ipcMain.handle("db:listar", () => db.prepare("SELECT id, cliente, criado_em FROM simulacoes ORDER BY criado_em DESC").all());
  ipcMain.handle("db:carregar", (_e, id: string) => db.prepare("SELECT * FROM simulacoes WHERE id = ?").get(id));
  ipcMain.handle("db:excluir", (_e, id: string) => { db.prepare("DELETE FROM simulacoes WHERE id = ?").run(id); return { ok: true }; });
});
app.on("window-all-closed", () => { if (process.platform !== "darwin") app.quit(); });
app.on("activate", () => { if (BrowserWindow.getAllWindows().length === 0) createWindow(); });
'@ | Set-Content -Path "electron/main.ts" -Encoding UTF8

@'
import { contextBridge, ipcRenderer } from "electron";
contextBridge.exposeInMainWorld("simuladorAPI", {
  versao: "2.0.0", baseNormativa: "EC 132/2023 + LC 214/2025 + Decreto 12.955/2026",
  db: {
    salvar: (p: any) => ipcRenderer.invoke("db:salvar", p),
    listar: () => ipcRenderer.invoke("db:listar"),
    carregar: (id: string) => ipcRenderer.invoke("db:carregar", id),
    excluir: (id: string) => ipcRenderer.invoke("db:excluir", id),
  },
});
'@ | Set-Content -Path "electron/preload.ts" -Encoding UTF8

Write-Host "PARTE 2 CONCLUIDA!" -ForegroundColor Green
Write-Host "Agora cole a PARTE 3..." -ForegroundColor Yellow