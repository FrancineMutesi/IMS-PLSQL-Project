- INSY 8311 - Database Development with PL/SQL
-- Student ID: 29342
-- Group: B
-- Project: Immigration Management System
-- File: 06_clean.sql

-- Inspect staging data before loading.
SELECT COUNT(*) AS total_staging_rows
FROM VISA_STAGING;

-- Check for rows containing blank passport codes.
SELECT COUNT(*) AS blank_passport_codes
FROM VISA_STAGING
WHERE TRIM(COL01) IS NULL;

-- Check for duplicate passport-destination-status combinations.
SELECT TRIM(COL01), TRIM(COL03), TRIM(COL05), COUNT(*) AS occurrences
FROM VISA_STAGING
GROUP BY TRIM(COL01), TRIM(COL03), TRIM(COL05)
HAVING COUNT(*) > 1;

-- Check distinct values in important columns.
SELECT COUNT(DISTINCT TRIM(COL01)) AS passports,
       COUNT(DISTINCT TRIM(COL03)) AS destinations,
       COUNT(DISTINCT TRIM(COL05)) AS statuses
FROM VISA_STAGING;

-- Check date formats before conversion.
SELECT COUNT(*) AS status_since_values
FROM VISA_STAGING
WHERE TRIM(COL09) IS NOT NULL;

SELECT COUNT(*) AS effective_date_values
FROM VISA_STAGING
WHERE TRIM(COL10) IS NOT NULL;

-- The loading process trims text using TRIM(),
-- converts processing days using TO_NUMBER(),
-- and converts valid dates using TO_DATE().
-- No staging rows were deleted during the successful load.