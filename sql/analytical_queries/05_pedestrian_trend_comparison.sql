-- Requires aggregation/04_pedestrian_long_format_and_summary.sql to be run first.

-- Average count by survey period and time-of-day code.
SELECT
    LEFT(survey_period, LENGTH(survey_period) - 3) AS survey_label,
    RIGHT(survey_period, 2) AS time_of_day,
    COUNT(pedestrian_count) AS observed_counts,
    ROUND(AVG(pedestrian_count), 2) AS average_pedestrian_count
FROM pedestrian_counts_long
GROUP BY
    LEFT(survey_period, LENGTH(survey_period) - 3),
    RIGHT(survey_period, 2)
ORDER BY survey_label, time_of_day;

-- Streets with the highest average recorded pedestrian counts.
SELECT
    borough,
    street_nam,
    COUNT(pedestrian_count) AS observed_counts,
    ROUND(AVG(pedestrian_count), 2) AS average_pedestrian_count,
    MAX(pedestrian_count) AS peak_recorded_count
FROM pedestrian_counts_long
WHERE street_nam IS NOT NULL
GROUP BY borough, street_nam
HAVING COUNT(pedestrian_count) > 0
ORDER BY average_pedestrian_count DESC
LIMIT 25;
