/* =========================================================
   EXERCISE 3: Temporary Table
   Purpose: Store property-wise booking summary
========================================================= */

CREATE TEMPORARY TABLE temp_property_summary (
    property_id INT,
    total_bookings INT,
    total_revenue DECIMAL(10,2)
);

INSERT INTO temp_property_summary
SELECT
    b.property_id,
    COUNT(b.booking_id) AS total_bookings,
    SUM(b.total_amount) AS total_revenue
FROM booking b
GROUP BY b.property_id;


/* =========================================================
   EXERCISE 3: View for Property Performance
========================================================= */

/* =========================================================
   EXERCISE 3: Views for Property Performance (Corrected)
   Reason: MySQL views cannot reference TEMPORARY tables
========================================================= */

CREATE VIEW property_performance_view AS
SELECT
    p.property_id,
    p.property_name,
    p.location,
    p.property_type,
    COUNT(b.booking_id) AS total_bookings,
    SUM(b.total_amount) AS total_revenue
FROM property p
LEFT JOIN booking b
    ON p.property_id = b.property_id
GROUP BY
    p.property_id,
    p.property_name,
    p.location,
    p.property_type;


SELECT * FROM property_performance_view;

