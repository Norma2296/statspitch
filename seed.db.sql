BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS matches (
    match_id INTEGER NOT NULL PRIMARY KEY,
    team1_id INTEGER NOT NULL,
    team2_id INTEGER NOT NULL,
    match_date TEXT NOT NULL,
    venue TEXT NOT NULL,
    winner_team_id INTEGER,
    FOREIGN KEY (team1_id) REFERENCES teams(team_id),
    FOREIGN KEY (team2_id) REFERENCES teams(team_id),
    FOREIGN KEY (winner_team_id) REFERENCES teams(team_id)
);
CREATE TABLE IF NOT EXISTS players (
    player_id INTEGER NOT NULL PRIMARY KEY,
    player_name TEXT NOT NULL,
    team_id INTEGER NOT NULL,
    role TEXT NOT NULL,
    age INTEGER NOT NULL,
    batting_style TEXT NOT NULL,
    FOREIGN KEY (team_id) REFERENCES teams(team_id)
);
CREATE TABLE IF NOT EXISTS teams (
    team_id INTEGER NOT NULL PRIMARY KEY,
    team_name TEXT NOT NULL,
    country TEXT NOT NULL,
    coach TEXT NOT NULL
);
INSERT INTO "matches" ("match_id","team1_id","team2_id","match_date","venue","winner_team_id") VALUES (1,1,2,'2026-01-05','Bava Park',NULL),
 (2,3,4,'2026-01-06','Bava Park',NULL),
 (3,5,1,'2026-01-07','Bava Park',NULL),
 (4,2,3,'2026-01-08','Bava Park',NULL),
 (5,4,5,'2026-01-09','Bava Park',NULL),
 (6,1,3,'2026-01-10','Bava Park',NULL),
 (7,2,5,'2026-01-11','Bava Park',NULL),
 (8,4,1,'2026-01-12','Bava Park',NULL),
 (9,3,5,'2026-01-13','Bava Park',NULL),
 (10,2,4,'2026-01-14','Bava Park',NULL);
INSERT INTO "players" ("player_id","player_name","team_id","role","age","batting_style") VALUES (1,'Assad Vala',1,'Batsman',32,'Right-hand'),
 (2,'Tony Ura',1,'Batsman',30,'Right-hand'),
 (3,'Norman Vanua',1,'All-Rounder',28,'Right-hand'),
 (4,'Sese Bau',1,'Batsman',27,'Left-hand'),
 (5,'Kiplin Doriga',1,'Wicketkeeper',25,'Right-hand'),
 (6,'Alei Nao',1,'Bowler',24,'Right-hand'),
 (7,'David Warner',2,'Batsman',33,'Left-hand'),
 (8,'Travis Head',2,'Batsman',29,'Left-hand'),
 (9,'Pat Cummins',2,'Bowler',31,'Right-hand'),
 (10,'Glenn Maxwell',2,'All-Rounder',32,'Right-hand'),
 (11,'Alex Carey',2,'Wicketkeeper',30,'Left-hand'),
 (12,'Adam Zampa',2,'Bowler',30,'Right-hand'),
 (13,'Kane Williamson',3,'Batsman',32,'Right-hand'),
 (14,'Devon Conway',3,'Wicketkeeper',31,'Left-hand'),
 (15,'Daryl Mitchell',3,'Batsman',31,'Right-hand'),
 (16,'Mitchell Santner',3,'All-Rounder',30,'Left-hand'),
 (17,'Trent Boult',3,'Bowler',33,'Right-hand'),
 (18,'Lockie Ferguson',3,'Bowler',31,'Right-hand'),
 (19,'Jone Waqa',4,'Batsman',26,'Right-hand'),
 (20,'Seru Ratu',4,'Batsman',24,'Left-hand'),
 (21,'Peni Koto',4,'All-Rounder',27,'Right-hand'),
 (22,'Meli Nace',4,'Wicketkeeper',23,'Right-hand'),
 (23,'Viliame Tiko',4,'Bowler',25,'Right-hand'),
 (24,'Josaia Vei',4,'Bowler',26,'Left-hand'),
 (25,'Mikaele Tui',5,'Batsman',28,'Right-hand'),
 (26,'Faafou Sione',5,'Batsman',25,'Left-hand'),
 (27,'Luka Peni',5,'All-Rounder',27,'Right-hand'),
 (28,'Tana Misi',5,'Wicketkeeper',24,'Right-hand'),
 (29,'Sefu Lagi',5,'Bowler',26,'Right-hand'),
 (30,'Iosefa Nua',5,'Bowler',25,'Left-hand');
INSERT INTO "teams" ("team_id","team_name","country","coach") VALUES (1,'Barramundis','Papua New Guinea','John Reva'),
 (2,'Aussies','Australia','Steve Smith'),
 (3,'Black Caps','New Zealand','Mike Hesson'),
 (4,'Fiji Warriors','Fiji','Samu Koro'),
 (5,'Samoa Stars','Samoa','Tui Faumuina');
COMMIT;
