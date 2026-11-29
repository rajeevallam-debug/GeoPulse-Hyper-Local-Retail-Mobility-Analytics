-- Relationship between speed and road occupancy by traffic condition.
SELECT
    traffic_condition,
    COUNT(*) AS observations,
    ROUND(AVG(traffic_speed_kmh), 2) AS average_speed_kmh,
    ROUND(AVG(road_occupancy_pct), 2) AS average_occupancy_pct,
    ROUND(CORR(traffic_speed_kmh, road_occupancy_pct)::NUMERIC, 4) AS speed_occupancy_correlation
FROM smart_mobility
WHERE traffic_speed_kmh IS NOT NULL
  AND road_occupancy_pct IS NOT NULL
GROUP BY traffic_condition
ORDER BY traffic_condition;

-- Speed and occupancy by hour.
SELECT
    EXTRACT(HOUR FROM recorded_at)::INTEGER AS hour_of_day,
    ROUND(AVG(traffic_speed_kmh), 2) AS avg_speed_kmh,
    ROUND(AVG(road_occupancy_pct), 2) AS avg_occupancy_pct
FROM smart_mobility
WHERE recorded_at IS NOT NULL
GROUP BY EXTRACT(HOUR FROM recorded_at)
ORDER BY hour_of_day;
