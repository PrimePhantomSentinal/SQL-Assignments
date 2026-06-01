-- Exercise 4

-- Problem 1
USE accommodation;

SELECT 
    customer_id,
    SUM(total_amount) AS total_spent
FROM booking
GROUP BY customer_id
HAVING SUM(total_amount) > 20000;   -- filter based on aggregated total_spent with having clause and total_amount alias not used after having clause



-- Problem 2
USE accommodation;

SELECT 
    p.property_name,
    AVG(r.rating) AS average_rating
FROM property p
JOIN booking b
    ON p.property_id = b.property_id            -- correct link: property to booking
JOIN review r
    ON b.booking_id = r.booking_id              -- correct link: booking to review
GROUP BY 
    p.property_name;                            -- group to calculate average rating

