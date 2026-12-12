/*
Name: Francine
Student ID: 29342
Group:B
Project: Immigration Management System (Visa Application)
Script: 01_create_pdb.sql
*/

-- Connect to the CDB as SYSDBA before running these commands.
-- The project PDB already exists.

ALTER PLUGGABLE DATABASE FR_PDB_29342 OPEN;

ALTER PLUGGABLE DATABASE FR_PDB_29342 SAVE STATE;

-- Verify the PDB status.
SHOW PDBS;