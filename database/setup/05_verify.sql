/*
Name: Francine
Student ID: 29342
group:B
Project: Immigration Management System (Visa Application)
Script: 05_verify.sql
*/

-- Connect to the project PDB as SYSDBA.
ALTER SESSION SET CONTAINER = FR_PDB_29342;

-- 1. Verify PDB status.
SELECT name, open_mode
FROM v$pdbs
WHERE name = 'FR_PDB_29342';

-- 2. Verify administrator account.
SELECT username, default_tablespace, temporary_tablespace
FROM dba_users
WHERE username = 'FRANCINE_ADMIN';

-- 3. Verify DBA role.
SELECT grantee, granted_role
FROM dba_role_privs
WHERE grantee = 'FRANCINE_ADMIN';

-- 4. Verify tablespace configuration.
SELECT tablespace_name, status
FROM dba_tablespaces
WHERE tablespace_name IN ('IMS_DATA', 'IMS_IDX', 'IMS_TEMP');

-- 5. Verify tablespace sizes and autoextend.
SELECT
    tablespace_name,
    ROUND(bytes / 1024 / 1024) AS size_mb,
    autoextensible,
    ROUND(maxbytes / 1024 / 1024) AS max_size_mb
FROM dba_data_files
WHERE tablespace_name IN ('IMS_DATA', 'IMS_IDX');

- Verify temporary tablespace size and autoextend.
SELECT
    tablespace_name,
    ROUND(bytes / 1024 / 1024) AS size_mb,
    autoextensible,
    ROUND(maxbytes / 1024 / 1024) AS max_size_mb
FROM dba_temp_files
WHERE tablespace_name = 'IMS_TEMP';

-- 6. Verify administrator quotas.
SELECT tablespace_name, max_bytes
FROM dba_ts_quotas
WHERE username = 'FRANCINE_ADMIN';

-- 7. Verify HTTPS port.
SELECT DBMS_XDB_CONFIG.GETHTTPSPORT() AS https_port
FROM dual;

-- 8. Check archive log mode.
-- Run ARCHIVE LOG LIST from SQL*Plus while connected as SYSDBA.