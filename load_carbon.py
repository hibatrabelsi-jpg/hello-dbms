"""Load the carbon footprint CSV into the MySQL tables `country` and `world`."""
import pandas as pd
from sqlalchemy import create_engine

CSV_PATH = "data/carbon-footprint-data.csv"
DATABASE_URL = "mysql+pymysql://root@localhost/CarbonFootprint"

# Extract: semicolon-separated file, Windows encoding, keep the blank line
df = pd.read_csv(CSV_PATH, sep=";", encoding="cp1252", skip_blank_lines=False)

# Transform: lowercase column names and fix two typos in the region names
df.columns = ["name", "coal", "gas", "oil", "hydro", "renewable", "nuclear"]
df["name"] = df["name"].str.replace("\xad", "-").str.replace("Afrika", "Africa")

# The blank line separates countries (above) from world regions (below)
blank_line = df[df["name"].isna()].index[0]
country = df.iloc[:blank_line]
world = df.iloc[blank_line + 1:].rename(columns={"name": "region"})

# Load: append into the tables created by carbon_footprint.sql
engine = create_engine(DATABASE_URL)
country.to_sql("country", engine, if_exists="append", index=False)
world.to_sql("world", engine, if_exists="append", index=False)

print(f"{len(country)} countries and {len(world)} regions loaded")

