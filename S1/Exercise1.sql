-- Task 1:⁠ ⁠Write a query to list all columns from the booking table along with the corresponding customer_id and property_id.
use accommodation;

SELECT c.customer_id, b.booking_id, p.property_id
FROM booking b
JOIN customer c ON b.customer_id = c.customer_id
JOIN property p ON b.property_id = p.property_id;

-- Task2:⁠ ⁠Explain the relationship between the booking table and the customer and property tables.
-- customer_id in booking references customer(customer_id) → one-to-many relationship.
-- property_id in booking references property(property_id) → one-to-many relationship.
