-- INSY 8311 - Database Development with PL/SQL
-- Student ID: 29342
-- Group: B
-- Project: Immigration Management System
-- File: 08_constraint_tests.sql

-- 1. Confirm primary, unique, check and foreign-key constraints.
SELECT constraint_name,
       constraint_type,
       status,
       validated
FROM USER_CONSTRAINTS
WHERE table_name IN (
    'PASSPORT',
    'DESTINATION',
    'VISA_STATUS',
    'DATA_SOURCE',
    'SOURCE_PASSPORT',
    'VISA_ACCESS'
)
ORDER BY table_name, constraint_name;

-- 2. Confirm all constraints are enabled and validated.
SELECT status, validated, COUNT(*) AS total_constraints
FROM USER_CONSTRAINTS
WHERE table_name IN (
    'PASSPORT',
    'DESTINATION',
    'VISA_STATUS',
    'DATA_SOURCE',
    'SOURCE_PASSPORT',
    'VISA_ACCESS'
)
GROUP BY status, validated;

-- Expected: 35 ENABLED and VALIDATED constraints.

-- 3. Check for orphan passport references.
SELECT COUNT(*) AS orphan_passports
FROM VISA_ACCESS v
WHERE NOT EXISTS (
    SELECT 1
    FROM PASSPORT p
    WHERE p.passport_id = v.passport_id
);

-- 4. Check for orphan destination references.
SELECT COUNT(*) AS orphan_destinations
FROM VISA_ACCESS v
WHERE NOT EXISTS (
    SELECT 1
    FROM DESTINATION d
    WHERE d.destination_id = v.destination_id
);

-- 5. Check for orphan visa-status references.
SELECT COUNT(*) AS orphan_statuses
FROM VISA_ACCESS v
WHERE NOT EXISTS (
    SELECT 1
    FROM VISA_STATUS s
    WHERE s.status_id = v.status_id
);

-- Expected orphan counts: 0.