# Phase V – Test Results

Student ID: 29342
Group: B
Project: Immigration Management System

## 1. Procedures
- PR_GET_VISA_DETAILS: PASS
- PR_COUNT_VISA_RECORDS: PASS
- PR_UPDATE_PROCESSING_DAYS: PASS

## 2. Functions
- FN_GET_VISA_COUNT: PASS
- FN_GET_DESTINATION_COUNT: PASS
- FN_AVG_PROCESSING_DAYS: PASS

## 3. Package
- PKG_IMS_VISA specification: PASS
- PKG_IMS_VISA body: PASS
- GET_TOTAL_RECORDS: returned 41000
- GET_PASSPORT_VISA_COUNTS: PASS
- Explicit cursor and BULK COLLECT: PASS

## 4. Analytics
- Destination ranking: 206 rows returned
- Passport destination ranking: executed successfully
- Processing days ranking: 11 rows returned

## 5. Exception Testing
- Negative processing days rejected with ORA-20005.
- Original database value remained 90.

## 6. Transaction Testing
- Update test executed successfully.
- ROLLBACK restored the original value.
- ACCESS_ID 197 verified with PROCESSING_DAYS = 90.

## Overall Result
Core Phase V objects compiled and tested successfully.