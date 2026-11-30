-- Create a reviewable set of row-level flags. This query does not delete data.
SELECT
    recorded_at,
    latitude,
    longitude,
    vehicle_count,
    traffic_speed_kmh,
    road_occupancy_pct,
    CASE
        WHEN recorded_at IS NULL THEN 'Missing timestamp'
        WHEN latitude IS NULL OR longitude IS NULL THEN 'Missing coordinates'
        WHEN latitude NOT BETWEEN -90 AND 90
          OR longitude NOT BETWEEN -180 AND 180 THEN 'Invalid coordinates'
        WHEN vehicle_count < 0 THEN 'Negative vehicle count'
        WHEN traffic_speed_kmh < 0 THEN 'Negative traffic speed'
        WHEN road_occupancy_pct NOT BETWEEN 0 AND 100 THEN 'Occupancy outside 0-100'
        ELSE 'No rule-based flag'
    END AS quality_flag
FROM smart_mobility
WHERE recorded_at IS NULL
   OR latitude IS NULL OR longitude IS NULL
   OR latitude NOT BETWEEN -90 AND 90
   OR longitude NOT BETWEEN -180 AND 180
   OR vehicle_count < 0
   OR traffic_speed_kmh < 0
   OR road_occupancy_pct NOT BETWEEN 0 AND 100
ORDER BY recorded_at NULLS FIRST;
