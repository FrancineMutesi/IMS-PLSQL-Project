import streamlit as st
import oracledb
import pandas as pd

st.set_page_config(
    page_title="IMS Analytics Dashboard",
    page_icon="🌍",
    layout="wide"
)

st.title("🌍 Immigration Management System")
st.subheader("Live Visa Analytics Dashboard")
st.write("Connected to the Oracle IMS database.")

# Database connection settings
with st.sidebar:
    st.header("Oracle Database Connection")

    host = st.text_input("Host", "localhost")
    port = st.text_input("Port", "1521")
    service = st.text_input("Service Name", "fr_pdb_29342")
    username = st.text_input("Username", "FRANCINE_ADMIN")
    password = st.text_input("Password", type="password")

    connect = st.button("Connect to Oracle", type="primary")


if connect:
    try:
        connection = oracledb.connect(
            user=username,
            password=password,
            dsn=f"{host}:{port}/{service}"
        )

        st.session_state["db_connected"] = True
        st.session_state["db_username"] = username

        st.success("Successfully connected to Oracle Database!")

        # Verify database connection
        cursor = connection.cursor()
        cursor.execute("SELECT SYS_CONTEXT('USERENV','CON_NAME') FROM DUAL")
        pdb_name = cursor.fetchone()[0]

        st.info(f"Connected PDB: {pdb_name}")

        # Total visa records
        total = pd.read_sql(
            "SELECT COUNT(*) AS TOTAL FROM VISA_ACCESS",
            connection
        ).iloc[0, 0]

        # Average processing days
        average = pd.read_sql(
            "SELECT NVL(AVG(PROCESSING_DAYS),0) AS AVG_DAYS FROM VISA_ACCESS",
            connection
        ).iloc[0, 0]

        # Records by destination
        destinations = pd.read_sql("""
            SELECT d.DESTINATION_NAME,
                   COUNT(*) AS TOTAL
            FROM VISA_ACCESS v
            JOIN DESTINATION d
            ON v.DESTINATION_ID = d.DESTINATION_ID
            GROUP BY d.DESTINATION_NAME
            ORDER BY TOTAL DESC
            FETCH FIRST 10 ROWS ONLY
        """, connection)

        # Records by visa status
        statuses = pd.read_sql("""
            SELECT s.STATUS_NAME,
                   COUNT(*) AS TOTAL
            FROM VISA_ACCESS v
            JOIN VISA_STATUS s
            ON v.STATUS_ID = s.STATUS_ID
            GROUP BY s.STATUS_NAME
            ORDER BY TOTAL DESC
        """, connection)

        # Audit activity
        audit = pd.read_sql("""
            SELECT AUDIT_ID, DB_USERNAME, ACTION_DATE,
                   TABLE_NAME, OPERATION, RESULT
            FROM IMS_AUDIT_LOG
            ORDER BY ACTION_DATE DESC
            FETCH FIRST 10 ROWS ONLY
        """, connection)

        # Dashboard metrics
        st.divider()
        st.header("Database Overview")

        col1, col2 = st.columns(2)

        col1.metric("Total Visa Records", f"{total:,}")
        col2.metric("Average Processing Days", f"{average:.2f}")

        st.divider()

        st.header("Visa Records by Destination")
        st.bar_chart(
            destinations.set_index("DESTINATION_NAME")
        )

        st.header("Visa Records by Status")
        st.bar_chart(
            statuses.set_index("STATUS_NAME")
        )

        st.divider()

        st.header("Security and Audit Monitoring")
        st.dataframe(audit, use_container_width=True)

        allowed = (audit["RESULT"] == "ALLOWED").sum()
        denied = (audit["RESULT"] == "DENIED").sum()

        col3, col4 = st.columns(2)
        col3.metric("Allowed Actions (Recent 10)", int(allowed))
        col4.metric("Denied Actions (Recent 10)", int(denied))

        connection.close()

    except Exception as error:
        st.session_state["db_connected"] = False
        st.error(f"Database connection or query error: {error}")

else:
    st.info("Enter your Oracle connection details in the sidebar and click Connect to Oracle.")