-- EXERCISE 2 — Enforce Data Integrity Using Constraints
use accommodation;
ALTER TABLE customer
ADD CONSTRAINT uq_customer_email UNIQUE (email),
ADD CONSTRAINT chk_phone_length 
    CHECK (CHAR_LENGTH(phone_number) = 10),
MODIFY username VARCHAR(100) NOT NULL;
