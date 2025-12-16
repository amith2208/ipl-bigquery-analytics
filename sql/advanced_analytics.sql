-- Top Batsmen
SELECT Batter, SUM(BatsmanRun) total_runs
FROM `ipl_analytics.ball_by_ball`
GROUP BY Batter
ORDER BY total_runs DESC
LIMIT 10;

-- Top Bowlers
SELECT Bowler, COUNT(*) wickets
FROM `ipl_analytics.ball_by_ball`
WHERE IsWicketDelivery = 1
GROUP BY Bowler
ORDER BY wickets DESC
LIMIT 10;

-- Team Runs
SELECT BattingTeam, SUM(TotalRun) team_runs
FROM `ipl_analytics.ball_by_ball`
GROUP BY BattingTeam;

-- Strike Rate
SELECT Batter,
       SUM(BatsmanRun)*100.0/COUNT(*) strike_rate
FROM `ipl_analytics.ball_by_ball`
GROUP BY Batter
HAVING COUNT(*) >= 500
ORDER BY strike_rate DESC
LIMIT 10;

-- Venue Analysis
SELECT m.venue, AVG(b.TotalRun) avg_runs
FROM `ipl_analytics.ball_by_ball` b
JOIN `ipl_analytics.matches` m
ON b.match_number = m.match_number
GROUP BY m.venue;

-- Toss Impact
SELECT toss_decision,
       COUNTIF(winner = toss_winner) wins
FROM `ipl_analytics.matches`
GROUP BY toss_decision;