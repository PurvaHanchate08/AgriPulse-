
-- AgriPulse: SQL Research Analysis
-- Research question:
-- How are storage environmental conditions associated
-- with changes in onion bulb quality during storage?

-- QUERY 1: Inspect all combined records
SELECT *
FROM agri_pulse_data
ORDER BY Batch, Day;


-- QUERY 2: Environmental conditions at Day 60 and Day 110
SELECT
    Batch,
    Day,
    Temperature_sum_C,
    VPD_sum_kPa
FROM agri_pulse_data
WHERE Day IN (60, 110)
ORDER BY Batch, Day;


-- QUERY 3: Onion quality at Day 60 and Day 110
SELECT
    Batch,
    Day,
    Respiration_rate_mean,
    Dry_matter_mean,
    Firmness_mean,
    Total_diseases_mean,
    Total_diseases_observations
FROM agri_pulse_data
WHERE Day IN (60, 110)
ORDER BY Batch, Day;


-- QUERY 4: Calculate changes between Day 60 and Day 110
WITH batch_comparison AS (
    SELECT
        Batch,
        MAX(CASE WHEN Day = 60
            THEN Temperature_sum_C END) AS Temp_Day60,
        MAX(CASE WHEN Day = 110
            THEN Temperature_sum_C END) AS Temp_Day110,
        MAX(CASE WHEN Day = 60
            THEN VPD_sum_kPa END) AS VPD_Day60,
        MAX(CASE WHEN Day = 110
            THEN VPD_sum_kPa END) AS VPD_Day110,
        MAX(CASE WHEN Day = 60
            THEN Respiration_rate_mean END) AS Resp_Day60,
        MAX(CASE WHEN Day = 110
            THEN Respiration_rate_mean END) AS Resp_Day110,
        MAX(CASE WHEN Day = 60
            THEN Dry_matter_mean END) AS Dry_Day60,
        MAX(CASE WHEN Day = 110
            THEN Dry_matter_mean END) AS Dry_Day110,
        MAX(CASE WHEN Day = 60
            THEN Firmness_mean END) AS Firmness_Day60,
        MAX(CASE WHEN Day = 110
            THEN Firmness_mean END) AS Firmness_Day110,
        MAX(CASE WHEN Day = 60
            THEN Total_diseases_mean END) AS Disease_Day60,
        MAX(CASE WHEN Day = 110
            THEN Total_diseases_mean END) AS Disease_Day110
    FROM agri_pulse_data
    WHERE Day IN (60, 110)
    GROUP BY Batch
)
SELECT
    Batch,
    ROUND(Temp_Day110 - Temp_Day60, 3) AS Temperature_change,
    ROUND(VPD_Day110 - VPD_Day60, 3) AS VPD_change,
    ROUND(Resp_Day110 - Resp_Day60, 3) AS Respiration_change,
    ROUND(Dry_Day110 - Dry_Day60, 3) AS Dry_matter_change,
    ROUND(Firmness_Day110 - Firmness_Day60, 3) AS Firmness_change,
    ROUND(Disease_Day110 - Disease_Day60, 3) AS Diseases_change
FROM batch_comparison
ORDER BY Batch;
