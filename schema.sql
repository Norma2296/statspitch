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
COMMIT;
