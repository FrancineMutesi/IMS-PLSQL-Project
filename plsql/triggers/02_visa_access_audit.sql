-- Project: Immigration Management System
-- Student ID: 29342
-- Group: B
-- Phase VI: Advanced Programming and Auditing
-- Trigger: VISA_ACCESS weekday and holiday restriction

CREATE OR REPLACE TRIGGER TRG_VISA_ACCESS_AUDIT
FOR INSERT OR UPDATE OR DELETE ON VISA_ACCESS
COMPOUND TRIGGER

    V_OPERATION VARCHAR2(10);

    BEFORE STATEMENT IS
    BEGIN
        IF INSERTING THEN
            V_OPERATION := 'INSERT';
        ELSIF UPDATING THEN
            V_OPERATION := 'UPDATE';
        ELSIF DELETING THEN
            V_OPERATION := 'DELETE';
        END IF;

        IF FN_IS_RESTRICTED_DAY(TRUNC(SYSDATE)) = 'Y' THEN
            PR_LOG_IMS_AUDIT(
                'VISA_ACCESS',
                V_OPERATION,
                'DENIED',
                'Weekday or public holiday restriction'
            );

            RAISE_APPLICATION_ERROR(
                -20010,
                'VISA_ACCESS changes are not allowed on weekdays or public holidays.'
            );
        END IF;
    END BEFORE STATEMENT;

    AFTER STATEMENT IS
    BEGIN
        PR_LOG_IMS_AUDIT(
            'VISA_ACCESS',
            V_OPERATION,
            'ALLOWED',
            'Operation completed successfully'
        );
    END AFTER STATEMENT;

END TRG_VISA_ACCESS_AUDIT;
/