-- 1. 5 Teams with most wins at home in 2024/2025
SELECT HomeTeam, COUNT(*) AS home_wins
FROM matches_2024_2025
WHERE FTR = 'H'
GROUP BY HomeTeam
ORDER BY home_wins DESC
LIMIT 5;

-- 1. 5 Teams with most wins at home in 2025/206
SELECT HomeTeam, COUNT(*) as home_wins
FROM matches_2025_2026
WHERE FTR = 'H'
GROUP BY HomeTeam
ORDER BY home_wins DESC
LIMIT 5;

-- 2. Top 5 teams with most away wins in 2024/2025
SELECT AwayTeam, COUNT(*) AS away_wins
FROM matches_2024_2025
WHERE FTR = 'A'
GROUP BY AwayTeam
ORDER BY away_wins DESC
LIMIT 5;

-- 2. Top 5 teams with most away wins in 2025/2026
SELECT AwayTeam, COUNT(*) AS away_wins
FROM matches_2025_2026
WHERE FTR = 'A'
GROUP BY AwayTeam
ORDER BY away_wins DESC
LIMIT 5;

-- 3. Top 5 Teams with most goals scored at home
SELECT HomeTeam, SUM(FTHG) as home_goals
FROM matches_2024_2025
GROUP BY HomeTeam
ORDER BY home_goals DESC
LIMIT 5;

-- 3. Top 5 teams with most goals scored at home in 2025/2026
SELECT HomeTeam, SUM(FTHG) AS home_goals
FROM matches_2025_2026
GROUP BY HomeTeam
ORDER BY home_goals DESC
LIMIT 5;

-- 4. Top 5 teams with most goals scored away in 2024/2025
SELECT AwayTeam, SUM(FTAG) AS away_goals
FROM matches_2024_2025
GROUP BY AwayTeam
ORDER BY away_goals DESC
LIMIT 5;

-- 4. Top 5 teams with most goals scored away in 2025/2026
SELECT AwayTeam, SUM(FTAG) AS away_goals
FROM matches_2025_2026
GROUP BY AwayTeam
ORDER BY away_goals DESC
LIMIT 5;

-- 5. Top 5 teams with most goals scored in 2024/2025
WITH team_goals AS (
    SELECT HomeTeam AS team, FTHG AS goals
    FROM matches_2024_2025

    UNION ALL

    SELECT AwayTeam AS team, FTAG AS goals
    FROM matches_2024_2025
)
SELECT team, SUM(goals) AS total_goals
FROM team_goals
GROUP BY team
ORDER BY total_goals DESC
LIMIT 5;

-- 5. Top 5 teams with most goals scored in 2025/2026
WITH team_goals AS (
    SELECT HomeTeam AS team, FTHG AS goals
    FROM matches_2025_2026

    UNION ALL

    SELECT AwayTeam AS team, FTAG AS goals
    FROM matches_2025_2026
)
SELECT team, SUM(goals) AS total_goals
FROM team_goals
GROUP BY team
ORDER BY total_goals DESC
LIMIT 5;

-- 6. Teams full classification in 2024/2025
WITH team_games AS (
    SELECT
        HomeTeam AS team,
        FTHG AS goals_scored,
        FTAG AS goals_conceded,
        CASE
            WHEN FTR = 'H' THEN 'W'
            WHEN FTR = 'D' THEN 'D'
            ELSE 'L'
        END AS result
    FROM matches_2024_2025

    UNION ALL

    SELECT
        AwayTeam AS team,
        FTAG AS goals_scored,
        FTHG AS goals_conceded,
        CASE
            WHEN FTR = 'A' THEN 'W'
            WHEN FTR = 'D' THEN 'D'
            ELSE 'L'
        END AS result
    FROM matches_2024_2025
),

team_stats AS (
    SELECT
        team,
        COUNT(*) AS games,
        SUM(CASE WHEN result = 'W' THEN 1 ELSE 0 END) AS wins,
        SUM(CASE WHEN result = 'D' THEN 1 ELSE 0 END) AS draws,
        SUM(CASE WHEN result = 'L' THEN 1 ELSE 0 END) AS losses,
        SUM(goals_scored) AS goals_scored,
        SUM(goals_conceded) AS goals_conceded,
        SUM(goals_scored) - SUM(goals_conceded) AS goal_difference,
        SUM(CASE
            WHEN result = 'W' THEN 3
            WHEN result = 'D' THEN 1
            ELSE 0
        END) AS points
    FROM team_games
    GROUP BY team
)

SELECT
    ROW_NUMBER() OVER (
        ORDER BY points DESC, goal_difference DESC, goals_scored DESC, team
    ) AS position,
    *
FROM team_stats
ORDER BY position;

-- 6. Teams full classification in 2025/2026
WITH team_games AS (
    SELECT
        HomeTeam AS team,
        FTHG AS goals_scored,
        FTAG AS goals_conceded,
        CASE
            WHEN FTR = 'H' THEN 'W'
            WHEN FTR = 'D' THEN 'D'
            ELSE 'L'
        END AS result
    FROM matches_2025_2026

    UNION ALL

    SELECT
        AwayTeam AS team,
        FTAG AS goals_scored,
        FTHG AS goals_conceded,
        CASE
            WHEN FTR = 'A' THEN 'W'
            WHEN FTR = 'D' THEN 'D'
            ELSE 'L'
        END AS result
    FROM matches_2025_2026
),

team_stats AS (
    SELECT
        team,
        COUNT(*) AS games,
        SUM(CASE WHEN result = 'W' THEN 1 ELSE 0 END) AS wins,
        SUM(CASE WHEN result = 'D' THEN 1 ELSE 0 END) AS draws,
        SUM(CASE WHEN result = 'L' THEN 1 ELSE 0 END) AS losses,
        SUM(goals_scored) AS goals_scored,
        SUM(goals_conceded) AS goals_conceded,
        SUM(goals_scored) - SUM(goals_conceded) AS goal_difference,
        SUM(CASE
            WHEN result = 'W' THEN 3
            WHEN result = 'D' THEN 1
            ELSE 0
        END) AS points
    FROM team_games
    GROUP BY team
)

SELECT
    ROW_NUMBER() OVER (
        ORDER BY points DESC, goal_difference DESC, goals_scored DESC, team
    ) AS position,
    *
FROM team_stats
ORDER BY position;
