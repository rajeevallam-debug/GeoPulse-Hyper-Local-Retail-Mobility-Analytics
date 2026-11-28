-- Business count and coordinate coverage by borough.
CREATE OR REPLACE VIEW vw_businesses_by_borough AS
SELECT
    borough,
    COUNT(*) AS total_businesses,
    COUNT(*) FILTER (WHERE latitude IS NOT NULL AND longitude IS NOT NULL) AS geocoded_businesses,
    ROUND(100.0 * COUNT(*) FILTER (
        WHERE latitude IS NOT NULL AND longitude IS NOT NULL
    ) / NULLIF(COUNT(*), 0), 2) AS geocoded_pct
FROM businesses
GROUP BY borough;

SELECT * FROM vw_businesses_by_borough
ORDER BY total_businesses DESC;
