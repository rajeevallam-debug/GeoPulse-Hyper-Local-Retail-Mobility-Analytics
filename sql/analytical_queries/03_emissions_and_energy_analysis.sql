-- Emissions and energy indicators across traffic conditions.
SELECT
    traffic_condition,
    COUNT(*) AS observations,
    ROUND(AVG(emission_levels_g_km), 2) AS avg_emission_g_km,
    ROUND(AVG(energy_consumption_l_h), 2) AS avg_energy_l_h,
    ROUND(AVG(vehicle_count), 2) AS avg_vehicle_count
FROM smart_mobility
GROUP BY traffic_condition
ORDER BY avg_emission_g_km DESC NULLS LAST;

-- Compare emissions by weather condition.
SELECT
    weather_condition,
    COUNT(*) AS observations,
    ROUND(AVG(emission_levels_g_km), 2) AS avg_emission_g_km,
    ROUND(AVG(energy_consumption_l_h), 2) AS avg_energy_l_h
FROM smart_mobility
GROUP BY weather_condition
ORDER BY avg_emission_g_km DESC NULLS LAST;

-- Correlation is descriptive only; it does not prove causation.
SELECT
    ROUND(CORR(vehicle_count, emission_levels_g_km)::NUMERIC, 4) AS vehicle_emission_correlation,
    ROUND(CORR(vehicle_count, energy_consumption_l_h)::NUMERIC, 4) AS vehicle_energy_correlation
FROM smart_mobility
WHERE vehicle_count IS NOT NULL
  AND emission_levels_g_km IS NOT NULL
  AND energy_consumption_l_h IS NOT NULL;
