import splitData from "../../params/aliquotas-ibs-uf.json";
export function calcularPartilhaIBS(uf: string, aliquotaIBSPct: number, base: number) {
  const cfg = (splitData.uf_especificos as any)[uf] ?? splitData.split_padrao;
  const aliq = aliquotaIBSPct / 100;
  return { aliquotaIBS: aliq, valorEstado: base * aliq * cfg.estado_pct / 100, valorMunicipio: base * aliq * cfg.municipio_pct / 100, uf };
}
