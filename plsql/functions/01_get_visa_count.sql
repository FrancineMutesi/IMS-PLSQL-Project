-- Name: Get Visa Count
-- Student ID: 29342
-- Group: B
-- Project: Immigration Management System

CREATE OR REPLACE FUNCTION FN_GET_VISA_COUNT (
    P_PASSPORT_ID IN NUMBER
)
RETURN NUMBER
AS
    V_TOTAL NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO V_TOTAL
    FROM VISA_ACCESS
    WHERE PASSPORT_ID = P_PASSPORT_ID;

    RETURN V_TOTAL;

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20010,
            'Unable to calculate visa count: ' || SQLERRM
        );
END;
/