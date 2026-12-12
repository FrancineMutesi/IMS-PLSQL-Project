-- INSY 8311 - Database Development with PL/SQL
-- Student ID: 29342
-- Group: B
-- Project: Immigration Management System
-- File: 10_validation.sql

-- 1. Confirm active PDB.
SHOW CON_NAME;

-- 2. Confirm all main table counts.
SELECT 'PASSPORT' AS table_name, COUNT(*) AS total FROM PASSPORT
UNION ALL
SELECT 'DESTINATION', COUNT(*) FROM DESTINATION
UNION ALL
SELECT 'VISA_STATUS', COUNT(*) FROM VISA_STATUS
UNION ALL
SELECT 'DATA_SOURCE', COUNT(*) FROM DATA_SOURCE
UNION ALL
SELECT 'SOURCE_PASSPORT', COUNT(*) FROM SOURCE_PASSPORT
UNION ALL
SELECT 'VISA_ACCESS', COUNT(*) FROM VISA_ACCESS;

-- 3. Test visa report view.
SELECT * FROM VW_VISA_REPORT
WHERE ROWNUM <= 5;

-- 4. Test visa summary view.
SELECT * FROM VW_VISA_SUMMARY
WHERE ROWNUM <= 10;

-- 5. Test read-only passport view.
SELECT * FROM VW_PASSPORT_READONLY
WHERE ROWNUM <= 5;

-- 6. Test GROUP BY.
SELECT status_id, COUNT(*) AS total
FROM VISA_ACCESS
GROUP BY status_id;

-- 7. Confirm constraint status.
SELECT status, validated, COUNT(*) AS total
FROM USER_CONSTRAINTS
WHERE table_name IN (
    'PASSPORT','DESTINATION','VISA_STATUS',
    'DATA_SOURCE','SOURCE_PASSPORT','VISA_ACCESS'
)
GROUP BY status, validated;

-- Expected VISA_ACCESS count: 41000.
-- Expected constraints: 35 ENABLED and VALIDATED.