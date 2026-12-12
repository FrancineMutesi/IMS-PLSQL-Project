Entity Relationships – Immigration Management System

1. Passport to Visa_Access

* Relationship: One-to-Many (1:M).
* One passport category can appear in many visa-access records.
* Each visa-access record belongs to one passport category.
* Foreign Key: Visa_Access.passport_id references Passport.passport_id.

2. Destination to Visa_Access

* Relationship: One-to-Many (1:M).
* One destination can appear in many visa-access records.
* Each visa-access record refers to one destination.
* Foreign Key: Visa_Access.destination_id references Destination.destination_id.

3. Visa_Status to Visa_Access

* Relationship: One-to-Many (1:M).
* One visa status can be associated with many visa-access records.
* Each visa-access record has one visa status.
* Foreign Key: Visa_Access.status_id references Visa_Status.status_id.

4. Data_Source to Visa_Access

* Relationship: One-to-Many (1:M).
* One data source can support many visa-access records.
* Each visa-access record may reference one data source.
* Foreign Key: Visa_Access.source_id references Data_Source.source_id.

5. Source_Passport to Visa_Access

* Relationship: One-to-Many (1:M).
* One source passport category can be referenced by many visa-access records.
* Each visa-access record may reference one source passport category.
* Foreign Key: Visa_Access.source_passport_id references Source_Passport.source_passport_id.

Relationship Summary

The Visa_Access table is the central table connecting the five supporting tables. Each relationship is one-to-many (1:M). The source and source passport relationships are optional because their corresponding foreign keys may be null.

Implementation Note

The foreign keys and their constraints will be implemented during the database table creation stage in Phase IV.