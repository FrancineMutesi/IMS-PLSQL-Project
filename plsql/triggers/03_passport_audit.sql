-- Project: Immigration Management System
-- Student ID: 29342
-- Group: B
-- Phase VI: Advanced Programming and Auditing
-- Trigger: PASSPORT restriction

CREATE OR REPLACE TRIGGER TRG_PASSPORT_AUDIT
BEFORE INSERT OR UPDATE OR DELETE ON PASSPORT
BEGIN
    IF FN_IS_RESTRICTED_DAY(TRUNC(SYSDATE)) = 'Y' THEN
        PR_LOG_IMS_AUDIT(
            'PASSPORT',
            CASE
                WHEN INSERTING THEN 'INSERT'
                WHEN UPDATING THEN 'UPDATE'
                ELSE 'DELETE'
            END,
            'DENIED',
            'Weekday or public holiday restriction'
        );

        RAISE_APPLICATION_ERROR(
            -20011,
            'PASSPORT changes are not allowed on weekdays or public holidays.'
        );
    END IF;
END;
/