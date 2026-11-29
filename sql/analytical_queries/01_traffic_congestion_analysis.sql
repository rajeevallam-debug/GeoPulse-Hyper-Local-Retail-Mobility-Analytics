-- Traffic-condition profile and high-congestion observations.
SELECT
    traffic_condition,
    COUNT(*) AS observations,
    ROUND(AVG(vehicle_count), 2) AS avg_vehicle_count,
    ROUND(AVG(traffic_speed_kmh), 2) AS avg_speed_kmh,
    ROUND(AVG(road_occupancy_pct), 2) AS avg_occupancy_pct
FROM smart_mobility
GROUP BY traffic_condition
ORDER BY avg_occupancy_pct DESC NULLS LAST;

-- Inspect records labelled High, ordered by highest occupancy.
SELECT recorded_at, latitude, longitude, vehicle_count,
       traffic_speed_kmh, road_occupancy_pct,
       weather_condition, accident_report
FROM smart_mobility
WHERE LOWER(traffic_condition) = 'high'
ORDER BY road_occupancy_pct DESC NULLS LAST
LIMIT 100;
