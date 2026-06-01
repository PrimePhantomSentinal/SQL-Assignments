/* =========================================================
   EXERCISE 3: AUTOMATE TASKS WITH SCHEDULED EVENTS
   DATABASE: accommodation
========================================================= */

USE accommodation;

/* =========================================================
   TASK 1: DAILY BOOKING SUMMARY REPORT
   - Stores total bookings
   - Stores total revenue
   - Stores unique properties booked per day
   - Event runs every minute (for testing)
========================================================= */

-- Enable event scheduler
SET GLOBAL event_scheduler = ON;

-- Drop table if it already exists (safe re-run)
DROP TABLE IF EXISTS daily_booking_summary;

-- Create table to store daily booking summary
CREATE TABLE daily_booking_summary (
    report_date DATE PRIMARY KEY,
    total_bookings INT,
    total_revenue DECIMAL(12,2),
    unique_properties INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Drop event if it already exists (safe re-run)
DROP EVENT IF EXISTS evt_daily_booking_summary;

-- Create scheduled event to populate daily booking summary
CREATE EVENT evt_daily_booking_summary
ON SCHEDULE EVERY 1 MINUTE
DO
INSERT INTO daily_booking_summary
(report_date, total_bookings, total_revenue, unique_properties)
SELECT
    CURDATE(),
    COUNT(*) AS total_bookings,
    IFNULL(SUM(total_amount), 0) AS total_revenue,
    COUNT(DISTINCT property_id) AS unique_properties
FROM booking
WHERE DATE(created_at) = CURDATE()
ON DUPLICATE KEY UPDATE
    total_bookings = VALUES(total_bookings),
    total_revenue = VALUES(total_revenue),
    unique_properties = VALUES(unique_properties);

/* ---- TEST QUERY FOR TASK 1 ---- */
SELECT * FROM daily_booking_summary;



/* =========================================================
   TASK 2: INACTIVE PROPERTY CLEANUP
   - Marks properties as 'inactive'
   - If no bookings in last 6 months
   - Event runs every minute (for testing)
========================================================= */

-- Drop event if it already exists (safe re-run)
DROP EVENT IF EXISTS evt_inactive_property_cleanup;

-- Create scheduled event for inactive property cleanup
CREATE EVENT evt_inactive_property_cleanup
ON SCHEDULE EVERY 1 MINUTE
DO
UPDATE property p
SET availability_status = 'inactive',
    updated_at = CURRENT_TIMESTAMP
WHERE NOT EXISTS (
    SELECT 1
    FROM booking b
    WHERE b.property_id = p.property_id
      AND b.created_at >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
);

/* ---- TEST QUERY FOR TASK 2 ---- */
SELECT property_id, property_name, availability_status
FROM property;
