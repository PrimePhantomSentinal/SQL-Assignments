-- Task: Write a query to retrieve property_name, location and booking_id for all properties, even if they dont have a booking.

USE accommodation;

SELECT 
    p.property_name,
    p.location,
    b.booking_id
FROM property p
LEFT JOIN booking b 
    ON p.property_id = b.property_id;

