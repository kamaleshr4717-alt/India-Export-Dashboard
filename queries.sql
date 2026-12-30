cat > queries.sql << 'EOF'
-- 1. Year-wise export value and growth for each product
WITH yearly AS (
  SELECT product, year, SUM(value_usd_mn) AS total
  FROM exports
  GROUP BY product, year
)
SELECT product, year, ROUND(total, 2) AS total_usd_mn,
  ROUND(100.0 * (total / LAG(total) OVER (PARTITION BY product ORDER BY year) - 1), 1) AS growth_pct
FROM yearly
ORDER BY product, year;

-- 2. Top 10 countries for each product in 2025-2026, with market share
WITH ranked AS (
  SELECT product, country, value_usd_mn,
    100.0 * value_usd_mn / SUM(value_usd_mn) OVER (PARTITION BY product) AS share_pct,
    ROW_NUMBER() OVER (PARTITION BY product ORDER BY value_usd_mn DESC) AS position
  FROM exports
  WHERE year = '2025-2026'
)
SELECT product, position, country, value_usd_mn, ROUND(share_pct, 1) AS share_pct
FROM ranked
WHERE position <= 10
ORDER BY product, position;

-- 3. Fastest growing markets, 2020-2021 to 2025-2026 (tiny markets left out)
WITH compare AS (
  SELECT product, country,
    SUM(CASE WHEN year = '2020-2021' THEN value_usd_mn ELSE 0 END) AS start_value,
    SUM(CASE WHEN year = '2025-2026' THEN value_usd_mn ELSE 0 END) AS end_value
  FROM exports
  WHERE country <> 'UNSPECIFIED'
  GROUP BY product, country
),
ranked AS (
  SELECT product, country, start_value, end_value,
    100.0 * (end_value / start_value - 1) AS growth_pct,
    ROW_NUMBER() OVER (PARTITION BY product ORDER BY end_value / start_value DESC) AS position
  FROM compare
  WHERE start_value >= 1 AND end_value >= 10
)
SELECT product, position, country, ROUND(start_value, 2) AS start_usd_mn,
  ROUND(end_value, 2) AS end_usd_mn, ROUND(growth_pct, 1) AS growth_pct
FROM ranked
WHERE position <= 5
ORDER BY product, position;
EOF