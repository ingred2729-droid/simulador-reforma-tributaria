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
