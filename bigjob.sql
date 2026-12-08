CREATE DATABASE IF NOT EXISTS CarbonFootprint;

USE CarbonFootprint;
SELECT * FROM Country
WHERE Country LIKE '%World%'
   OR Country LIKE '%Europe%'
   OR Country LIKE '%America%'
   OR Country LIKE '%Asia%'
   OR Country LIKE '%Africa%'
   OR Country LIKE '%Income%';


USE CarbonFootprint

CREATE TABLE World SELECT *FROM Country WHERE Country IN(
    'World', 'East Asia & Pacific','Europe & Central','Latin America & Caribbean',
    'Middle East & North Africa','North America',
    'South Asia','SubSaharan Africa'
);

DELETE FROM Country
WHERE Country IN (
    'World',
    'East Asia & Pacific',
    'Europe & Central',
    'Latin America & Caribbean',
    'Middle East & North Africa',
    'North America',
    'South Asia',
    'SubSaharan Africa'
);

SELECT * FROM World;

-- 3 requetes SQL maximum d information sur les emissions en carbonne

SELECT Country, Coal, Gas, Oil, Hydro, Renewable, Nuclear FROM World ORDER BY (Coal + Gas + Oil) DESC

  --ASIE DU SUD + carbonné

SELECT Country, ROUND(Hydro + Renewable + Nuclear, 1) AS decarbonne
FROM Country
ORDER BY decarbonne DESC
LIMIT 10;
    -- ALBANIA le - carbonne

