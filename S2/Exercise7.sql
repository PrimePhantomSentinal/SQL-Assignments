-- Task:
-- Write a query to display the booking_id, check_in_date, check_out_date, and property_name, including bookings without matched property details.

USE accommodation;

SELECT 
    b.booking_id,
    b.check_in_date,
    b.check_out_date,
    p.property_name
FROM property p
RIGHT JOIN booking b
    ON p.property_id = b.property_id;
