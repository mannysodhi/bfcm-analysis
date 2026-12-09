-- Q1: Black Friday vs Cyber Monday online spend by year, 2017-2026
SELECT
  year, 
  MAX(CASE WHEN day = 'black_friday' THEN online_spend_bn  END) AS black_friday,
  MAX(CASE WHEN day = 'cyber_monday' THEN online_spend_bn  END) AS cyber_monday
FROM adobe
WHERE day IN ('black_friday' , 'cyber_monday') AND year >= 2017
GROUP BY year
ORDER BY year ASC;

-- Q2: YoY growth by day, calculated vs Adobe's reported

WITH base AS( SELECT 
    year,
    day,
    online_spend_bn,
    LAG(online_spend_bn) OVER (PARTITION BY day ORDER BY year) AS prev_spend,
    yoy_pct
FROM adobe
WHERE day IN ('black_friday' , 'cyber_monday', 'thanksgiving') AND year >= 2017
)

SELECT 
    *,
    ROUND( (online_spend_bn/prev_spend - 1) * 100  , 1) AS calc_yoy_pct,
    ROUND(((online_spend_bn/prev_spend - 1) * 100) -  yoy_pct,1) AS diff
FROM base
ORDER BY day, year;

-- Q3 & 4: Gap, ratio and Cyber Monday's share of BF+CM spend (hypothesis test)

WITH gap AS(
    SELECT
  year, 
  MAX(CASE WHEN day = 'black_friday' THEN online_spend_bn  END) AS black_friday,
  MAX(CASE WHEN day = 'cyber_monday' THEN online_spend_bn  END) AS cyber_monday
FROM adobe
WHERE day IN ('black_friday' , 'cyber_monday') AND year >= 2017
GROUP BY year
)

SELECT
    *,
    ROUND(cyber_monday - black_friday, 2) AS gap_bn,
    ROUND(cyber_monday / black_friday ,2) AS cm_to_bf_ratio,
    ROUND(cyber_monday / (cyber_monday + black_friday) * 100 ,2) AS cm_share_pct
FROM gap
ORDER BY year;

-- Q5: which day grew faster each year?

WITH a AS( SELECT 
    year,
    day,
    online_spend_bn,
    LAG(online_spend_bn) OVER (PARTITION BY day ORDER BY year) AS prev_spend,
    yoy_pct
FROM adobe
WHERE day IN ('black_friday' , 'cyber_monday', 'thanksgiving') AND year >= 2017
),

b AS (SELECT 
            *,
            ROUND( (online_spend_bn/prev_spend - 1) * 100  , 1) AS calc_yoy_pct
        FROM a
),

c as (SELECT
        year, 
        MAX(CASE WHEN day = 'black_friday' THEN calc_yoy_pct  END) AS black_friday,
        MAX(CASE WHEN day = 'cyber_monday' THEN calc_yoy_pct  END) AS cyber_monday
    FROM b
    WHERE day IN ('black_friday' , 'cyber_monday') AND year >= 2018
    GROUP BY year)

SELECT 
    *,
    CASE WHEN black_friday > cyber_monday THEN 'black_friday' ELSE 'cyber_monday' END AS faster_day
FROM c
ORDER BY year;

-- Q6: Adobe vs. Salesforce

WITH adobe_tbl AS (
   SELECT
  year, 
  MAX(CASE WHEN day = 'black_friday' THEN online_spend_bn  END) AS adobe_bf,
  MAX(CASE WHEN day = 'cyber_monday' THEN online_spend_bn  END) AS adobe_cm
FROM adobe
WHERE day IN ('black_friday' , 'cyber_monday') AND year >= 2017
GROUP BY year
ORDER BY year ASC
),

sf_tbl AS (
    SELECT
  year, 
  MAX(CASE WHEN day = 'black_friday' THEN online_spend_bn  END) AS sf_bf,
  MAX(CASE WHEN day = 'cyber_monday' THEN online_spend_bn  END) AS sf_cm
FROM Salesforce
WHERE day IN ('black_friday' , 'cyber_monday') AND year >= 2017 AND region = 'US'
GROUP BY year
ORDER BY year ASC
)

SELECT
    adobe_tbl.year,
    adobe_tbl.adobe_bf,
    adobe_tbl.adobe_cm,
    sf_tbl.sf_bf,
    sf_tbl.sf_cm,
    CASE WHEN adobe_bf > adobe_cm THEN 'black_friday' ELSE 'cyber_monday' END AS adobe_bigger_day,
    (CASE 
    WHEN sf_bf IS NULL OR sf_cm IS NULL THEN 'no data'
    WHEN sf_bf > sf_cm THEN 'black_friday' ELSE 'cyber_monday' END) AS sf_bigger_day
FROM adobe_tbl JOIN sf_tbl ON adobe_tbl.year = sf_tbl.year
WHERE adobe_tbl.year >= 2023
ORDER BY adobe_tbl.year;

-- Q7: where does Adobe say to buy each category?

SELECT 
    category,
    best_day,
    COUNT(year) AS n_years
FROM discounts
WHERE is_forecast = 1 AND best_day IS NOT NULL
GROUP BY category, best_day
ORDER BY category ASC, n_years DESC;

-- Q7b: Q7 with post-Cyber-Monday dates grouped as 'later' (feeds Chart 4)

SELECT 
    category,
    COUNT(year) AS n_years,
    CASE WHEN best_day LIKE '20%' THEN 'later' ELSE best_day END AS day_group
FROM discounts
WHERE is_forecast = 1 AND  best_day IS NOT NULL
GROUP BY category, day_group
ORDER BY category ASC, n_years DESC;

-- Q8: Did Adobe's forecast match reality?

WITH f AS( 
    SELECT 
        year,
        category,
        best_day AS forecast_day
    FROM discounts
    WHERE is_forecast = 1 AND best_day IS NOT NULL
),

nf AS( 
    SELECT 
        year,
        category,
        best_day AS actual_day
    FROM discounts
    WHERE is_forecast = 0 AND best_day IS NOT NULL
)

SELECT
    f.year,
    f.category,
    f.forecast_day,
    nf.actual_day,
    CASE WHEN f.forecast_day = nf.actual_day THEN 'yes' ELSE 'no' END AS match
FROM f JOIN  nf ON f.year = nf.year AND f.category = nf.category;
