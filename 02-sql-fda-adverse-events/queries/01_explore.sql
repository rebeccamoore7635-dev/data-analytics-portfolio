-- Checking for duplicate versions of the same case
SELECT COUNT(*) AS reports,
       COUNT(DISTINCT primaryid) AS unique_reports,
       COUNT(DISTINCT caseid) AS unique_cases
FROM demo;
