from pathlib import Path
import pandas as pd
from sqlalchemy import create_engine

engine = create_engine("mysql+pymysql://root@localhost/export_db?unix_socket=/tmp/mysql.sock")

df = pd.read_csv(Path(__file__).parent / "exports_clean.csv")
df.to_sql("exports", engine, if_exists="replace", index=False)

print(pd.read_sql("SELECT product, COUNT(*) AS row_count FROM exports GROUP BY product", engine))
