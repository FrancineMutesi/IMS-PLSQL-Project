/*
Name: Francine
Student ID: 29342
Group:B
Project: Immigration Management System (Visa Application)
Script: 04_archive_log.sql
*/

-- ARCHIVELOG is a CDB-level setting, not a PDB-level setting.
-- All PDBs share the redo log configuration of their container database.
-- Therefore, ARCHIVELOG cannot be enabled for only one PDB.
-- Changing this setting requires SYSDBA privileges and a database restart.

-- Check the current archive log mode.
ARCHIVE LOG LIST;

-- The following commands are for the local database only.
-- Run them separately as SYSDBA when ready to enable ARCHIVELOG.

-- SHUTDOWN IMMEDIATE;
-- STARTUP MOUNT;
-- ALTER DATABASE ARCHIVELOG;
-- ALTER DATABASE OPEN;

-- Verify the result after enabling.
-- ARCHIVE LOG LIST;