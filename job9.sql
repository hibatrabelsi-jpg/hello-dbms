-- Job 9 — Insights on 6+ unexplored variables of the `world` table
USE hello_dbms;

-- 1. LITERACY: average literacy rate by continent
SELECT continent,
       ROUND(AVG(literacy), 1) AS avg_literacy,
       MIN(literacy) AS min_literacy
FROM world
GROUP BY continent
ORDER BY avg_literacy DESC;
-- Insight: Europe/Eurasia/North America are close to 98%, Africa averages 63%
-- with a minimum of 17.6%: the education gap is the widest between continents.

-- 2. INFANT MORTALITY: the 5 worst countries, then the average by continent
SELECT name, continent, infant_mortality
FROM world
ORDER BY infant_mortality DESC
LIMIT 5;

SELECT continent, ROUND(AVG(infant_mortality), 1) AS avg_infant_mortality
FROM world
GROUP BY continent
ORDER BY avg_infant_mortality DESC;
-- Insight: Africa averages 75.7 deaths per 1000 births, ten times Europe (7.2).
-- 4 of the 5 worst countries are African (Angola: 191).

-- 3. BIRTHRATE vs DEATHRATE: natural growth = births - deaths (per 1000 people)
SELECT name, birthrate, deathrate, ROUND(birthrate - deathrate, 1) AS natural_growth
FROM world
ORDER BY natural_growth DESC
LIMIT 5;

SELECT continent, COUNT(*) AS shrinking_countries
FROM world
WHERE birthrate < deathrate
GROUP BY continent;
-- Insight: 25 countries have more deaths than births, 18 of them in Europe:
-- the European population is ageing and would shrink without migration.

-- 4. NET MIGRATION: countries that attract / lose the most people (per 1000 people)
SELECT name, net_migration
FROM world
ORDER BY net_migration DESC
LIMIT 5;

SELECT name, net_migration
FROM world
WHERE net_migration IS NOT NULL
ORDER BY net_migration ASC
LIMIT 5;
-- Insight: small rich states (Qatar, Kuwait, Cayman Islands) attract the most migrants,
-- while small Pacific islands (Micronesia, American Samoa) lose about 2% of their people per year.

-- 5. ARABLE LAND and CROPS (% of the territory) by continent
SELECT continent,
       ROUND(AVG(arable), 1) AS avg_arable,
       ROUND(AVG(crops), 1)  AS avg_crops
FROM world
GROUP BY continent
ORDER BY avg_arable DESC;
-- Insight: Europe has the most arable land (22%), while Oceania has the least arable land
-- but the most permanent crops (15%): plantations such as coconut or sugar cane.

-- 6. ECONOMIC STRUCTURE: share of agriculture / industry / services in GDP (%)
SELECT continent,
       ROUND(AVG(agriculture) * 100, 1) AS agriculture_pct,
       ROUND(AVG(industry) * 100, 1)    AS industry_pct,
       ROUND(AVG(service) * 100, 1)     AS service_pct
FROM world
GROUP BY continent
ORDER BY agriculture_pct DESC;
-- Insight: agriculture is 27% of GDP in Africa but only 1.4% in North America,
-- where services reach 79%: the richer the economy, the bigger the service sector.