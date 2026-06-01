use accommodation;

-- Task 1  Find properties priced above the average price per night. 
-- Write a query to retrieve the property_id, property_name, and price_per_night for such properties.
SELECT 
    property_id,
    property_name,
    price_per_night
FROM property
WHERE price_per_night > (
    SELECT AVG(price_per_night)
    FROM property
);


-- 2. Identify customers who have spent more than the average total amount on bookings. 
-- Write a query to retrieve the customer_id, first_name & last_name as single name for these customers.
SELECT 
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS single_name
FROM customer c
JOIN booking b 
    ON c.customer_id = b.customer_id
GROUP BY 
    c.customer_id, c.first_name, c.last_name
HAVING 
    SUM(b.total_amount) > (
        SELECT AVG(customer_total)
        FROM (
            SELECT SUM(total_amount) AS customer_total
            FROM booking
            GROUP BY customer_id
        ) AS totals
    );

