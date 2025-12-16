
--- Matches Analytics Table 
CREATE OR REPLACE TABLE `ipl_analytics.matches` AS
SELECT
  match_number,
  team1,
  team2,
  match_date,
  toss_winner,
  toss_decision,
  result,
  eliminator,
  winner,
  player_of_match,
  venue,
  city,
  team1_players,
  team2_players
FROM `ipl_raw.match_info_raw`;
