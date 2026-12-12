-- Immigration Management System
-- Phase VI: Advanced Programming and Auditing
-- Student ID: 29342
-- Group: B

-- 1. View all audit records
SELECT
    AUDIT_ID,
    DB_USERNAME,
    ACTION_DATE,
    TABLE_NAME,
    OPERATION,
    RESULT,
    DETAILS
FROM IMS_AUDIT_LOG
ORDER BY AUDIT_ID DESC;

-- 2. Count allowed and denied operations
SELECT
    TABLE_NAME,
    OPERATION,
    RESULT,
    COUNT(*) AS TOTAL_ATTEMPTS
FROM IMS_AUDIT_LOG
GROUP BY TABLE_NAME, OPERATION, RESULT
ORDER BY TABLE_NAME, OPERATION, RESULT;

-- 3. View denied operations only
SELECT *
FROM IMS_AUDIT_LOG
WHERE RESULT = 'DENIED'
ORDER BY ACTION_DATE DESC;

-- 4. View configured public holidays
SELECT
    HOLIDAY_DATE,
    HOLIDAY_NAME
FROM HOLIDAYS
ORDER BY HOLIDAY_DATE;