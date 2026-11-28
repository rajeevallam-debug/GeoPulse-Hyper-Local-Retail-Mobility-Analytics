-- Compare mobility indicators by recorded traffic condition.
CREATE OR REPLACE VIEW vw_mobility_by_condition AS
SELECT
    traffic_condition,
    COUNT(*) AS observations,
    ROUND(AVG(vehicle_count), 2) AS avg_vehicle_count,
    ROUND(AVG(traffic_speed_kmh), 2) AS avg_speed_kmh,
    ROUND(AVG(road_occupancy_pct), 2) AS avg_road_occupancy_pct,
    ROUND(AVG(emission_levels_g_km), 2) AS avg_emission_g_km,
    ROUND(AVG(energy_consumption_l_h), 2) AS avg_energy_consumption_l_h
FROM smart_mobility
GROUP BY traffic_condition;

SELECT * FROM vw_mobility_by_condition
ORDER BY observations DESC;
