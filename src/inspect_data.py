
import pandas as pd
from pathlib import Path

# Pasta onde estão os CSV
data_folder = Path(__file__).resolve().parent.parent / "data"

files = ["matches_2024_2025.csv", "matches_2025_2026.csv"]

for file in files:
    df = pd.read_csv(data_folder / file)

    print("\nFicheiro:", file)
    print("Número de jogos:", len(df))
    print("Número de colunas:", len(df.columns))
    print("Colunas:", df.columns.tolist())

    print(df[["Date", "HomeTeam", "AwayTeam", "FTHG", "FTAG", "FTR"]].head(3))


    # Verificar valores em falta
    columns = ["Date", "HomeTeam", "AwayTeam", "FTHG", "FTAG", "FTR"]

    print("\nValores em falta:")
    print(df[columns].isnull().sum())

