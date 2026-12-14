
-- Prepare one team-level table for Power BI.
-- Each match has two rows: one for the home team and one for the away team.

CREATE OR REPLACE TABLE team_matches AS
WITH all_matches AS (
    SELECT '2024/2025' AS Season, *
    FROM matches_2024_2025

    UNION ALL

    SELECT '2025/2026' AS Season, *
    FROM matches_2025_2026
),

numbered_matches AS (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY Season, Date, HomeTeam, AwayTeam
        ) AS MatchId,
        CAST(Date AS DATE) AS MatchDate,
        *
    FROM all_matches
)

SELECT
    MatchId,
    Season,
    MatchDate,
    HomeTeam AS Team,
    AwayTeam AS Opponent,
    'Home' AS Venue,
    FTHG AS GoalsFor,
    FTAG AS GoalsAgainst,
    CASE
        WHEN FTR = 'H' THEN 'W'
        WHEN FTR = 'D' THEN 'D'
        ELSE 'L'
    END AS Result,
    CASE
        WHEN FTR = 'H' THEN 3
        WHEN FTR = 'D' THEN 1
        ELSE 0
    END AS Points,
    HTHG AS HalfTimeGoalsFor,
    HTAG AS HalfTimeGoalsAgainst,
    HS AS Shots,
    HST AS ShotsOnTarget,
    HF AS Fouls,
    HC AS Corners,
    HY AS YellowCards,
    HR AS RedCards
FROM numbered_matches

UNION ALL

SELECT
    MatchId,
    Season,
    MatchDate,
    AwayTeam AS Team,
    HomeTeam AS Opponent,
    'Away' AS Venue,
    FTAG AS GoalsFor,
    FTHG AS GoalsAgainst,
    CASE
        WHEN FTR = 'A' THEN 'W'
        WHEN FTR = 'D' THEN 'D'
        ELSE 'L'
    END AS Result,
    CASE
        WHEN FTR = 'A' THEN 3
        WHEN FTR = 'D' THEN 1
        ELSE 0
    END AS Points,
    HTAG AS HalfTimeGoalsFor,
    HTHG AS HalfTimeGoalsAgainst,
    "AS" AS Shots,
    AST AS ShotsOnTarget,
    AF AS Fouls,
    AC AS Corners,
    AY AS YellowCards,
    AR AS RedCards
FROM numbered_matches;


-- Validate the number of matches and rows in each season.
SELECT
    Season,
    COUNT(*) AS team_rows,
    COUNT(DISTINCT MatchId) AS matches,
    COUNT(*) FILTER (WHERE MatchDate IS NULL) AS missing_dates
FROM team_matches
GROUP BY Season
ORDER BY Season;


-- Export the table for Power BI.
COPY team_matches TO 'data/processed/team_matches.csv'
(FORMAT CSV, HEADER TRUE);
