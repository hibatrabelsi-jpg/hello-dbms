-- Job 4 — Queries on the `nobel` table
Use hello_dbms;

-- Q1: Nobel prizes of 1986
SELECT *
FROM nobel
WHERE yr = 1986;

-- Q2: Nobel prize in Literature of 1967
SELECT *
FROM nobel
WHERE yr = 1967 AND subject = 'Literature';

-- Q3: year and subject of Albert Einstein's prize
SELECT yr, subject
FROM nobel
WHERE winner = 'Albert Einstein';

-- Q4: Literature winners from 1980 to 1989 included
SELECT *
FROM nobel
WHERE subject = 'Literature' AND yr BETWEEN 1980 AND 1989 ORDER BY yr;

-- Q5a: winners of the prize in Mathematics
SELECT *
FROM nobel
WHERE subject = 'Mathematics';

-- Q5b: how many are there?
SELECT COUNT(*)
FROM nobel
WHERE subject = 'Mathematics';

