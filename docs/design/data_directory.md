Data Dictionary – Immigration Management System

1. Passport

Stores information about passport categories included in the visa dataset.

Column	Meaning	Key	Required	Unique
passport_id	Unique identifier for each passport category	PK	Yes	Yes
passport_name	Name of the passport category		Yes	No

2. Destination

Stores countries or destinations that passport holders may visit.

Column	Meaning	Key	Required	Unique
destination_id	Unique identifier for each destination	PK	Yes	Yes
destination_name	Name of the destination country		Yes	Yes

3. Visa_Status

Stores the different visa-access statuses.

Column	Meaning	Key	Required	Unique
status_id	Unique identifier for each status	PK	Yes	Yes
status_name	Visa-access status		Yes	Yes

4. Data_Source

Stores information about the sources used to obtain visa-access information.

Column	Meaning	Key	Required	Unique
source_id	Unique identifier for each data source	PK	Yes	Yes
source_name	Name or description of the data source		Yes	No

5. Source_Passport

Stores passport categories identified in the source information when they are distinct from the passport category being assessed.

Column	Meaning	Key	Required	Unique
source_passport_id	Unique identifier for each source passport category	PK	Yes	Yes
passport_name	Name of the source passport category		Yes	No

6. Visa_Access

Stores visa-access information connecting passports and destinations.

Column	Meaning	Key	Required	Unique
access_id	Unique identifier for each visa-access record	PK	Yes	Yes
passport_id	Passport category being assessed	FK	Yes	No
destination_id	Destination country	FK	Yes	No
status_id	Visa-access status	FK	Yes	No
source_id	Source of the information	FK	No	No
source_passport_id	Reference to the source passport category	FK	No	No
processing_days	Number of processing days, where applicable		No	No
status_since	Date when the status began		No	No
effective_date	Date when the information became effective		No	No
pending_agreement_signed	Indicates whether an agreement is signed		No	No
confidence	Confidence level of the information		No	No

Relationships and Cardinality

1. One Passport can have many Visa_Access records.
2. One Destination can have many Visa_Access records.
3. One Visa_Status can be associated with many Visa_Access records.
4. One Data_Source can support many Visa_Access records.
5. One Source_Passport can be referenced by many Visa_Access records.

Notes

* PK means Primary Key.
* FK means Foreign Key.
* Each primary key uniquely identifies a record.
* Foreign keys connect related tables.
* Oracle data types and column sizes will be defined during Phase IV.
* The final table structure must be checked against the actual source dataset and normalization results before implementation.