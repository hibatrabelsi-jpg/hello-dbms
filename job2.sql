-- Job 2 — Pattern matching with LIKE on the `world` table
USE hello_dbms;

-- Q1: countries starting with B
SELECT name
FROM world
WHERE name LIKE 'B%';

-- Q2: countries starting with Al
SELECT name
FROM world
WHERE name LIKE 'Al%';

-- Q3: countries ending with y
SELECT name
FROM world
WHERE name LIKE '%y';

-- Q4: countries ending with land
SELECT name
FROM world
WHERE name LIKE '%land';

-- Q5: countries containing w
SELECT name
FROM world
WHERE name LIKE '%w%';

-- Q6: countries containing oo or ee
SELECT name
FROM world
WHERE name LIKE '%oo%' OR name LIKE '%ee%';

-- Q7: countries containing at least three a
SELECT name
FROM world
WHERE name LIKE '%a%a%a%';

-- Q8: countries with r as second letter
SELECT name
FROM world
WHERE name LIKE '_r%';