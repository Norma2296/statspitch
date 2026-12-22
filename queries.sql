-- 1. Players from one team - Barramundis
SELECT player_name, role, age, batting_style
FROM players
WHERE team_id = 1;

-- 2. Players from one team with team name - Aussies
SELECT players.player_name, players.role, players.age, teams.team_name
FROM players
JOIN teams ON players.team_id = teams.team_id
WHERE teams.team_name = 'Aussies';

-- 3. Matches at one venue - Bava Park
SELECT match_id, team1_id, team2_id, match_date, venue
FROM matches
WHERE venue = 'Bava Park';

-- 4. All matches with team names
SELECT matches.match_id, t1.team_name AS team1, t2.team_name AS team2, matches.match_date, matches.venue
FROM matches
JOIN teams AS t1 ON matches.team1_id = t1.team_id
JOIN teams AS t2 ON matches.team2_id = t2.team_id;

-- 5. All bowlers
SELECT player_name, age, batting_style, team_id
FROM players
WHERE role = 'Bowler';

-- 6. Players older than 30
SELECT player_name, age, role, team_id
FROM players
WHERE age > 30
ORDER BY age DESC;

-- 7. Teams from Papua New Guinea
SELECT team_name, country, coach
FROM teams
WHERE country = 'Papua New Guinea';

-- 8. Matches on one date
SELECT match_id, team1_id, team2_id, venue
FROM matches
WHERE match_date = '2026-01-05';

-- 1. Number of matches per venue
SELECT venue, COUNT(*) AS total_matches
FROM matches
GROUP BY venue;

-- 2. Venue with MAX matches
SELECT venue, COUNT(*) AS total_matches
FROM matches
GROUP BY venue
ORDER BY total_matches DESC
LIMIT 1;