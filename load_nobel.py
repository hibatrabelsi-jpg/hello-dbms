"""Load the official Nobel Prize CSV file into the MySQL table `nobel`."""

import pandas as pd
from sqlalchemy import create_engine

CSV_PATH = "data/nobel_prizes.csv"
DATABASE_URL = "mysql+pymysql://root@localhost/hello_dbms"

# 1. EXTRACT: read the raw CSV file
df = pd.read_csv(CSV_PATH)

# 2. TRANSFORM: keep only the 3 columns of the subject
nobel = pd.DataFrame()
nobel["yr"] = df["year"]
nobel["subject"] = df["category"].str.capitalize()
nobel["winner"] = (df["firstname"].fillna("") + " " + df["surname"].fillna("")).str.strip()

# 3. LOAD: send the clean table to MySQL
engine = create_engine(DATABASE_URL)
nobel.to_sql("nobel", engine, if_exists="replace", index=False)

print(f"{len(nobel)} rows loaded into table 'nobel'")