--- 2024 Players Details Raw Table
CREATE OR REPLACE EXTERNAL TABLE `ipl_raw.2024_players_details_raw`
OPTIONS (
  format = 'CSV',
  uris = ['gs://ipl-data-20/raw/2024_players_details.csv'],
  max_bad_records = 10000
);

--- Ball By Ball Match Data Raw Table
CREATE OR REPLACE EXTERNAL TABLE `ipl_raw.Ball_By_Ball_Match_Data_raw`
OPTIONS (
  format = 'CSV',
  uris = ['gs://ipl-data-20/raw/Ball_By_Ball_Match_Data.csv'],
  max_bad_records = 10000
);

--- Match Info Raw Table
CREATE OR REPLACE EXTERNAL TABLE `ipl_raw.Match_Info_raw`
OPTIONS (
  format = 'CSV',
  uris = ['gs://ipl-data-20/raw/Match_Info.csv'],
  max_bad_records = 10000
);


--- Teams Info Raw Table
CREATE OR REPLACE EXTERNAL TABLE `ipl_raw.teams_info_raw`
OPTIONS (
  format = 'CSV',
  uris = ['gs://ipl-data-20/raw/teams_info.csv'],
  max_bad_records = 10000
);