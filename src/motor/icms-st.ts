export interface STInput { valorOperacaoPropria: number; mvaPct: number; aliquotaInternaPct: number; aliquotaInterestadualPct: number; produtoST: boolean; }
export interface STResultado { baseST: number; valorST: number; valorComST: number; }
export function calcularST(i: STInput): STResultado {
  if (!i.produtoST) return { baseST: 0, valorST: 0, valorComST: i.valorOperacaoPropria };
  const base = i.valorOperacaoPropria * (1 + i.mvaPct / 100);
  const st = base * i.aliquotaInternaPct / 100 - i.valorOperacaoPropria * i.aliquotaInterestadualPct / 100;
  return { baseST: base, valorST: Math.max(0, st), valorComST: i.valorOperacaoPropria + Math.max(0, st) };
}
