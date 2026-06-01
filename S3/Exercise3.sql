USE accommodation;

SELECT
    p.property_name,
    COUNT(b.booking_id) AS total_bookings,        -- Task 1: total number of bookings per property
    AVG(b.total_amount) AS avg_revenue_per_booking,  -- Task 1: average revenue per booking
    o.first_name AS owner_first_name,             -- Task 3: include owner's name
    o.last_name AS owner_last_name
FROM property AS p
JOIN owner AS o
    ON p.owner_id = o.owner_id                    -- Task 3: link property to owner
JOIN booking AS b
    ON p.property_id = b.property_id              -- required to calculate booking stats
GROUP BY
    p.property_id
HAVING
    COUNT(b.booking_id) >= 3;                     -- Task 2: filter properties with at least 3 bookings




