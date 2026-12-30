import pandas as pd
names = {"U S A": "United States", "U K": "United Kingdom", "U ARAB EMTS": "United Arab Emirates",
         "CHINA P RP": "China", "BANGLADESH PR": "Bangladesh", "VIETNAM SOC REP": "Vietnam",
         "KOREA RP": "South Korea", "EGYPT A RP": "Egypt", "SRI LANKA DSR": "Sri Lanka",
         "SAUDI ARAB": "Saudi Arabia", "NETHERLAND": "Netherlands", "TANZANIA REP": "Tanzania"}
df = pd.read_csv("exports_clean.csv")
df["country"] = df["country"].map(lambda c: names.get(c, c.title()))
df.to_csv("tableau_data.csv", index=False)
print(len(df), "rows saved")
