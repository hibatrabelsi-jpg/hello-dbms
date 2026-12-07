-- Job 5 — Subqueries on the `world` table
USE hello_dbms;

-- Q1: countries with a larger population than Russia
SELECT name, population
FROM world
WHERE population > (SELECT population FROM world WHERE name = 'Russia');

-- Q2: European countries with a higher GDP per capita than Italy
SELECT name, gdp
FROM world
WHERE continent = 'Europe'
AND gdp > (SELECT gdp FROM world WHERE name = 'Italy');

-- Q3: countries with a population larger than the United Kingdom but smaller than Germany
SELECT name, population
FROM world
WHERE population > (SELECT population FROM world WHERE name = 'United Kingdom')
AND population < (SELECT population FROM world WHERE name = 'Germany');

-- Q4: population of each European country as a percentage of Germany's population
SELECT name,
       CONCAT(ROUND(100 * population / (SELECT population FROM world WHERE name = 'Germany')), '%') AS percentage
FROM world
WHERE continent = 'Europe';

-- Q5: largest country (by area) of each continent
SELECT continent, name, area
FROM world AS x
WHERE area >= ALL (SELECT area
                   FROM world AS y
                   WHERE y.continent = x.continent);


-- Q6: continents where every country has a population <= 25,000,000
SELECT DISTINCT continent
FROM world AS x
WHERE 25000000 >= ALL (SELECT population FROM world AS y WHERE y.continent = x.continent);