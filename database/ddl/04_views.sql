SQL> 
SQL> SELECT DBMS_METADATA.GET_DDL('VIEW', view_name)
  2  FROM USER_VIEWS
  3  WHERE view_name IN (
  4  'VW_VISA_REPORT',
  5  'VW_VISA_SUMMARY',
  6  'VW_PASSPORT_READONLY'
  7  )
  8  ORDER BY view_name;

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "FRANCINE_ADMIN"."VW_PASSPORT_READONLY" ("PASSPORT_ID", "PASSPORT_ISO2", "PASSPORT_NAME") AS
  SELECT
    passport_id,
    passport_iso2,
    passport_name
FROM PASSPORT
WITH READ ONLY;


  CREATE OR REPLACE FORCE EDITIONABLE VIEW "FRANCINE_ADMIN"."VW_VISA_REPORT" ("PASSPORT_NAME", "DESTINATION_NAME", "STATUS_NAME", "PROCESSING_DAYS", "EFFECTIVE_DATE") AS
  SELECT
    p.passport_name,
    d.destination_name,
    s.status_name,
    v.processing_days,
    v.effective_date
FROM VISA_ACCESS v
JOIN PASSPORT p ON v.passport_id = p.passport_id
JOIN DESTINATION d ON v.destination_id = d.destination_id
JOIN VISA_STATUS s ON v.status_id = s.status_id;


  CREATE OR REPLACE FORCE EDITIONABLE VIEW "FRANCINE_ADMIN"."VW_VISA_SUMMARY" ("DESTINATION_NAME", "STATUS_NAME", "TOTAL_APPLICATIONS", "AVERAGE_PROCESSING_DAYS") AS
  SELECT
    d.destination_name,
    s.status_name,
    COUNT(*) AS total_applications,
    AVG(v.processing_days) AS average_processing_days
FROM VISA_ACCESS v
JOIN DESTINATION d ON v.destination_id = d.destination_id
JOIN VISA_STATUS s ON v.status_id = s.status_id
GROUP BY d.destination_name, s.status_name;

SQL> 
SQL> SPOOL OFF
