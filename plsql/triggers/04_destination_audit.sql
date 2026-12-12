- Project: Immigration Management System
-- Student ID: 29342
-- Group: B
-- Phase VI: Advanced Programming and Auditing
-- Trigger: DESTINATION restriction

CREATE OR REPLACE TRIGGER TRG_DESTINATION_AUDIT
BEFORE INSERT OR UPDATE OR DELETE ON DESTINATION
BEGIN
    IF FN_IS_RESTRICTED_DAY(TRUNC(SYSDATE)) = 'Y' THEN
        PR_LOG_IMS_AUDIT(
            'DESTINATION',
            CASE
                WHEN INSERTING THEN 'INSERT'
                WHEN UPDATING THEN 'UPDATE'
                ELSE 'DELETE'
            END,
            'DENIED',
            'Weekday or public holiday restriction'
        );

        RAISE_APPLICATION_ERROR(
            -20012,
            'DESTINATION changes are not allowed on weekdays or public holidays.'
        );
    END IF;
END;
/