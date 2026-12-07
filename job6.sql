-- Job 6 — Aggregate functions (SUM, COUNT, GROUP BY, HAVING) on the `world` table
USE hello_dbms;

-- Q1: total world population
SELECT SUM(population) AS world_population
FROM world;

-- Q2: total population of each continent
SELECT continent, SUM(population) AS total_population
FROM world
GROUP BY continent;

-- Q3: total GDP of each continent
-- (gdp is per capita in our data, so total GDP = gdp * population)
SELECT continent, SUM(gdp * population) AS total_gdp
FROM world
GROUP BY continent;

-- Q4: total GDP of Africa
SELECT SUM(gdp * population) AS africa_gdp
FROM world
WHERE continent = 'Africa';

-- Q5: number of countries with an area >= 1,000,000
-- (area is in square miles in our dataset)
SELECT COUNT(*) AS big_countries
FROM world
WHERE area >= 1000000;

-- Q6: total population of the Baltic states
SELECT SUM(population) AS baltic_population
FROM world
WHERE name IN ('Estonia', 'Latvia', 'Lithuania');

-- Q7: number of countries in each continent
SELECT continent, COUNT(*) AS nb_countries
FROM world
GROUP BY continent;

-- Q8: continents with a total population of at least 100 million
SELECT continent, SUM(population) AS total_population
FROM world
GROUP BY continent
HAVING SUM(population) >= 100000000;