-- Hourly traffic profile.
CREATE OR REPLACE VIEW vw_mobility_hourly_summary AS
SELECT
    EXTRACT(HOUR FROM recorded_at)::INTEGER AS hour_of_day,
    COUNT(*) AS observations,
    ROUND(AVG(vehicle_count), 2) AS avg_vehicle_count,
    ROUND(AVG(traffic_speed_kmh), 2) AS avg_speed_kmh,
    ROUND(AVG(road_occupancy_pct), 2) AS avg_road_occupancy_pct
FROM smart_mobility
WHERE recorded_at IS NOT NULL
GROUP BY EXTRACT(HOUR FROM recorded_at);

SELECT * FROM vw_mobility_hourly_summary
ORDER BY hour_of_day;
