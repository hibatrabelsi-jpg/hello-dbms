-- Big job — Analysis of the CarbonFootprint database
USE CarbonFootprint;

-- 1. Average energy mix of the 141 countries (%)
SELECT ROUND(AVG(coal), 1)      AS coal,
       ROUND(AVG(gas), 1)       AS gas,
       ROUND(AVG(oil), 1)       AS oil,
       ROUND(AVG(hydro), 1)     AS hydro,
       ROUND(AVG(renewable), 1) AS renewable,
       ROUND(AVG(nuclear), 1)   AS nuclear
FROM country;

-- 2. Contribution of each source to the CO2 emissions of every country (gCO2/kWh)
--    contribution = share of the source (%) x median emission of the source (IPCC 2014)
SELECT name,
       ROUND(coal * 820 / 100)     AS coal_co2,
       ROUND(gas * 490 / 100)      AS gas_co2,
       ROUND(oil * 740 / 100)      AS oil_co2,
       ROUND(hydro * 24 / 100)     AS hydro_co2,
       ROUND(renewable * 41 / 100) AS renewable_co2,
       ROUND(nuclear * 12 / 100)   AS nuclear_co2,
       ROUND((coal * 820 + gas * 490 + oil * 740 + hydro * 24
              + renewable * 41 + nuclear * 12) / 100) AS total_co2
FROM country
ORDER BY total_co2 DESC;

-- 3. The 5 cleanest countries
SELECT name,
       ROUND((coal * 820 + gas * 490 + oil * 740 + hydro * 24
              + renewable * 41 + nuclear * 12) / 100) AS total_co2
FROM country
ORDER BY total_co2 ASC
LIMIT 5;

-- 4. Emissions of the world regions
SELECT region,
       ROUND((coal * 820 + gas * 490 + oil * 740 + hydro * 24
              + renewable * 41 + nuclear * 12) / 100) AS total_co2
FROM world
ORDER BY total_co2 DESC;

-- 5. How many countries depend on coal for more than half of their electricity?
SELECT COUNT(*) AS coal_dependent_countries
FROM country
WHERE coal > 50;

-- Observations:
-- * The dirtiest electricity comes from coal: Botswana (817 g), Kosovo, Mongolia, South Africa.
--   19 countries produce more than half of their electricity with coal.
-- * The cleanest electricity comes from hydro and nuclear: Switzerland (23 g), Albania (24 g),
--   Paraguay, Nepal. France (46 g) is low thanks to nuclear (78%).
-- * The world average is 478 gCO2/kWh. South Asia (627 g) and East Asia (585 g) are the
--   most emitting regions; Latin America (273 g) is the cleanest thanks to hydro (46%).