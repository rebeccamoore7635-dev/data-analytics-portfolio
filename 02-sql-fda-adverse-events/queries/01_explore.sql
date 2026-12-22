-- 01_explore.sql
-- Purpose: check table sizes, structure, and data quality after import.

-- Row counts per table
SELECT COUNT(*) AS demo_rows FROM demo;
SELECT COUNT(*) AS drug_rows FROM drug;
SELECT COUNT(*) AS reac_rows FROM reac;

-- Column names (repeat for drug and reac)
PRAGMA table_info(demo);

-- Peek at the data
SELECT * FROM demo LIMIT 5;

-- Duplicate case versions: reports vs. unique cases
SELECT COUNT(*) AS reports,
       COUNT(DISTINCT primaryid) AS unique_reports,
       COUNT(DISTINCT caseid) AS unique_cases
FROM demo;

-- Drug role codes (PS = primary suspect, SS = secondary suspect,
-- C = concomitant, I = interacting, DN = drug not administered)
SELECT role_cod, COUNT(*) AS n
FROM drug
GROUP BY role_cod
ORDER BY n DESC;

-- Drug rows with no matching report
SELECT COUNT(*) AS orphan_drug_rows
FROM drug
WHERE primaryid NOT IN (SELECT primaryid FROM demo);
