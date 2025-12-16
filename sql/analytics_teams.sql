-- - Teams Analytics Table
CREATE OR REPLACE TABLE `ipl_analytics.teams` AS
SELECT
  espn_id AS team_id,
  team_name,
  url
FROM `ipl_raw.teams_raw`;
