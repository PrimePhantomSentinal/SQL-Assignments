USE accommodation;

SELECT 
    property_name,
    price_per_night
FROM property
WHERE location = 'Goa'
  AND price_per_night < 300;
