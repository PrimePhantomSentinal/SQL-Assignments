USE accommodation;

SET SQL_SAFE_UPDATES = 0;


-- =====================================================
-- Task 1: Update booking status to 'COMPLETED'
-- for confirmed bookings where check_out_date is before today
-- Hint: Use CURDATE()
-- =====================================================
UPDATE booking
SET status = 'COMPLETED',
    updated_at = NOW()        -- Update timestamp for modified records
WHERE status = 'CONFIRMED'
  AND check_out_date < CURDATE();

-- =====================================================
-- Task 2: Increase property price by 10%
-- for properties that have received at least one review with rating = 5
-- =====================================================
UPDATE property
SET price_per_night = price_per_night * 1.10,
    updated_at = NOW()        -- Track price update time
WHERE property_id IN (
    SELECT DISTINCT property_id
    FROM review
    WHERE rating = 5
);

-- =====================================================
-- Task 3: Update customer contact details using a subquery
-- Find customer_id for 'Amit Patil'
-- Update email and phone number
-- =====================================================
UPDATE customer
SET 
    email = 'amit_patil_90@gmail.com',
    phone_number = '9998887776',
    updated_at = NOW()
WHERE first_name = 'Amit'
  AND last_name = 'Patil';

