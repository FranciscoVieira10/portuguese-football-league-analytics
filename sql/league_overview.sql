-- 1. Total goals in 2024/2025
SELECT SUM(FTHG + FTAG) AS total_2425_season_goals
FROM matches_2024_2025;

-- 1. Total goals in 2025/2026
SELECT SUM(FTHG + FTAG) AS total_2526_season_goals
FROM matches_2025_2026;

-- 2. Average goals per game in 2024/2025
SELECT ROUND(AVG(FTHG + FTAG), 2) AS avg_2425_goals_per_match
FROM matches_2024_2025;

-- 2. Average goals per game in 2025/2026
SELECT ROUND(AVG(FTHG + FTAG), 2) AS avg_2526_goals_per_match
FROM matches_2025_2026;

-- 3. Home and Away goals 2024/2025
SELECT
    SUM(FTHG) AS home_2425_goals,
    SUM(FTAG) AS away_2425_goals
FROM matches_2024_2025;

-- 3. Home and Away goals 2025/2026
SELECT
    SUM(FTHG) AS home_2526_goals,
    SUM(FTAG) AS away_2526_goals
FROM matches_2025_2026;

-- 4. Home wins, draws and away wins 2024/2025
SELECT FTR,COUNT(*) AS total_matches
FROM matches_2024_2025
GROUP BY FTR;

-- 4. Home wins, draws and away wins 2025/2026
SELECT FTR,COUNT(*) AS total_matches
FROM matches_2025_2026
GROUP BY FTR;

-- 5. Comparison of average goals between seasons
SELECT
    '2024/2025' AS season,
    ROUND(AVG(FTHG + FTAG), 2) AS avg_goals_per_match
FROM matches_2024_2025

UNION ALL

SELECT
    '2025/2026' AS season,
    ROUND(AVG(FTHG + FTAG), 2) AS avg_goals_per_match
FROM matches_2025_2026

ORDER BY avg_goals_per_match DESC;

-- 6. Comparison of match results between seasons
SELECT
    '2024/2025' AS season,
    FTR,
    COUNT(*) AS total_matches,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM matches_2024_2025),
        2
    ) AS result_percentage
FROM matches_2024_2025
GROUP BY FTR

UNION ALL

SELECT
    '2025/2026' AS season,
    FTR,
    COUNT(*) AS total_matches,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM matches_2025_2026),
        2
    ) AS result_percentage
FROM matches_2025_2026
GROUP BY FTR

ORDER BY season, FTR;











