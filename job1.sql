-- Job 1 — Basic SELECT queries on the `world` table
USE hello_dbms;

-- Example: population of France
SELECT population
FROM world
WHERE name = 'France';

-- Q1: population of Germany
SELECT population
FROM world
WHERE name = 'Germany';

-- Q2: name and population of Sweden, Norway and Denmark
SELECT name, population
FROM world
WHERE name IN ('Sweden', 'Norway', 'Denmark');

-- Q3: countries with an area between 200,000 and 300,000 
SELECT name, area
FROM world
WHERE area > 200000 AND area < 300000;