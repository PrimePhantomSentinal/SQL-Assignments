-- Task:
-- Write a query to display the property_name, price_per_night, booking_id, and status for all properties with bookings, sorted by the highest price per night.
USE accommodation;

SELECT 
    p.property_name,
    p.price_per_night,
    b.booking_id,
    b.status
FROM property p
JOIN booking b
    ON p.property_id = b.property_id
ORDER BY p.price_per_night DESC;
