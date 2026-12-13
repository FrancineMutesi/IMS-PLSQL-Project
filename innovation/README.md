IMS Innovation – Live Analytics Dashboard



1\. Overview



The Immigration Management System (IMS) includes a live analytics dashboard developed using Python, Streamlit, Pandas and Oracle Database.



The dashboard connects directly to the project’s Oracle PDB, FR\_PDB\_29342, and displays real database information.



2\. Technologies Used



\* Python 3.14.10

\* Streamlit

\* python-oracledb

\* Pandas

\* Oracle Database 21c



3\. Dashboard Features



\* Displays the total number of visa records.

\* Calculates average visa processing days.

\* Displays visa records grouped by destination.

\* Displays visa records grouped by visa status.

\* Displays recent security and audit activities, including allowed and denied operations.



4\. Database Connection



The dashboard connects to the FR\_PDB\_29342 Oracle database using the python-oracledb driver.



Connection information is entered through the dashboard sidebar. Database credentials are not stored in the source code.



5\. How to Run



1\. Install Python 3.

2\. Install the required packages:

&#x20;   python -m pip install streamlit oracledb pandas

3\. Open CMD in the innovation folder.

4\. Run:

&#x20;   python -m streamlit run app.py

5\. Enter the Oracle connection details in the dashboard sidebar.

6\. Click Connect to Oracle.



6\. Business Value



The dashboard helps users monitor visa data, compare destination and status records, review processing times and observe database security activities.



The dashboard reads information from the Oracle database. Business rules and access restrictions remain implemented in the database using PL/SQL.



7\. Evidence



Screenshots of the live dashboard are available in the project’s screenshots folder.



8\. Future Improvements



\* Add interactive filters for destinations and visa statuses.

\* Add visual processing-time comparisons.

\* Improve authentication and role-based dashboard access.

\* Add automatic dashboard refresh.

