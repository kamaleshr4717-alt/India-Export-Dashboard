# India's Export Markets for Coimbatore Products

[Live dashboard](https://public.tableau.com/app/profile/kamalesh.2006/viz/IndiaExportMarketsDashboard/Dashboard1)

India-level export data (2020-21 to 2025-26) for cotton yarn (HS 5205), pumps (8413)
and iron/steel castings (7325), from the Ministry of Commerce Tradestat Data Bank.

## Pipeline
PDF reports -> Python cleaning -> MySQL -> SQL analysis -> Tableau Public

## Key findings
- Pump exports grew 86%, from $865M to $1,605M.
- Bangladesh bought 43% of cotton yarn exports in 2025-26.
- The USA was the top buyer of pumps (26%) and castings (29%) in 2025-26.

## How to run
1. pip install -r requirements.txt
2. Put the PDFs in data/<hs_code>/ and run clean_trade.py
3. Create the MySQL database export_db
4. Run load_mysql.py, then run_queries.py
