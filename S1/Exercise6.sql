USE accommodation;

-- Find properties created this month and year with price > 2000
SELECT
    property_name,
    price_per_night,
    created_at
FROM property
WHERE price_per_night > 2000
  AND MONTH(created_at) = MONTH(CURDATE())
  AND YEAR(created_at) = YEAR(CURDATE());
