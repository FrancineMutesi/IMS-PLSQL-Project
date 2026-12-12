-- Name: IMS Visa Package Specification
-- Student ID: 29342
-- Group: B
-- Project: Immigration Management System

CREATE OR REPLACE PACKAGE PKG_IMS_VISA AS

    PROCEDURE GET_TOTAL_RECORDS (
        P_TOTAL OUT NUMBER
    );

    PROCEDURE GET_PASSPORT_VISA_COUNTS;

END PKG_IMS_VISA;
/