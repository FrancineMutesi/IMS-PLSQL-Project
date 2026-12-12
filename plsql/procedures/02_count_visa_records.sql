-- Name: Count Visa Records
-- Student ID: 29342
-- Group: B
-- Project: Immigration Management System

CREATE OR REPLACE PROCEDURE PR_COUNT_VISA_RECORDS (
    P_PASSPORT_ID IN NUMBER,
    P_TOTAL OUT NUMBER
)
AS
BEGIN
    SELECT COUNT(*)
    INTO P_TOTAL
    FROM VISA_ACCESS
    WHERE PASSPORT_ID = P_PASSPORT_ID;

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20004,
            'Unable to count visa records: ' || SQLERRM
        );
END;
/