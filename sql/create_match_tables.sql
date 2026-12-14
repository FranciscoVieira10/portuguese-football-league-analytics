
-- Create table for the 2024/2025 season
CREATE OR REPLACE TABLE matches_2024_2025 AS
SELECT
    Date,
    HomeTeam,
    AwayTeam,
    FTHG,
    FTAG,
    FTR,
    HTHG,
    HTAG,
    HTR,
    HS,
    "AS",
    HST,
    AST,
    HF,
    AF,
    HC,
    AC,
    HY,
    AY,
    HR,
    AR
FROM read_csv_auto('data/matches_2024_2025.csv');




-- Create table for the 2025/2026 season
CREATE OR REPLACE TABLE matches_2025_2026 AS
SELECT
    Date,
    HomeTeam,
    AwayTeam,
    FTHG,
    FTAG,
    FTR,
    HTHG,
    HTAG,
    HTR,
    HS,
    "AS",
    HST,
    AST,
    HF,
    AF,
    HC,
    AC,
    HY,
    AY,
    HR,
    AR
FROM read_csv_auto('data/matches_2025_2026.csv');

