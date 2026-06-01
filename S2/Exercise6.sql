USE accommodation;

-- Retrieve all amenities and their linked properties (if any).
-- Only include properties created in the current year.
SELECT
    a.amenity_name,
    p.property_name,
    p.price_per_night,
    p.created_at
FROM amenity AS a
LEFT JOIN property_amenity AS pa
    ON a.amenity_id = pa.amenity_id
LEFT JOIN property AS p
    ON pa.property_id = p.property_id
    AND YEAR(p.created_at) = YEAR(CURDATE())
ORDER BY
    a.amenity_name,
    p.property_name;
