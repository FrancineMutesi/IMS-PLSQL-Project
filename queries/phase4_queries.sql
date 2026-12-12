-- INSY 8311 - Database Development with PL/SQL
-- Student ID: 29342
-- Group: B
-- Project: Immigration Management System
-- File: phase4_queries.sql

-- 1. JOIN query
SELECT p.passport_name, d.destination_name, s.status_name
FROM VISA_ACCESS v
JOIN PASSPORT p ON v.passport_id = p.passport_id
JOIN DESTINATION d ON v.destination_id = d.destination_id
JOIN VISA_STATUS s ON v.status_id = s.status_id
WHERE ROWNUM <= 10;

-- 2. GROUP BY query
SELECT status_id, COUNT(*) AS total_applications
FROM VISA_ACCESS
GROUP BY status_id;

-- 3. Subquery: destinations with more than 100 applications
SELECT destination_name
FROM DESTINATION
WHERE destination_id IN (
    SELECT destination_id
    FROM VISA_ACCESS
    GROUP BY destination_id
    HAVING COUNT(*) > 100
);

-- 4. View query
SELECT * FROM VW_VISA_REPORT
WHERE ROWNUM <= 10;

-- 5. Summary view query
SELECT * FROM VW_VISA_SUMMARY
WHERE ROWNUM <= 10;