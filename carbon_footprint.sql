-- Big job — CarbonFootprint database: schema
-- Share (%) of each energy source in electricity production in 2015
DROP DATABASE IF EXISTS CarbonFootprint;
CREATE DATABASE IF NOT EXISTS CarbonFootprint;
USE CarbonFootprint;

-- One row per country
CREATE TABLE country (
    name      VARCHAR(100) PRIMARY KEY,
    coal      FLOAT,
    gas       FLOAT,
    oil       FLOAT,
    hydro     FLOAT,
    renewable FLOAT,
    nuclear   FLOAT
);

-- One row per world region (World, North America, South Asia...)
CREATE TABLE world (
    region    VARCHAR(100) PRIMARY KEY,
    coal      FLOAT,
    gas       FLOAT,
    oil       FLOAT,
    hydro     FLOAT,
    renewable FLOAT,
    nuclear   FLOAT
);