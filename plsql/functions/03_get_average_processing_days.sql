-- Name: Get Average Processing Days
-- Student ID: 29342
-- Group: B
-- Project: Immigration Management System

CREATE OR REPLACE FUNCTION FN_AVG_PROCESSING_DAYS (
    P_PASSPORT_ID IN NUMBER
)
RETURN NUMBER
AS
    V_AVERAGE NUMBER;
BEGIN
    SELECT AVG(PROCESSING_DAYS)
    INTO V_AVERAGE
    FROM VISA_ACCESS
    WHERE PASSPORT_ID = P_PASSPORT_ID;

    RETURN V_AVERAGE;

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20012,
            'Unable to calculate average processing days: ' || SQLERRM
        );
END;
/