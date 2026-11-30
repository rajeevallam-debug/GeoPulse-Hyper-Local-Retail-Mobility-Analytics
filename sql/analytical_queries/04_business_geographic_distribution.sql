-- Business locations by borough and ZIP code.
SELECT borough, zip_code, COUNT(*) AS business_count
FROM businesses
GROUP BY borough, zip_code
ORDER BY borough, business_count DESC;

-- Business records with invalid or missing coordinates.
SELECT business_name, city, borough, zip_code, latitude, longitude
FROM businesses
WHERE latitude IS NULL OR longitude IS NULL
   OR latitude NOT BETWEEN -90 AND 90
   OR longitude NOT BETWEEN -180 AND 180
ORDER BY borough, business_name;

-- Business density by census tract identifier.
SELECT
    census_tract_2010,
    borough,
    COUNT(*) AS business_count
FROM businesses
WHERE census_tract_2010 IS NOT NULL
GROUP BY census_tract_2010, borough
ORDER BY business_count DESC
LIMIT 50;
