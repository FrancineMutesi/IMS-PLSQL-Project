-- INSY 8311 - Database Development with PL/SQL
-- Student ID: 29342
-- Group: B
-- Project: Immigration Management System
-- File: 05_staging_load.sql

-- Create staging table for the raw visa matrix CSV.
CREATE TABLE VISA_STAGING (
    COL01 VARCHAR2(4000),
    COL02 VARCHAR2(4000),
    COL03 VARCHAR2(4000),
    COL04 VARCHAR2(4000),
    COL05 VARCHAR2(4000),
    COL06 VARCHAR2(4000),
    COL07 VARCHAR2(4000),
    COL08 VARCHAR2(4000),
    COL09 VARCHAR2(4000),
    COL10 VARCHAR2(4000),
    COL11 VARCHAR2(4000),
    COL12 VARCHAR2(4000),
    COL13 VARCHAR2(4000),
    COL14 VARCHAR2(4000),
    COL15 VARCHAR2(4000),
    COL16 VARCHAR2(4000),
    COL17 VARCHAR2(4000),
    COL18 VARCHAR2(4000),
    COL19 VARCHAR2(4000),
    COL20 VARCHAR2(4000),
    COL21 VARCHAR2(4000),
    COL22 VARCHAR2(4000)
) TABLESPACE IMS_DATA;

-- SQL*Loader control file: visa_load.ctl
-- Run from the project root:
-- sqlldr francine_admin/francine@//localhost:1521/fr_pdb_29342 control=visa_load.ctl
--
-- CSV header skipped; 22 columns loaded into VISA_STAGING.
-- 41,000 data rows were successfully loaded.

SELECT COUNT(*) AS staging_rows
FROM VISA_STAGING;

-- Expected result: 41000