-- Task 1:⁠ ⁠Write a query to list all columns from the booking table along with the corresponding customer_id and property_id.

USE accommodation;

SELECT 
    b.*,
    b.customer_id,
    b.property_id
FROM booking b;

-- Task 2
-- booking.customer_id → references customer(customer_id), creating a one-to-many relationship.
-- booking.property_id → references property(property_id), creating a one-to-many relationship.
