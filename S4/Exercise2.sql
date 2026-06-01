use accommodation;
-- Task1. Find properties that have been booked at least 2 times.
-- Write a query to retrieve the property_ia, property_name and location for such properties.
SELECT
    p.property_id,
    p.property_name,
    p.location
FROM property p
JOIN (
    SELECT
        property_id,
        COUNT(*) AS booking_count
    FROM booking
    GROUP BY property_id
) AS booking_summary
    ON p.property_id = booking_summary.property_id
WHERE booking_summary.booking_count >= 2;



-- Task2. Find locations with total revenue exceeding
-- 22,00,000 using tabular subqueries.
SELECT
    location,
    total_revenue
FROM (
    SELECT
        p.location,
        SUM(b.total_amount) AS total_revenue
    FROM property p
    JOIN booking b
        ON p.property_id = b.property_id
    GROUP BY p.location
) AS location_revenue
WHERE total_revenue > 2200000;


-- Task3 Find properties whose price per night is higher than ALL properties that have been booked.
-- Write a query to retrieve property_id, property_name, location, price_per_night for such properties
SELECT
    property_id,
    property_name,
    location,
    price_per_night
FROM property
WHERE price_per_night > ALL (
    SELECT p.price_per_night
    FROM property p
    JOIN booking b
        ON p.property_id = b.property_id
);


-- Task4 Find customers whose total booking amount is higher than ANY customer who has made more than 2 bookings. 
-- Write a query to retrieve the cusromer_id, first_name and last_name for such customers.
SELECT
    c.customer_id,
    c.first_name,
    c.last_name
FROM customer c
JOIN booking b
    ON c.customer_id = b.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
HAVING
    SUM(b.total_amount) > ANY (
        SELECT customer_total
        FROM (
            SELECT
                customer_id,
                SUM(total_amount) AS customer_total
            FROM booking
            GROUP BY customer_id
            HAVING COUNT(*) > 2
        ) AS heavy_bookers
    );
    

