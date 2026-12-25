# Portuguese Football League Analytics

A Data Analytics and Business Intelligence project analyzing team and league performance in the **Portuguese Primeira Liga** across two complete seasons (**2024/2025** and **2025/2026**).

## Project Goal

Simulate an end-to-end BI workflow — from raw CSV validation and SQL analysis to data modeling, DAX measures, and an interactive Power BI dashboard — using real match data without unnecessary complexity.

## Data Source

- **Source:** [Football-Data](https://www.football-data.co.uk/portugal.php)
- **Competition:** Portuguese Primeira Liga (`P1`)
- **Seasons:** `2024/2025` and `2025/2026` (306 matches and 18 teams per season)
- **Note on data redistribution:** Raw and processed CSV files (`data/*.csv`, `data/processed/`) and local DuckDB files (`*.duckdb`) are excluded from version control via `.gitignore` in respect of the data provider's terms.

## Architecture & Workflow

Each tool has a single, well-defined role:

1. **Python & Pandas (`notebooks/01_data_exploration.ipynb`):** Initial exploratory data analysis and domain validation (completeness, duplicates, 17 home + 17 away matches per team, goal/result consistency, shot bounds, and column selection from 119/131 columns down to 21 relevant columns).
2. **DuckDB & SQL (`sql/`):**
   - `sql/create_match_tables.sql` — Loads the 21 selected columns per season into local DuckDB tables.
   - `sql/league_overview.sql` & `sql/team_performance.sql` — Exploratory SQL queries used as ground truth to validate the dashboard.
   - `sql/prepare_powerbi_data.sql` — Combines both seasons, casts `MatchDate`, generates a unique `MatchId`, and unpivots each match into two team-level rows (`team_matches.csv`, 1,224 rows).
3. **Power Query & Data Model (Power BI):** Imports `team_matches.csv` and `team_logos.csv`, maps display team names (`DimTeam`) with Base64 club crests (`LogoBase64` categorized as *Image URL*), and connects `DimTeam[Team]` → `team_matches[Team]` (`1:*`).
4. **DAX & Power BI Dashboard (`powerbi/`):** Dynamic measures for match counts, W/D/L, points, goal difference, win rate, points per game, and season standings (`RANKX` over points, goal difference, and goals scored).

## Dashboard Preview

### 1. League Overview
Season-level KPIs, match result distribution (Home Wins / Draws / Away Wins), average goals per match comparison across seasons, and a dynamic league standings table.

![League Overview](images/league_overview.png)

### 2. Team Performance
Interactive team and season slicers, individual KPI cards, club crest display, and Home vs. Away breakdowns for wins and goals scored.

![Team Performance](images/team_performance.png)

## Key Findings

| Metric | 2024/2025 | 2025/2026 |
|---|---|---|
| Matches Played | 306 | 306 |
| Total Goals | 786 | 821 |
| Avg Goals per Match | 2.57 | 2.68 |
| Home Wins | 132 (43.1%) | 126 (41.2%) |
| Draws | 79 (25.8%) | 83 (27.1%) |
| Away Wins | 95 (31.0%) | 97 (31.7%) |
| League Champion | Sporting CP (82 pts) | FC Porto (88 pts) |

*Note: Standings tiebreakers in the dashboard use points, goal difference, and goals scored (simplified compared to official head-to-head rules).*

## Project Structure

```text
portuguese-football-league-analytics/
├── data/                        # Raw CSVs and processed datasets (gitignored)
├── images/                      # Dashboard screenshots
├── notebooks/
│   └── 01_data_exploration.ipynb
├── powerbi/                     # Power BI report file
├── sql/
│   ├── create_match_tables.sql
│   ├── league_overview.sql
│   ├── team_performance.sql
│   └── prepare_powerbi_data.sql
├── src/
│   └── inspect_data.py
├── .gitignore
└── README.md
```

## How to Reproduce

1. Download the `2024/2025` and `2025/2026` Primeira Liga CSVs from [Football-Data](https://www.football-data.co.uk/portugal.php) into `data/` as `matches_2024_2025.csv` and `matches_2025_2026.csv`.
2. Run `notebooks/01_data_exploration.ipynb` (optional) to verify data quality checks.
3. Run `sql/create_match_tables.sql` and `sql/prepare_powerbi_data.sql` in DuckDB from the project root to generate `data/processed/team_matches.csv`.
4. Open the Power BI file in `powerbi/` and click **Refresh** to load the local dataset.
