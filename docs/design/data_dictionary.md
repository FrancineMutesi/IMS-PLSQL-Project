Data Dictionary – Immigration Management System

1. Passport

Stores information about passport categories included in the visa dataset.

Column	Meaning	Key	Required	Unique
passport\_id	Unique identifier for each passport category	PK	Yes	Yes
passport\_name	Name of the passport category		Yes	No

2. Destination

Stores countries or destinations that passport holders may visit.

Column	Meaning	Key	Required	Unique
destination\_id	Unique identifier for each destination	PK	Yes	Yes
destination\_name	Name of the destination country		Yes	Yes

3. Visa\_Status

Stores the different visa-access statuses.

Column	Meaning	Key	Required	Unique
status\_id	Unique identifier for each status	PK	Yes	Yes
status\_name	Visa-access status		Yes	Yes

4. Data\_Source

Stores information about the sources used to obtain visa-access information.

Column	Meaning	Key	Required	Unique
source\_id	Unique identifier for each data source	PK	Yes	Yes
source\_name	Name or description of the data source		Yes	No

5. Source\_Passport

Stores passport categories identified in the source information when they are distinct from the passport category being assessed.

Column	Meaning	Key	Required	Unique
source\_passport\_id	Unique identifier for each source passport category	PK	Yes	Yes
passport\_name	Name of the source passport category		Yes	No

6. Visa\_Access

Stores visa-access information connecting passports and destinations.

Column	Meaning	Key	Required	Unique
access\_id	Unique identifier for each visa-access record	PK	Yes	Yes
passport\_id	Passport category being assessed	FK	Yes	No
destination\_id	Destination country	FK	Yes	No
status\_id	Visa-access status	FK	Yes	No
source\_id	Source of the information	FK	No	No
source\_passport\_id	Reference to the source passport category	FK	No	No
processing\_days	Number of processing days, where applicable		No	No
status\_since	Date when the status began		No	No
effective\_date	Date when the information became effective		No	No
pending\_agreement\_signed	Indicates whether an agreement is signed		No	No
confidence	Confidence level of the information		No	No

Relationships and Cardinality

1. One Passport can have many Visa\_Access records.
2. One Destination can have many Visa\_Access records.
3. One Visa\_Status can be associated with many Visa\_Access records.
4. One Data\_Source can support many Visa\_Access records.
5. One Source\_Passport can be referenced by many Visa\_Access records.

Notes

* PK means Primary Key.
* FK means Foreign Key.
* Each primary key uniquely identifies a record.
* Foreign keys connect related tables.
* Oracle data types and column sizes will be defined during Phase IV.
* The final table structure must be checked against the actual source dataset and normalization results before implementation.



Phase IV – Final Oracle Data Dictionary



1\. PASSPORT



Purpose: Stores passport-issuing countries.



Column	Data type	Nullable	Description

PASSPORT\_ID	NUMBER	No	Primary key; identifies each passport country.

PASSPORT\_ISO2	VARCHAR2(2)	No	Unique two-character country code.

PASSPORT\_NAME	VARCHAR2(100)	No	Passport country name.



2\. DESTINATION



Purpose: Stores destination countries.



Column	Data type	Nullable	Description

DESTINATION\_ID	NUMBER	No	Primary key; identifies each destination.

DESTINATION\_ISO2	VARCHAR2(2)	No	Unique two-character country code.

DESTINATION\_NAME	VARCHAR2(100)	No	Unique destination country name.



3\. VISA\_STATUS



Purpose: Stores the available visa-access status categories.



Column	Data type	Nullable	Description

STATUS\_ID	NUMBER	No	Primary key; identifies each status.

STATUS\_NAME	VARCHAR2(30)	No	Unique visa status name.



4\. DATA\_SOURCE



Purpose: Identifies the sources of visa information.



Column	Data type	Nullable	Description

SOURCE\_ID	NUMBER	No	Primary key; identifies each data source.

SOURCE\_NAME      VARCHAR2(100)       No  

5\. SOURCE\_PASSPORT



Purpose: Stores passport codes used by the original data source.



Column	Data type	Nullable	Description

SOURCE\_PASSPORT\_ID	NUMBER	No	Primary key; identifies each source passport record.

PASSPORT\_CODE	VARCHAR2(2)	No	Unique source passport code.



6\. VISA\_ACCESS



Purpose: Stores visa-access information for passport and destination country combinations.



Column	Data type	Nullable	Description

ACCESS\_ID	NUMBER	No	Primary key; identifies each visa-access record.

PASSPORT\_ID	NUMBER	No	Foreign key referencing PASSPORT.

DESTINATION\_ID	NUMBER	No	Foreign key referencing DESTINATION.

STATUS\_ID	NUMBER	No	Foreign key referencing VISA\_STATUS.

SOURCE\_ID	NUMBER	Yes	Optional foreign key referencing DATA\_SOURCE.

SOURCE\_PASSPORT\_ID	NUMBER	Yes	Optional foreign key referencing SOURCE\_PASSPORT.

PROCESSING\_DAYS	NUMBER	Yes	Number of days required for processing.

STATUS\_SINCE	DATE	Yes	Date from which the status applies.

EFFECTIVE\_DATE	DATE	Yes	Date on which the information becomes effective.

PENDING\_AGREEMENT\_SIGNED	VARCHAR2(30)	Yes	Records the agreement-signing information when available.

CONFIDENCE	VARCHAR2(30)	Yes	Records the confidence information supplied by the source.



7\. Normalization and Design Justification



The database is organized into separate tables to reduce duplication and improve consistency. Country information, visa statuses, and data-source information are stored separately from visa-access records.



The design follows Third Normal Form (3NF): each table represents a distinct subject, non-key attributes depend on the key, and country names, status descriptions, and source names are not repeatedly stored in the main transaction table.



Primary keys identify records uniquely. Unique constraints prevent duplicate country codes, destination names, status names, and source identifiers. Foreign keys maintain relationships between the visa-access table and its parent tables.



The database uses NUMBER for numeric identifiers, VARCHAR2 for text, and DATE for dates. Optional source references and date fields allow incomplete source information to be stored without requiring invented values.



8\. Referential Integrity and Delete Rules



Foreign key	Referenced table	Delete rule

FK\_VA\_PASSPORT	PASSPORT	NO ACTION

FK\_VA\_DESTINATION	DESTINATION	NO ACTION

FK\_VA\_STATUS	VISA\_STATUS	NO ACTION

FK\_VA\_SOURCE	DATA\_SOURCE	SET NULL

FK\_VA\_SOURCE\_PASSPORT	SOURCE\_PASSPORT	CASCADE



NO ACTION protects parent records referenced by visa-access records. SET NULL preserves visa-access records when an optional data source is deleted. CASCADE removes dependent visa-access records when their source-passport parent is deleted.



10\. Additional Constraints and Uniqueness Rules



The database uses the following additional integrity rules:



\* CK\_PROCESSING\_DAYS checks the validity of processing-day values.

\* CK\_EFFECTIVE\_DATE checks the validity of effective-date values.

\* IDX\_VA\_UNIQUE\_ROUTE enforces uniqueness for each passport, destination, and visa-status combination.

\* Primary-key and unique constraints prevent duplicate identifiers and duplicate values in designated columns.

\* Foreign-key constraints prevent invalid references between related tables.



11\. Views



Three views support reporting and read-only access:



\* VW\_VISA\_REPORT: Combines visa-access records with passport, destination, and visa-status information.

\* VW\_VISA\_SUMMARY: Provides grouped visa-access counts and average processing days.

\* VW\_PASSPORT\_READONLY: Provides read-only access to passport information.



12\. Data Loading and Cleaning



The original CSV dataset was loaded into the VISA\_STAGING table using SQL\*Loader.



A total of 41,000 records were loaded into the staging table. During transfer to the final tables, text values were trimmed, processing-day values were converted to numeric values, and valid date strings were converted to Oracle DATE values.



The final VISA\_ACCESS table contains 41,000 records, matching the staging-table count. Foreign-key validation checks found no orphaned passport, destination, or visa-status references. Constraints were verified as enabled and validated.



No claim is made that all duplicate records or spelling variations were removed; these require separate documented checks.





9\. Indexing Strategy



Indexes are created on frequently used foreign-key columns and common search combinations. The database includes individual indexes, a composite index on passport and destination identifiers, and a unique index on passport, destination, and status identifiers.



The composite index IDX\_VA\_PASS\_DEST was verified through an execution-plan test, which showed an INDEX RANGE SCAN for a query filtering by passport\_id and destination\_id.

