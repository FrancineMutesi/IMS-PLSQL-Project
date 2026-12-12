/*
Name: Francine
Student ID: 29342
Group:B
Project: Immigration Management System (Visa Application)
Script: 02_create_user.sql
*/

-- Connect to FR_PDB_29342 as SYSDBA.

ALTER SESSION SET CONTAINER = FR_PDB_29342;

CREATE USER FRANCINE_ADMIN
IDENTIFIED BY francine;

GRANT DBA TO FRANCINE_ADMIN;