-- Name: IMS Visa Package Body
-- Student ID: 29342
-- Group: B
-- Project: Immigration Management System

CREATE OR REPLACE PACKAGE BODY PKG_IMS_VISA AS

    -- Private subprogram
    PROCEDURE PRINT_PASSPORT_COUNT (
        P_NAME IN VARCHAR2,
        P_COUNT IN NUMBER
    )
    AS
    BEGIN
        DBMS_OUTPUT.PUT_LINE(
            P_NAME || ': ' || P_COUNT || ' visa records'
        );
    END PRINT_PASSPORT_COUNT;

    -- Public procedure 1
    PROCEDURE GET_TOTAL_RECORDS (
        P_TOTAL OUT NUMBER
    )
    AS
    BEGIN
        SELECT COUNT(*)
        INTO P_TOTAL
        FROM VISA_ACCESS;

    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20020,
                'Unable to retrieve total records: ' || SQLERRM
            );
    END GET_TOTAL_RECORDS;

    -- Public procedure 2
    PROCEDURE GET_PASSPORT_VISA_COUNTS
    AS
        CURSOR C_PASSPORT_COUNTS IS
            SELECT P.PASSPORT_NAME, COUNT(VA.ACCESS_ID)
            FROM PASSPORT P
            LEFT JOIN VISA_ACCESS VA
                ON P.PASSPORT_ID = VA.PASSPORT_ID
            GROUP BY P.PASSPORT_NAME
            ORDER BY P.PASSPORT_NAME;

        TYPE T_NAMES IS TABLE OF PASSPORT.PASSPORT_NAME%TYPE;
        TYPE T_COUNTS IS TABLE OF NUMBER;

        V_NAMES T_NAMES;
        V_COUNTS T_COUNTS;
    BEGIN
        OPEN C_PASSPORT_COUNTS;

        LOOP
            FETCH C_PASSPORT_COUNTS
            BULK COLLECT INTO V_NAMES, V_COUNTS
            LIMIT 100;

            EXIT WHEN V_NAMES.COUNT = 0;

            FOR I IN 1..V_NAMES.COUNT LOOP
                PRINT_PASSPORT_COUNT(V_NAMES(I), V_COUNTS(I));
            END LOOP;
        END LOOP;

        CLOSE C_PASSPORT_COUNTS;

    EXCEPTION
        WHEN OTHERS THEN
            IF C_PASSPORT_COUNTS%ISOPEN THEN
                CLOSE C_PASSPORT_COUNTS;
            END IF;

            RAISE_APPLICATION_ERROR(
                -20021,
                'Unable to process passport counts: ' || SQLERRM
            );
    END GET_PASSPORT_VISA_COUNTS;

END PKG_IMS_VISA;
/