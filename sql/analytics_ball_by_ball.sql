-- - Ball By Ball Analytics Table
CREATE OR REPLACE TABLE `ipl_analytics.ball_by_ball` AS
SELECT
  ID AS match_number,
  Innings,
  Overs,
  BallNumber,
  Batter,
  Bowler,
  NonStriker,
  ExtraType,
  BatsmanRun,
  ExtrasRun,
  TotalRun,
  IsWicketDelivery,
  PlayerOut,
  Kind AS dismissal_kind,
  FieldersInvolved,
  BattingTeam
FROM `ipl_raw.ball_by_ball_raw`;
