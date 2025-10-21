#!/bin/bash

# --- FungiFinder Pipeline - Versão 0.3 ---
# Executa QC (fastp), Classificação (Kraken2) e gera Relatório (Python).

# --- ETAPA 0: CONFIGURAÇÃO ---
# Caminhos relativos à pasta principal do projeto
INPUT_FASTQ="data/test_data.fastq.gz"
OUTPUT_PREFIX="results/test_run_1"
KRAKEN2_DB="database_fungi" # Usando nosso DB de validação

# Cria a pasta de resultados se ela não existir
mkdir -p results

echo "--- Iniciando o Pipeline FungiFinder ---"

# --- ETAPA 1: CONTROLE DE QUALIDADE com fastp ---
echo "[ETAPA 1/3] Executando Controle de Qualidade (fastp)..."

CLEANED_FASTQ="${OUTPUT_PREFIX}.cleaned.fastq.gz"
FASTP_REPORT_HTML="${OUTPUT_PREFIX}.fastp_report.html"

fastp \
  --in1 "$INPUT_FASTQ" \
  --out1 "$CLEANED_FASTQ" \
  --html "$FASTP_REPORT_HTML" \
  --thread 4

echo "Controle de Qualidade concluído."

# --- ETAPA 2: CLASSIFICAÇÃO TAXONÔMICA com Kraken2 ---
echo "[ETAPA 2/3] Executando Classificação (Kraken2)..."

KRAKEN2_REPORT="${OUTPUT_PREFIX}.kraken2_report.txt"
KRAKEN2_OUTPUT="${OUTPUT_PREFIX}.kraken2_output.txt"

kraken2 \
  --db "$KRAKEN2_DB" \
  --threads 4 \
  --report "$KRAKEN2_REPORT" \
  --output "$KRAKEN2_OUTPUT" \
  "$CLEANED_FASTQ" # Input já limpo pelo fastp (não precisa --gzipped-input)

echo "Classificação concluída."

# --- ETAPA 3: GERAR RELATÓRIO FINAL ---
echo "[ETAPA 3/3] Gerando relatório resumido (.tsv)..."
python scripts/report_generator.py # Chama nosso script Python
echo "Relatório resumido gerado."

# --- FINALIZAÇÃO ---
echo "--- Pipeline FungiFinder Finalizado! ---"
echo "Verifique o relatório final em '${OUTPUT_PREFIX}_summary.tsv'."

# (Opcional: Código de Saída 0 indica sucesso)
exit 0