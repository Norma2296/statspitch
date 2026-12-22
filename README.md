# Cricket Database Project

A simple SQLite database for cricket teams, players, and matches.

## Tables
- teams (team_id, team_name, country, coach)
- players (player_id, player_name, role, age, batting_style, team_id)
- matches (match_id, team1_id, team2_id, match_date, venue)
<img width="1249" height="768" alt="image" src="https://github.com/user-attachments/assets/1176f6c2-e5cc-43a3-8490-2466e0921c65" />

## Files
- schema.sql - creates the tables
- seed.sql - inserts sample data
- queries.sql - Step 4 and Step 5 queries

## How to Run
1. Open DB Browser for SQLite
2. Open New Database
3. Paste schema.sql in Execute SQL and Run
4. Paste seed.sql in Execute SQL and Run
5. Paste queries.sql one query at a time and Run                                                                               <img width="1249" height="768" alt="image" src="https://github.com/user-attachments/assets/271f129a-fa2c-4171-a6e0-6ec1bf4aa7f4" />
<img width="1249" height="768" alt="image" src="https://github.com/user-attachments/assets/f59b7d79-3c1b-45e9-b1b9-69d8a4adf196" />

## Step 5 - COUNT and MAX
Counts matches per venue and finds the venue with the most matches using COUNT(*) and MAX
<img width="1249" height="768" alt="image" src="https://github.com/user-attachments/assets/9f86a4a7-7b15-4c59-a396-0a2eff5ea0f6" />

## Internship

This project was built during the remote [SQL internship](https://www.skill-me-intern.in/internships/sql-databases?utm_source=github&utm_medium=readme&utm_campaign=project_readme) at [SkillMe](https://www.skill-me-intern.in/?utm_source=github&utm_medium=readme). Each weekly milestone was reviewed and approved by the SkillMe team.

[![SkillMe SQL internship](https://img.shields.io/static/v1?label=SkillMe&message=SQL%20internship&color=4f46e5)](https://www.skill-me-intern.in/portfolio.html?student_id=3749)

Verified Proof of Work: https://www.skill-me-intern.in/portfolio.html?student_id=3749
