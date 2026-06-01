use accommodation;

USE accommodation;

-- =====================================================
-- Task 1: Insert a new customer with the given details
-- Hint: Use NOW() for created_at and updated_at
-- =====================================================
INSERT INTO customer (
    username,
    first_name,
    last_name,
    email,
    password_hash,
    phone_number,
    created_at,
    updated_at
)
VALUES (
    'john_doe',
    'John',
    'Doe',
    'john@example.com',
    'pass@123',
    '9876543210',
    NOW(),
    NOW()
);

-- =====================================================
-- Task 2: Insert two new property records using bulk insertion
-- Hint: Use a single INSERT statement with multiple rows
-- =====================================================
INSERT INTO property (
    owner_id,
    property_name,
    location,
    property_type,
    price_per_night,
    availability_status,
    created_at,
    updated_at
)
VALUES
    -- Property 1: Ocean View Apartment in Mumbai
    (9, 'Ocean View Apartment', 'Mumbai, India', 'Apartment', 4500.00, 'available', NOW(), NOW()),

    -- Property 2: Mountain Cabin in Manali
    (5, 'Mountain Cabin', 'Manali, India', 'Homestay', 3500.00, 'available', NOW(), NOW());

-- =====================================================
-- Task 3: Duplicate all bookings for customer_id = 3
-- Apply a 10% discount on total_amount
-- Set status to 'PENDING'
-- Update created_at and updated_at to current timestamp
-- Hint: Use INSERT ... SELECT
-- =====================================================
INSERT INTO booking (
    customer_id,
    property_id,
    check_in_date,
    check_out_date,
    total_amount,
    status,
    created_at,
    updated_at
)
SELECT
    customer_id,
    property_id,
    check_in_date,
    check_out_date,
    total_amount * 0.90,   -- Apply 10% discount
    'PENDING',             -- Set new booking status
    NOW(),
    NOW()
FROM booking
WHERE customer_id = 3;

