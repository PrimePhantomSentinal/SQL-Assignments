-- Task1 Identify properties where the price per night is higher than the average price per night for properties in the same location. 
-- Retrieve the property_id, property_name, location, and price_per_night.
SELECT
    p.property_id,
    p.property_name,
    p.location,
    p.price_per_night
FROM property p
WHERE p.price_per_night >
(
    SELECT AVG(p2.price_per_night)
    FROM property p2
    WHERE p2.location = p.location
);



-- Task2 Identify the least expensive property in each location and include the owner's first and last name 
-- along with the property details like property_id, property_name, location, and price_per _night.
SELECT
    p.property_id,
    p.property_name,
    p.location,
    p.price_per_night,
    o.first_name,
    o.last_name
FROM property p
JOIN (
    SELECT
        location,
        MIN(price_per_night) AS min_price
    FROM property
    GROUP BY location
) AS cheapest_per_location
    ON p.location = cheapest_per_location.location
   AND p.price_per_night = cheapest_per_location.min_price
JOIN owner o
    ON p.owner_id = o.owner_id;

