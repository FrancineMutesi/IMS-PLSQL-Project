-- Project: Immigration Management System
-- Student ID: 29342
-- Group: B
-- Phase VI: Advanced Programming and Auditing
-- Trigger: DESTINATION successful-operation audit

CREATE OR REPLACE TRIGGER TRG_DESTINATION_ALLOWED
AFTER INSERT OR UPDATE OR DELETE ON DESTINATION
BEGIN
    PR_LOG_IMS_AUDIT(
        'DESTINATION',
        CASE
            WHEN INSERTING THEN 'INSERT'
            WHEN UPDATING THEN 'UPDATE'
            ELSE 'DELETE'
        END,
        'ALLOWED',
        'Operation completed successfully'
    );
END;
/