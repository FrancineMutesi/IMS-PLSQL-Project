Data Normalization – Immigration Management System

1. Introduction

This document describes the normalization of the Visa Matrix dataset used for the Immigration Management System. The dataset contains passport categories, destination countries, visa-access statuses, processing days, data sources, and other related information.

The normalization process transforms the original data from Unnormalized Form (UNF) through First Normal Form (1NF), Second Normal Form (2NF), and Third Normal Form (3NF).

The examples below use actual records from the original dataset.

2. Unnormalized Form (UNF)

The original dataset contains visa-access information in a single table.

Sample UNF Records

c1	passport_name	destination_iso2	destination_name	status	days	source	source_passport
AD	Andorra	AF	Afghanistan	ev	30	wikipedia	AD
AD	Andorra	AL	Albania	vf	90	wikipedia	AD
AD	Andorra	DZ	Algeria	vr	NULL	wikipedia	AD
AD	Andorra	AO	Angola	vr	NULL	wikipedia	AD
AD	Andorra	AG	Antigua and Barbuda	vf	90	wikipedia	AD

Other fields in the original dataset include:

* status_since
* effective_date
* pending_agreement_signed
* confidence

UNF Problems

The original table combines passport information, destination information, and visa-access information in one structure.

Passport and destination names are repeated across multiple records. This creates data redundancy and possible update, insertion, and deletion anomalies.

3. First Normal Form (1NF)

A table satisfies First Normal Form when:

* Each column contains atomic values.
* Each row represents one record.
* There are no repeating groups or multiple values stored in a single cell.

Transformation to 1NF

The dataset is organized so that each row represents one passport category and one destination combination.

Sample 1NF Records

c1	passport_name	destination_iso2	destination_name	status	days	source
AD	Andorra	AF	Afghanistan	ev	30	wikipedia
AD	Andorra	AL	Albania	vf	90	wikipedia
AD	Andorra	DZ	Algeria	vr	NULL	wikipedia
AD	Andorra	AO	Angola	vr	NULL	wikipedia
AD	Andorra	AG	Antigua and Barbuda	vf	90	wikipedia

The remaining fields, including source_passport, status_since, effective_date, pending_agreement_signed, and confidence, are retained as separate atomic columns.

Dependency or Problem Removed

The data is organized into individual atomic fields, eliminating repeating groups and ensuring that each row represents one passport-destination record.

4. Second Normal Form (2NF)

A table satisfies Second Normal Form when:

* It is already in First Normal Form.
* Every non-key attribute depends on the whole candidate key, not just part of it.

For this dataset, the proposed candidate key is the combination of c1 and destination_iso2. This key must be verified against the complete dataset.

Identified Partial Dependencies

The following dependencies can be identified from the dataset structure:

* c1 determines passport_name.
* destination_iso2 determines destination_name.

These attributes depend on only part of the proposed composite key.

Transformation to 2NF

The data is separated into three tables.

Table 1: Passport

c1	passport_name
AD	Andorra

Table 2: Destination

destination_iso2	destination_name
AF	Afghanistan
AL	Albania
DZ	Algeria
AO	Angola
AG	Antigua and Barbuda

Table 3: Visa_Access

c1	destination_iso2	status	days	source	source_passport
AD	AF	ev	30	wikipedia	AD
AD	AL	vf	90	wikipedia	AD
AD	DZ	vr	NULL	wikipedia	AD
AD	AO	vr	NULL	wikipedia	AD
AD	AG	vf	90	wikipedia	AD

The other original fields are retained in Visa_Access.

Dependency Removed

Passport names and destination names are separated from the visa-access records, removing partial dependencies on individual parts of the proposed composite key.

5. Third Normal Form (3NF)

A table satisfies Third Normal Form when:

* It is already in Second Normal Form.
* It has no transitive dependencies among non-key attributes.

Transformation to 3NF

The logical design separates repeated passport categories, destinations, visa statuses, and data sources into their own tables.

The proposed final tables are:

1. Passport

* passport_id (Primary Key)
* passport_name

2. Destination

* destination_id (Primary Key)
* destination_name

3. Visa_Status

* status_id (Primary Key)
* status_name

4. Data_Source

* source_id (Primary Key)
* source_name

5.5. Source_Passport

* source_passport_id (Primary Key)
* passport_code

6. Visa_Access

* access_id (Primary Key)
* passport_id (Foreign Key)
* destination_id (Foreign Key)
* status_id (Foreign Key)
* source_id (Foreign Key)
* source_passport_id (Foreign Key)
* processing_days
* status_since
* effective_date
* pending_agreement_signed
* confidence

Dependency Removed

Repeated descriptive information is stored in separate reference tables. Visa_Access stores the corresponding foreign keys instead of repeatedly storing passport, destination, status, and source descriptions.

This reduces redundancy and supports consistent updates.

6. Summary of Normalization

Normal Form	Transformation
UNF	Original combined dataset
1NF	Organized data into atomic fields and individual records
2NF	Separated passport and destination information to remove partial dependencies
3NF	Separated repeated descriptive information into related reference tables

7. Conclusion

The normalization process provides a structured logical design for the Immigration Management System.

The proposed six-table structure reduces data redundancy, establishes relationships through primary and foreign keys, and supports consistent data management.

The proposed candidate key and all final dependencies must be verified against the complete dataset before database implementation. Data cleaning and type conversions will be handled during Phase IV.