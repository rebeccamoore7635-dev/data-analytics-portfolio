-- 02_clean.sql
-- Purpose: keep only the latest version of each case, then remove
-- cases the FDA has deleted.

-- Step 1: keep the latest version of each case
CREATE TABLE demo_clean AS
SELECT *
FROM (
  SELECT *,
         ROW_NUMBER() OVER (
           PARTITION BY caseid
           ORDER BY CAST(caseversion AS INTEGER) DESC
         ) AS rn
  FROM demo
)
WHERE rn = 1;

-- Check: both numbers should match (421,403 in this quarter)
SELECT COUNT(*) AS rows_clean,
       COUNT(DISTINCT caseid) AS unique_cases
FROM demo_clean;

-- Step 2: confirm the deleted IDs are caseids, and see how many match
SELECT COUNT(*) AS deleted_ids_listed FROM deleted_cases;

SELECT COUNT(*) AS matches_in_demo_clean
FROM demo_clean
WHERE caseid IN (SELECT TRIM(field1) FROM deleted_cases);

-- Step 3: remove deleted cases
DELETE FROM demo_clean
WHERE caseid IN (SELECT TRIM(field1) FROM deleted_cases);

-- Final check
SELECT COUNT(*) AS rows_after_deletes FROM demo_clean;
