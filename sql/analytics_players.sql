-- - 2024 Players Analytics Table
CREATE OR REPLACE TABLE `ipl_analytics.players` AS
SELECT
  ID AS player_id,
  Name,
  longName,
  battingName,
  fieldingName,
  dob,
  battingStyles,
  bowlingStyles,
  playingRoles,
  espn_url
FROM `ipl_raw.players_2024_raw`;
