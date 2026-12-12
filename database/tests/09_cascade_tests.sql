-- INSY 8311 - Database Development with PL/SQL
-- Student ID: 29302
-- Group: B
-- Project: Immigration Management System
-- File: 09_cascade_tests.sql

-- Display the configured foreign-key delete rules.
SELECT constraint_name, delete_rule, status
FROM USER_CONSTRAINTS
WHERE table_name = 'VISA_ACCESS'
AND constraint_type = 'R'
ORDER BY constraint_name;

-- Expected rules:
-- FK_VA_DESTINATION: NO ACTION
-- FK_VA_PASSPORT: NO ACTION
-- FK_VA_SOURCE: SET NULL
-- FK_VA_SOURCE_PASSPORT: CASCADE
-- FK_VA_STATUS: NO ACTION

-- These rules were verified against the database.
-- Do not delete production records for testing.
-- Use isolated test records in a separate test database
-- before demonstrating CASCADE or SET NULL behavior.