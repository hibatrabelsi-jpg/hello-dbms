-- Job 7 - Joins on the UEFA EURO 2012 database (game, goal, eteam)
-- Data: SQLZoo euro2012 dump, loaded with:
-- mysql -u root hello_dbms < data/euro2012/euro2012.sql
USE hello_dbms;

-- Q1: cardinalites
-- eteam 1 — N game : a team plays several games (as team1 or team2)
-- game  1 — N goal : a game can have 0, 1 or many goals (goal.matchid -> game.id)
-- eteam 1 — N goal : a team scores many goals         (goal.teamid  -> eteam.id)

-- Q2: match id and player for every goal scored by Germany
SELECT matchid, player
FROM goal
WHERE teamid = 'GER';

-- Q3: id, stadium, team1, team2 for game 1012
SELECT id, stadium, team1, team2
FROM game
WHERE id = 1012;

-- Q4: player, teamid, stadium and date of every German goal
SELECT player, teamid, stadium, mdate
FROM game
JOIN goal ON game.id = goal.matchid
WHERE teamid = 'GER';

-- Q5: team1, team2 and player for every goal scored by a player called Mario
SELECT team1, team2, player
FROM game
JOIN goal ON game.id = goal.matchid
WHERE player LIKE 'Mario%';

-- Q6: join goal and eteam (first 10 rows only, for readability)
SELECT *
FROM goal
JOIN eteam ON goal.teamid = eteam.id
LIMIT 10;

-- Q7: player, teamid, coach and time for goals scored in the first 10 minutes
SELECT player, teamid, coach, gtime
FROM goal
JOIN eteam ON goal.teamid = eteam.id
WHERE gtime <= 10;

-- Q8: match dates and team name when 'Fernando Santos' was the team1 coach
SELECT mdate, teamname
FROM game
JOIN eteam ON game.team1 = eteam.id
WHERE coach = 'Fernando Santos';

-- Q9: players for every goal scored in a game played at 'National Stadium, Warsaw'
SELECT player
FROM game
JOIN goal ON game.id = goal.matchid
WHERE stadium = 'National Stadium, Warsaw';

-- Q10: total number of goals scored by each team
SELECT teamid, COUNT(*) AS nb_goals
FROM goal
GROUP BY teamid
ORDER BY nb_goals DESC;

-- Q11: number of goals scored in each stadium
SELECT stadium, COUNT(*) AS goals
FROM game
JOIN goal ON game.id = goal.matchid
GROUP BY stadium;

-- Q12: for every match where France scored: match id, date and number of French goals
SELECT matchid, mdate, COUNT(*) AS france_goals
FROM game
JOIN goal ON game.id = goal.matchid
WHERE teamid = 'FRA'
GROUP BY matchid, mdate;