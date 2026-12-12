Dataset Card – Immigration Management System

1. Dataset Information

* Dataset name: Visa Matrix
* Source: https://travelnow.info/open-data/
* Download link: https://travelnow.info/open-data/visa-matrix.csv
* License: CC BY-SA 4.0
* File format: CSV (Comma-Separated Values)
* Date collected: 11 December 2026
* Purpose: To support visa eligibility and visa requirement checking in the Immigration Management System.

2. What One Record Represents

Each record represents the visa requirement or travel permission status for a particular passport country and destination country.

3. Dataset Description

The dataset contains information about passport countries, destination countries, visa status, permitted stay duration, data sources, effective dates, and confidence information.

4. Dataset Limitations

This dataset contains visa policy information. It does not contain individual visa applications, applicant personal details, payments, biometric information, or immigration officer decisions.

The information is not an official government record and should be verified with the relevant embassy or immigration authority.


5. Initial Data Quality Assessment

* Total records: 41,000
* Total columns: 12
* Missing values: The following fields contain blank values:
    * days: 19,350
    * status_since: 40,666
    * effective_date: 40,998
    * pending_agreement_signed: 40,890

The remaining eight fields have zero missing values.

Note: The original dataset has not been modified or cleaned. Missing values will be investigated during the data preparation stage.

Duplicate Records:

Duplicate passport–destination combinations have not yet been conclusively verified. No duplicate records have been removed or modified. Duplicate checking and any required cleaning will be handled during the data preparation stage.



