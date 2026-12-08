import pandas as pd
from sqlalchemy import create_engine

df = pd.read_csv("carbon-footprint-data.csv", sep=";", encoding="latin1")
engine = create_engine("mysql+pymysql://root:Cissou13@127.0.0.1:3306/CarbonFootprint")
df.to_sql("Country", con=engine, if_exists="replace", index=False)

print("Import terminé ! Nombre de lignes :", len(df))
