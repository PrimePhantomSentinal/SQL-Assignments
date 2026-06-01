Use accommodation;
/* =========================================================
   EXERCISE 1: Managing Transactions
   Scenario: Ramesh books a property but may cancel before commit
========================================================= */

START TRANSACTION;   -- Step 1: Start the transaction

-- insert the new customer_id first cause "You cannot insert a child record unless the parent record already exists".
INSERT INTO customer
(
    customer_id,
    username,
    first_name,
    last_name,
    email,
    password_hash,
    phone_number,
    created_at,
    updated_at
)
VALUES
(
    171,                                -- customer_id
    'ramesh_171',                       -- username
    'Ramesh',                           -- first_name
    'Kumar',                            -- last_name
    'ramesh.kumar@example.com',         -- email
    'hashed_password_123',              -- password_hash (dummy hash for testing)
    '9876543210',                       -- phone_number
    NOW(),                              -- created_at
    NOW()                               -- updated_at
);




-- Insert a new booking for Ramesh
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
    101,                                -- booking_id
    171,                                -- customer_id (MUST exist in customer table)
    1,                                  -- property_id (assumes property 1 exists)
    '2026-02-01',                       -- check_in_date
    '2026-02-05',                       -- check_out_date
    12000.00,                           -- total_amount
    'Pending',                          -- status
    NOW(),                              -- created_at
    NOW()                               -- updated_at
);



SAVEPOINT after_booking;   -- Step 2: Create a savepoint

-- Step 3: Ramesh updates the dates after realizing a mistake
UPDATE booking
SET check_in_date = '2026-02-03',
    check_out_date = '2026-02-07'
WHERE booking_id = 101;

/* Step 4:
   If Ramesh confirms → COMMIT
   If Ramesh cancels → ROLLBACK TO SAVEPOINT
*/

-- Scenario A: Ramesh confirms the booking
COMMIT;

-- Scenario B (alternative): Ramesh cancels
-- ROLLBACK TO after_booking;
