-- =========================================================
-- EXERCISE 4: Validate Schema Using GenAI (Refined Version)
-- =========================================================

CREATE TABLE refund (
    refund_id INT AUTO_INCREMENT PRIMARY KEY,          -- Unique refund identifier

    booking_id INT NOT NULL,                            -- Each refund must belong to a booking

    refund_amount DECIMAL(10,2) NOT NULL,               -- Refund value in currency

    refund_date DATE NOT NULL,                          -- Date refund was processed

    -- Ensure refund amount is non-negative
    CONSTRAINT chk_refund_amount 
        CHECK (refund_amount >= 0),

    -- Ensure one refund per booking (prevents duplicates)
    CONSTRAINT uq_booking_refund 
        UNIQUE (booking_id),

    -- Maintain referential integrity with booking table
    CONSTRAINT fk_refund_booking
        FOREIGN KEY (booking_id)
        REFERENCES booking(booking_id)
        ON DELETE CASCADE                                -- Auto-remove refund if booking is deleted
);

-- A GenAI tool was used to review the refund table schema to identify missing constraints, data integrity risks, and redundancy.

-- Issues Identified by GenAI
-- Potential negative refund values
-- Resolved using a CHECK (refund_amount >= 0) constraint.
-- Possibility of multiple refunds for the same booking
--  Resolved using a UNIQUE (booking_id) constraint.
-- Risk of orphan refund records if a booking is deleted
-- Resolved using ON DELETE CASCADE in the foreign key.
-- Lack of schema readability for maintainability
-- Addressed by adding meaningful inline comments.

-- After applying these constraints and 
-- refactoring suggestions, the schema ensures strong referential integrity, prevents redundancy, enforces business rules, and follows SQL best practices.