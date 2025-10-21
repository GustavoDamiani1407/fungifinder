# FungiFinder - Pipeline de Identificação Fúngica

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

**FungiFinder** é um pipeline bioinformático simples, escrito em Bash e Python, projetado para identificar espécies de fungos presentes em dados brutos de sequenciamento de DNA (formato FASTQ) e estimar suas abundâncias relativas.

## Funcionalidades (Versão 1.0)

* **Controle de Qualidade:** Utiliza o `fastp` para filtrar reads de baixa qualidade e remover adaptadores (embora a remoção de adaptadores não seja focada nesta versão).
* **Classificação Taxonômica:** Emprega o `kraken2` para classificar as reads limpas contra um banco de dados de referência.
* **Relatório:** Gera um relatório final em formato `.tsv` (Tab-Separated Values) listando as espécies (ou cepas, dependendo do banco de dados) identificadas e suas respectivas contagens de reads e porcentagens.

## Utilidade

Este pipeline serve como um ponto de partida para análises de metagenômica focadas no **micobioma** (a comunidade de fungos) em diversas amostras, como:
* Amostras clínicas (ex: fezes, escarro, swabs)
* Amostras ambientais (ex: solo, água)
* Amostras de alimentos

Embora esta versão MVP use um banco de dados de validação pequeno, o pipeline pode ser facilmente adaptado para usar bancos de dados maiores e mais abrangentes (como os derivados do UNITE ou bancos focados em patógenos fúngicos).

## Ferramentas Utilizadas

* **Orquestração:** Bash (executado via WSL - Ubuntu)
* **Ambiente:** Conda (`fungifinder_env`)
* **Controle de Qualidade:** [fastp](https://github.com/OpenGene/fastp)
* **Classificação:** [Kraken2](https://github.com/DerrickWood/kraken2)
* **Análise de Resultados:** Python 3.9 com:
    * [Pandas](https://pandas.pydata.org/)
    * [pyfastx](https://github.com/lmdu/pyfastx) (usado no script de geração de dados de teste)
* **Download de Dados:** [NCBI Datasets CLI](https://www.ncbi.nlm.nih.gov/datasets/docs/v2/download-and-install/)
* **Controle de Versão:** Git & GitHub

## Como Usar (Versão Atual)

*Atualmente, o pipeline está configurado para rodar com os dados de teste fornecidos.*

1.  **Clone o repositório:**
    ```bash
    git clone [https://github.com/SEU_USUARIO/fungifinder.git](https://github.com/SEU_USUARIO/fungifinder.git)
    cd fungifinder
    ```
2.  **Crie o ambiente Conda (se ainda não tiver):**
    ```bash
    conda env create -f environment.yml
    ```
3.  **Ative o ambiente:**
    ```bash
    conda activate fungifinder_env
    ```
4.  **Execute o pipeline:**
    ```bash
    ./scripts/fungifinder.sh
    ```
5.  **Verifique os resultados:** O relatório principal estará em `results/test_run_1_summary.tsv`.

## Próximos Passos Planejados (Fase 2)

* Implementar argumentos de linha de comando (`-i` para input, `-o` para output) no `fungifinder.sh`.
* Aprimorar o `report_generator.py` para gerar um relatório HTML interativo com gráficos usando Plotly.
* Construir e testar um banco de dados Kraken2 mais abrangente, focado em fungos de interesse médico.

## Licença

Este projeto é licenciado sob a Licença MIT - veja o arquivo `LICENSE` para detalhes.