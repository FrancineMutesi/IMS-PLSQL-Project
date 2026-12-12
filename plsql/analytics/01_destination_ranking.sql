-- Name: Destination Visa Ranking
-- Student ID: 29342
-- Group: B
-- Project: Immigration Management System

-- Business question:
-- Which destinations have the highest number of visa records?

SELECT
    D.DESTINATION_NAME,
    COUNT(VA.ACCESS_ID) AS TOTAL_VISA_RECORDS,
    RANK() OVER (
        ORDER BY COUNT(VA.ACCESS_ID) DESC
    ) AS DESTINATION_RANK
FROM DESTINATION D
JOIN VISA_ACCESS VA
    ON D.DESTINATION_ID = VA.DESTINATION_ID
GROUP BY D.DESTINATION_NAME
ORDER BY DESTINATION_RANK;