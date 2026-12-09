-- 00_load.sql
-- Builds data/bfcm.db from the 4 CSVs in data/.
-- Run from the project folder (bfcm-analysis):
--   sqlite3 data/bfcm.db < sql/00_load.sql
-- Safe to re-run: it drops and rebuilds every table.

DROP TABLE IF EXISTS adobe;
DROP TABLE IF EXISTS salesforce;
DROP TABLE IF EXISTS discounts;
DROP TABLE IF EXISTS cm_discounts;

-- U.S. online spend by day (Adobe), 2016-2026. 2016 is not comparable to 2017+ (panel change).
CREATE TABLE adobe (
  year INTEGER, day TEXT, online_spend_bn REAL, yoy_pct REAL,
  mobile_share REAL, bnpl_bn REAL, is_forecast INTEGER,
  published_date TEXT, source_url TEXT
);

-- Black Friday / Cyber Monday online spend (Salesforce), U.S. and global, 2021-2026.
CREATE TABLE salesforce (
  year INTEGER, day TEXT, region TEXT, online_spend_bn REAL, yoy_pct REAL,
  is_forecast INTEGER, published_date TEXT, source_url TEXT
);

-- Best day to buy each category (Adobe forecasts + actuals where published).
CREATE TABLE discounts (
  year INTEGER, category TEXT, best_day TEXT, peak_discount_pct REAL,
  is_forecast INTEGER, source_url TEXT
);

-- Discount depth ON Cyber Monday by category (Adobe), 2022-2026.
CREATE TABLE cm_discounts (
  year INTEGER, category TEXT, cm_discount_pct REAL, explicit_cm INTEGER,
  source_url TEXT
);

.mode csv
.import --skip 1 data/bfcm_adobe.csv adobe
.import --skip 1 data/bfcm_salesforce.csv salesforce
.import --skip 1 data/bfcm_discounts.csv discounts
.import --skip 1 data/bfcm_cm_discounts.csv cm_discounts

-- CSV blanks arrive as '' (empty text). Turn them into real NULLs so SQL skips them.
UPDATE adobe SET yoy_pct = NULLIF(yoy_pct, ''), mobile_share = NULLIF(mobile_share, ''), bnpl_bn = NULLIF(bnpl_bn, '');
UPDATE salesforce SET online_spend_bn = NULLIF(online_spend_bn, ''), yoy_pct = NULLIF(yoy_pct, '');
UPDATE discounts SET best_day = NULLIF(best_day, ''), peak_discount_pct = NULLIF(peak_discount_pct, '');

-- Check: expect adobe 33, salesforce 20, discounts 51, cm_discounts 37.
.mode box
SELECT 'adobe' AS tbl, COUNT(*) AS n_rows FROM adobe
UNION ALL SELECT 'salesforce', COUNT(*) FROM salesforce
UNION ALL SELECT 'discounts', COUNT(*) FROM discounts
UNION ALL SELECT 'cm_discounts', COUNT(*) FROM cm_discounts;
