"""Load the 'countries of the world' CSV file into the MySQL table `world`."""

import pandas as pd
from sqlalchemy import create_engine

CSV_PATH = "data/countries of the world.csv"
DATABASE_URL = "mysql+pymysql://root@localhost/hello_dbms"

COLUMN_NAMES = [
    "name", "region", "population", "area", "pop_density",
    "coastline", "net_migration", "infant_mortality", "gdp", "literacy",
    "phones", "arable", "crops", "other", "climate",
    "birthrate", "deathrate", "agriculture", "industry", "service",
]

# The dataset has no continent column: we build it from the region
REGION_TO_CONTINENT = {
    "WESTERN EUROPE": "Europe",
    "EASTERN EUROPE": "Europe",
    "BALTICS": "Europe",
    "C.W. OF IND. STATES": "Eurasia",
    "NEAR EAST": "Asia",
    "ASIA (EX. NEAR EAST)": "Asia",
    "NORTHERN AFRICA": "Africa",
    "SUB-SAHARAN AFRICA": "Africa",
    "NORTHERN AMERICA": "North America",
    "LATIN AMER. & CARIB": "Latin America",
    "OCEANIA": "Oceania",
}

# 1. EXTRACT: read the raw CSV file
df = pd.read_csv(CSV_PATH, decimal=",")

# 2. TRANSFORM: clean the data
df.columns = COLUMN_NAMES
df["name"] = df["name"].str.strip()
df["region"] = df["region"].str.strip()
df["continent"] = df["region"].map(REGION_TO_CONTINENT)

# 3. LOAD: send the clean table to MySQL
engine = create_engine(DATABASE_URL)
df.to_sql("world", engine, if_exists="replace", index=False)

print(f"{len(df)} rows loaded into table 'world'")