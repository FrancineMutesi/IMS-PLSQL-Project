Phase V – PL/SQL Development



Project: Immigration Management System

Course: INSY 8311 – Database Development with PL/SQL

Student ID: 29342

Group: B

Database: Oracle 21c

PDB: FR\_PDB\_29342



1\. Overview



Phase V implements PL/SQL procedures, functions, a package, exception handling, transaction management, explicit cursors, bulk processing, and analytical queries for the Immigration Management System.



2\. Stored Procedures



Procedure	Purpose

PR\_GET\_VISA\_DETAILS	Retrieves visa status and processing days using passport and destination IDs.

PR\_COUNT\_VISA\_RECORDS	Counts visa records belonging to a passport category.

PR\_UPDATE\_PROCESSING\_DAYS	Updates processing days for a visa access record and returns the previous value.



The procedures use IN, OUT, and IN OUT parameters. The update procedure validates processing days and uses a SAVEPOINT to support rollback if an error occurs.



3\. Functions



Function	Purpose

FN\_GET\_VISA\_COUNT	Returns the number of visa records for a passport.

FN\_GET\_DESTINATION\_COUNT	Returns the number of distinct destinations available for a passport.

FN\_AVG\_PROCESSING\_DAYS	Calculates the average processing days for a passport.



These functions keep reusable calculations within the database.



4\. Package



Package: PKG\_IMS\_VISA



The package contains:



\* GET\_TOTAL\_RECORDS – returns the total number of visa access records.

\* GET\_PASSPORT\_VISA\_COUNTS – displays visa record counts for passport categories.

\* PRINT\_PASSPORT\_COUNT – private helper procedure used internally by the package.



The package uses an explicit cursor and BULK COLLECT with a batch limit of 100 records.



5\. Analytical Queries



Three analytical queries were implemented:



1\. Destination ranking: Uses RANK() to identify destinations with the highest number of visa records. The query returned 206 destinations, with ties in the ranking.

2\. Passport destination ranking: Uses ROW\_NUMBER() with PARTITION BY to rank destinations for each passport category.

3\. Processing-days ranking: Uses DENSE\_RANK() to identify destinations with the highest average processing time. The query returned 11 rows because of tied rankings.



These analyses help identify destination accessibility and processing-time patterns.



6\. Exception Handling



The PL/SQL objects include exception handling for database errors and invalid input.



Examples include:



\* NO\_DATA\_FOUND – handles missing records.

\* TOO\_MANY\_ROWS – handles queries returning unexpected multiple rows.

\* OTHERS – handles other unexpected errors.

\* RAISE\_APPLICATION\_ERROR – provides clear application-specific error messages.



The update procedure rejects negative processing days with error ORA-20005.



7\. Transaction Management



The update procedure uses a SAVEPOINT before modifying a record. It does not issue COMMIT internally, allowing the calling application or user to control the transaction.



A ROLLBACK test successfully restored ACCESS\_ID 197 to its original PROCESSING\_DAYS value of 90.



8\. Design Questions



8.1 Why does each procedure or function belong in the database?



The procedures and functions perform operations directly on immigration data. Keeping this logic in the database reduces repeated application-side queries, supports reuse, and centralizes business operations.



8.2 How does the code handle changes in column data types or sizes?



Where appropriate, PL/SQL uses column-based declarations such as %TYPE so variables can follow the corresponding table-column data type. Changes to column names or incompatible structures may still require code updates and recompilation.



8.3 Which values may change, and how is hardcoding avoided?



Passport IDs, destination IDs, access IDs, and processing-day values are supplied through parameters. This allows the same procedures and functions to work with different records without changing the source code.



8.4 How are Oracle errors handled?



Expected errors are handled using predefined exceptions. Custom validation errors use RAISE\_APPLICATION\_ERROR with understandable messages. Unexpected errors are handled using OTHERS.



8.5 Where should COMMIT be placed?



COMMIT should normally be controlled by the caller after the complete business operation succeeds. This gives the caller the opportunity to ROLLBACK if a later operation fails.



8.6 What decisions can be made from the analytical results?



Destination rankings identify destinations with high visa-record counts. Passport rankings show destination accessibility by passport category. Processing-time rankings identify destinations with comparatively longer average processing times.



8.7 How can successful compilation be verified?



Compilation is checked using SQL\*Plus commands such as:



SHOW ERRORS PROCEDURE PR\_GET\_VISA\_DETAILS;

SHOW ERRORS FUNCTION FN\_GET\_VISA\_COUNT;

SHOW ERRORS PACKAGE PKG\_IMS\_VISA;

SHOW ERRORS PACKAGE BODY PKG\_IMS\_VISA;



No compilation errors were reported for the tested objects.



8.8 Naming conventions



\* Procedures: PR\_

\* Functions: FN\_

\* Packages: PKG\_

\* Parameters: P\_

\* Local variables: V\_

\* Cursors: C\_

\* Names use uppercase letters and underscores for readability.



9\. Testing Summary



The following tests were performed:



\* Procedures and functions compiled and executed successfully.

\* Visa details were retrieved for a valid passport and destination.

\* Visa record counts and average processing days were calculated.

\* Package procedures executed successfully.

\* Explicit cursor and BULK COLLECT processing completed.

\* Negative processing days were rejected.

\* ROLLBACK restored the original database value.

\* Analytical queries executed successfully.



Detailed test results are recorded in tests/phase5\_test\_results.md.



10\. Execution Order



1\. Create procedures in plsql/procedures/.

2\. Create functions in plsql/functions/.

3\. Compile the package specification.

4\. Compile the package body.

5\. Execute analytical queries in plsql/analytics/.

6\. Run validation scripts in tests/.



11\. Conclusion



Phase V implements reusable PL/SQL business logic, database calculations, package-based organization, bulk processing, analytical queries, exception handling, and transaction management for the Immigration Management System.

