export type RegimeAtual = "LUCRO_REAL" | "LUCRO_PRESUMIDO" | "SIMPLES_NACIONAL" | "MEI";
export type TipoOperacao = "VENDA_BEM" | "PRESTACAO_SERVICO" | "INDUSTRIALIZACAO" | "IMPORTACAO";
export interface EmpresaInput { faturamentoMensal: number; uf: string; municipio: string; cnae: string; regimeAtual: RegimeAtual; tipoOperacao: TipoOperacao; margemDesejadaPct: number; insumosPct: number; servicosPct: number; aluguelPct: number; fretePct: number; bensCapitalPct: number; }
export interface AnoCronograma { fase: string; ibsPct?: number; cbsPct?: number; icmsPct: number; issPct: number; pisCofinsIpiVigentes: boolean; }
export interface ParamsNormativos { aliquotaIVA: number; splitIbsPct: number; splitCbsPct: number; ano: number; cronograma: AnoCronograma; regimeEspecifico?: string; reducedRatePct?: number; isAplicavel?: boolean; isAliquotaPct?: number; cashbackPct?: number; }
export interface ResultadoCarga { tributos: Record<string, number>; total: number; totalPct: number; }
export interface ResultadoSimulacao { ano: number; regimeAtual: ResultadoCarga; posReforma: ResultadoCarga; diferencial: number; diferencialPct: number; precoFinalConsumidor: number; margemLiquidaPct: number; snapshot: ParamsNormativos; }
