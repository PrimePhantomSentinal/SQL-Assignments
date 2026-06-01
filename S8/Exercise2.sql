/* =========================================================
   SESSION 1: Transaction A
   Purpose: Lock property and confirm booking
========================================================= */

START TRANSACTION;

-- Lock the property row
SELECT property_id, availability_status
FROM property
WHERE property_id = 1
FOR UPDATE;

-- Insert booking for Customer A
INSERT INTO booking
(
    booking_id,
    customer_id,
    property_id,
    check_in_date,
    check_out_date,
    total_amount,
    status,
    created_at,
    updated_at
)
VALUES
(
    401,
    171,
    1,
    '2026-05-01',
    '2026-05-05',
    20000.00,
    'Confirmed',
    NOW(),
    NOW()
);

-- Update property availability
UPDATE property
SET availability_status = 'Unavailable',
    updated_at = NOW()
WHERE property_id = 1;

-- Commit transaction and release lock
COMMIT;

/* =========================================================
   SESSION 2: Transaction B
   Purpose: Attempt booking same property (will wait)
========================================================= */

START TRANSACTION;

-- This waits until Session 1 commits
SELECT property_id, availability_status
FROM property
WHERE property_id = 1
FOR UPDATE;

-- Check availability after lock release
SELECT availability_status
FROM property
WHERE property_id = 1;

-- Cancel transaction since property is already booked
ROLLBACK;

