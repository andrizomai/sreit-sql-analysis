--MSBA Project SQL

--1. Create the 2 tables 
CREATE TABLE reit_info (
    ticker TEXT PRIMARY KEY,
    reit_name TEXT,
    sector TEXT,
    sponsor TEXT
);

CREATE TABLE monthly_metrics (
    metric_id INTEGER PRIMARY KEY,
    pricing_date DATE,
    ticker TEXT,
    share_price_sgd NUMERIC(10, 2),
    dividend_yield_percent NUMERIC(6, 4),
    ev_ebitda_ltm NUMERIC(10, 2),
    price_book_ltm NUMERIC(10, 6),
    price_eps_ltm NUMERIC(10, 2)

);

--changing metric_id type to keep the leading zeroes 
ALTER TABLE monthly_metrics
ALTER COLUMN metric_id TYPE CHAR(6);

--2. Import CSV files 

--3. Run queries
--1)Which 3 REITs had the highest average YoY share price growth? 

WITH yearly_prices AS (
    SELECT DISTINCT
        ticker,
        EXTRACT(YEAR FROM pricing_date) AS year,
        ROUND(
            LAST_VALUE(share_price_sgd) OVER (
                PARTITION BY ticker, EXTRACT(YEAR FROM pricing_date) 
                ORDER BY pricing_date
                ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
            ), 2
        ) AS end_of_year_price
    FROM monthly_metrics
),
yoy_growth AS (
    SELECT
        ticker,
        year,
        ROUND(
            (end_of_year_price - LAG(end_of_year_price, 1) OVER (
                PARTITION BY ticker ORDER BY year
            )) / LAG(end_of_year_price, 1) OVER (
                PARTITION BY ticker ORDER BY year
            ) * 100, 
            2
        ) AS yoy_growth_pct
    FROM yearly_prices
)
SELECT 
    ticker,
    ROUND(AVG(yoy_growth_pct), 2) AS avg_yoy_growth_pct
FROM yoy_growth
WHERE yoy_growth_pct IS NOT NULL
GROUP BY ticker
ORDER BY avg_yoy_growth_pct DESC
LIMIT 3;


--2) Which 3 REITs had the most stable share price? 
SELECT 
    ticker,
    ROUND(STDDEV(share_price_sgd), 2) as price_std_dev
FROM monthly_metrics
GROUP BY ticker
ORDER BY price_std_dev ASC
LIMIT 3;

--3) Which 3 REITs had the highest average annual dividend yield? 

SELECT
    ticker,
    ROUND(AVG(annual_yield) * 100, 2) AS avg_annual_dividend_yield_percent
FROM (
    SELECT
        ticker,
        EXTRACT(YEAR FROM pricing_date) AS year,
        AVG(dividend_yield_percent) AS annual_yield
    FROM monthly_metrics
    WHERE dividend_yield_percent IS NOT NULL
    GROUP BY ticker, EXTRACT(YEAR FROM pricing_date)
) AS yearly_yields
GROUP BY ticker
ORDER BY avg_annual_dividend_yield_percent DESC
LIMIT 3;

--4) Which 3 REITs had the most stable average dividend yield? 

SELECT
    ticker,
    ROUND(STDDEV(annual_yield) * 100, 2) AS sd_annual_dividend_yield_percent
FROM (
    SELECT
        ticker,
        EXTRACT(YEAR FROM pricing_date) AS year,
        AVG(dividend_yield_percent) AS annual_yield
    FROM monthly_metrics
    WHERE dividend_yield_percent IS NOT NULL
    GROUP BY ticker, EXTRACT(YEAR FROM pricing_date)
) AS yearly_yields
GROUP BY ticker
ORDER BY sd_annual_dividend_yield_percent ASC
LIMIT 3;

--5) Which 3 REITs was the most undervalued based on EV/EBITDA? 

SELECT
    ticker,
    ROUND(AVG(annual_ev_ebitda), 2) AS avg_annual_ev_ebitda
FROM (
    SELECT
        ticker,
        EXTRACT(YEAR FROM pricing_date) AS year,
        AVG(ev_ebitda_ltm) AS annual_ev_ebitda
    FROM monthly_metrics
    WHERE ev_ebitda_ltm IS NOT NULL
    GROUP BY ticker, EXTRACT(YEAR FROM pricing_date)
) AS yearly_ev_ebitda
GROUP BY ticker
ORDER BY avg_annual_ev_ebitda ASC
LIMIT 3;

--6) Which 3 REITs had the most stable EV/EBITDA? 

SELECT
    ticker,
    ROUND(STDDEV(annual_ev_ebitda), 2) AS sd_annual_ev_ebitda
FROM (
    SELECT
        ticker,
        EXTRACT(YEAR FROM pricing_date) AS year,
        AVG(ev_ebitda_ltm) AS annual_ev_ebitda
    FROM monthly_metrics
    WHERE ev_ebitda_ltm IS NOT NULL
    GROUP BY ticker, EXTRACT(YEAR FROM pricing_date)
) AS yearly_ev_ebitda
GROUP BY ticker
ORDER BY sd_annual_ev_ebitda ASC
LIMIT 3;

--7)Which three REITs was the most undervalued using the P/B method? 
SELECT 
    ticker,
    ROUND(AVG(price_book_ltm), 2) as avg_price_book
FROM monthly_metrics
WHERE price_book_ltm IS NOT NULL
GROUP BY ticker
ORDER BY avg_price_book ASC
LIMIT 3;

-- 8. Which three REITs was the most consistently undervalued based on the P/B method over the last 10 years (lowest SD)?
SELECT 
    ticker,
    ROUND(STDDEV(price_book_ltm), 2) as price_book_std_dev
FROM monthly_metrics
WHERE price_book_ltm IS NOT NULL
GROUP BY ticker
ORDER BY price_book_std_dev ASC
LIMIT 3;

-- 9. Which three REITs was the most undervalued using the P/E method?
-- Note: Lower P/E ratio typically indicates better value
SELECT 
    ticker,
    ROUND(AVG(price_eps_ltm), 2) as avg_price_eps
FROM monthly_metrics
WHERE price_eps_ltm IS NOT NULL
GROUP BY ticker
ORDER BY avg_price_eps ASC
LIMIT 3;

-- 10. Which three REITs was the most consistently undervalued based on the P/E method over the last 10 years (lowest SD)?
SELECT 
    ticker,
    ROUND(STDDEV(price_eps_ltm), 2) as price_eps_std_dev
FROM monthly_metrics
WHERE price_eps_ltm IS NOT NULL
GROUP BY ticker
ORDER BY price_eps_std_dev ASC
LIMIT 3;


