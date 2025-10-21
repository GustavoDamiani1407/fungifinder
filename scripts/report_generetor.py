import pandas as pd
import sys # Para lidar com possíveis erros

# --- Parâmetros ---
# Idealmente, receberíamos estes nomes via argumentos de linha de comando no futuro,
# mas para o MVP, vamos mantê-los fixos aqui.
KRAKEN_REPORT_FILE = "../results/test_run_1.kraken2_report.txt"
OUTPUT_TSV_FILE = "../results/test_run_1_summary.tsv"
RANK_TO_EXTRACT = 'S1' # Mudamos para Strain

# --- Leitura e Processamento ---
try:
    report_lines = []
    with open(KRAKEN_REPORT_FILE, 'r') as f:
        for line in f:
            fields = line.strip().split('\t')
            if len(fields) >= 6:
                fields[5] = fields[5].lstrip()
                report_lines.append(fields[:6])

    df = pd.DataFrame(report_lines, columns=['Percentage', 'Reads_Total', 'Reads_Level', 'Rank', 'TaxID', 'Name'])
    df['Percentage'] = pd.to_numeric(df['Percentage'])
    df['Reads_Level'] = pd.to_numeric(df['Reads_Level'])

    # --- Filtragem ---
    df_filtered = df[(df['Rank'] == RANK_TO_EXTRACT) & (df['Reads_Level'] > 0)].copy()

    # --- Seleção e Salvamento ---
    df_final = df_filtered[['Name', 'Reads_Level', 'Percentage']].rename(columns={'Reads_Level': 'Reads_Assigned'})
    df_final.to_csv(OUTPUT_TSV_FILE, sep='\t', index=False)

    print(f"Relatório resumido salvo em: {OUTPUT_TSV_FILE}")
    # Opcional: imprimir a tabela no terminal também
    # print("\nConteúdo do relatório:")
    # print(df_final.to_string(index=False))

except FileNotFoundError:
    print(f"ERRO [report_generator.py]: Ficheiro de relatório Kraken2 não encontrado: {KRAKEN_REPORT_FILE}", file=sys.stderr)
    sys.exit(1) # Sair com código de erro
except Exception as e:
    print(f"ERRO [report_generator.py]: Erro inesperado durante o processamento: {e}", file=sys.stderr)
    sys.exit(1) # Sair com código de erro