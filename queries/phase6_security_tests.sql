-- Immigration Management System
-- Phase VI: Security and SQL Injection Prevention
-- Student ID: 29342
-- Group: B

SET SERVEROUTPUT ON;

-- Demonstrate safe use of bind variables
DECLARE
    V_INPUT VARCHAR2(100) := ''' OR ''1''=''1';
    V_COUNT NUMBER;
BEGIN
    EXECUTE IMMEDIATE
        'SELECT COUNT(*) FROM VISA_ACCESS
         WHERE TO_CHAR(STATUS_ID) = :INPUT_VALUE'
    INTO V_COUNT
    USING V_INPUT;

    DBMS_OUTPUT.PUT_LINE('Input treated as data, not SQL code.');
    DBMS_OUTPUT.PUT_LINE('Matching records: ' || V_COUNT);
END;
/
