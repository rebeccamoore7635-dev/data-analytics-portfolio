-- 03_top_drugs.sql
-- Purpose: top 20 active ingredients by number of reports where the
-- drug is the primary suspect (role_cod = 'PS').
-- COUNT(DISTINCT primaryid) so a report listing a drug twice counts once.

SELECT UPPER(TRIM(d.prod_ai)) AS active_ingredient,
       COUNT(DISTINCT d.primaryid) AS reports
FROM drug d
JOIN demo_clean c ON c.primaryid = d.primaryid
WHERE d.role_cod = 'PS'
  AND d.prod_ai IS NOT NULL
  AND TRIM(d.prod_ai) <> ''
GROUP BY UPPER(TRIM(d.prod_ai))
ORDER BY reports DESC
LIMIT 20;

-- Checking which rows are missing an active ingredient

SELECT COUNT(*) AS ps_rows_missing_ai
FROM drug d
JOIN demo_clean c ON c.primaryid = d.primaryid
WHERE d.role_cod = 'PS'
  AND (d.prod_ai IS NULL OR TRIM(d.prod_ai) = '');
