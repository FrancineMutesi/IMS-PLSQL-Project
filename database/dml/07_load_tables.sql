-- INSY 8311 - Database Development with PL/SQL
-- Student ID: 29342
-- Group: B
-- Project: Immigration Management System
-- File: 07_load_tables.sql

-- Parent tables were populated before VISA_ACCESS:
-- PASSPORT, DESTINATION, VISA_STATUS,
-- DATA_SOURCE, SOURCE_PASSPORT.

-- Load the 41,000 staging records into VISA_ACCESS.
-- Run only once on a fresh database to avoid duplicate records.

INSERT INTO VISA_ACCESS (
    passport_id,
    destination_id,
    status_id,
    source_id,
    source_passport_id,
    processing_days,
    status_since,
    effective_date,
    pending_agreement_signed,
    confidence
)
SELECT
    p.passport_id,
    d.destination_id,
    s.status_id,
    ds.source_id,
    sp.source_passport_id,
    TO_NUMBER(NULLIF(TRIM(st.col06), '')),
    CASE
        WHEN REGEXP_LIKE(TRIM(st.col09),
             '^[0-9]{1,2}/[0-9]{1,2}/[0-9]{4}$')
        THEN TO_DATE(TRIM(st.col09), 'MM/DD/YYYY')
    END,
    CASE
        WHEN REGEXP_LIKE(TRIM(st.col10),
             '^[0-9]{1,2}/[0-9]{1,2}/[0-9]{4}$')
        THEN TO_DATE(TRIM(st.col10), 'MM/DD/YYYY')
    END,
    TRIM(st.col11),
    TRIM(st.col12)
FROM VISA_STAGING st
JOIN PASSPORT p
    ON p.passport_iso2 = TRIM(st.col01)
JOIN DESTINATION d
    ON d.destination_iso2 = TRIM(st.col03)
JOIN VISA_STATUS s
    ON s.status_name = TRIM(st.col05)
LEFT JOIN DATA_SOURCE ds
    ON ds.source_name = TRIM(st.col07)
LEFT JOIN SOURCE_PASSPORT sp
    ON sp.passport_code = TRIM(st.col08);

-- Save the inserted records.
COMMIT;

-- Verify the final record count.
SELECT COUNT(*) AS total_visa_access_records
FROM VISA_ACCESS;

-- Expected result: 41000