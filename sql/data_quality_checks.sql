-- Missing winners
SELECT COUNT(*) FROM `ipl_analytics.matches`
WHERE winner IS NULL OR winner = '';

-- Invalid wickets
SELECT COUNT(*) FROM `ipl_analytics.ball_by_ball`
WHERE IsWicketDelivery = 1 AND PlayerOut IS NULL;
