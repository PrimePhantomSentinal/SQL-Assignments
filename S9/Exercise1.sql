/* =========================================================
   EXERCISE 1 – TASK 1
   Revenue & Booking Insights
========================================================= */

DELIMITER //

CREATE PROCEDURE get_property_revenue_and_bookings (
    IN p_property_id INT,
    IN p_start_date DATE,
    IN p_end_date DATE
)
BEGIN
    -- Check if property exists
    IF NOT EXISTS (
        SELECT 1 FROM property WHERE property_id = p_property_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid property ID';
    END IF;

    -- Return booking count and total revenue
    SELECT 
        COUNT(booking_id) AS total_bookings,
        IFNULL(SUM(total_amount), 0) AS total_revenue
    FROM booking
    WHERE property_id = p_property_id
      AND check_in_date >= p_start_date
      AND check_out_date <= p_end_date;
END //

DELIMITER ;

CALL get_property_revenue_and_bookings(1, '2025-01-01', '2025-12-31');


/* =========================================================
   EXERCISE 1 – TASK 2
   Customer Booking History
========================================================= */

DELIMITER //

CREATE PROCEDURE get_customer_booking_history (
    IN p_customer_id INT
)
BEGIN
    -- Validate customer
    IF NOT EXISTS (
        SELECT 1 FROM customer WHERE customer_id = p_customer_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid customer ID';
    END IF;

    -- Fetch booking history
    SELECT 
        b.booking_id,
        p.property_name,
        p.location,
        b.check_in_date,
        b.check_out_date,
        b.total_amount,
        b.status
    FROM booking b
    JOIN property p ON b.property_id = p.property_id
    WHERE b.customer_id = p_customer_id
    ORDER BY b.check_in_date DESC;
END //

DELIMITER ;

CALL get_customer_booking_history(1);



/* =========================================================
   EXERCISE 1 – TASK 3
   Top-Rated Properties
========================================================= */

DELIMITER //

CREATE PROCEDURE get_top_rated_properties (
    IN p_location VARCHAR(200),
    IN p_property_type VARCHAR(50),
    IN p_min_rating INT
)
BEGIN
    -- Return top-rated properties with filters
    SELECT 
        p.property_id,
        p.property_name,
        p.location,
        p.property_type,
        AVG(r.rating) AS average_rating
    FROM property p
    JOIN review r ON p.property_id = r.property_id
    WHERE (p_location IS NULL OR p.location = p_location)
      AND (p_property_type IS NULL OR p.property_type = p_property_type)
    GROUP BY p.property_id
    HAVING average_rating >= p_min_rating;
END //

DELIMITER ;

CALL get_top_rated_properties('Kolkata, West Bengal', 'Hotel', 4);
