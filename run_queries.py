from pathlib import Path
import pandas as pd
from sqlalchemy import create_engine

engine = create_engine("mysql+pymysql://root@localhost/export_db?unix_socket=/tmp/mysql.sock")
folder = Path(__file__).parent
queries = [q for q in (folder / "queries.sql").read_text().split(";") if q.strip()]

for name, query in zip(["yearly_growth", "top_countries", "fastest_growing"], queries):
    result = pd.read_sql(query, engine)
    result.to_csv(folder / f"{name}.csv", index=False)
    print(f"\n--- {name} ---\n{result.to_string(index=False)}")
