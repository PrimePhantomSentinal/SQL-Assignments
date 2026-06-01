/* =========================================================
   EXERCISE 2 – TASK 1
   Prevent Overbooking
========================================================= */

DELIMITER //

CREATE TRIGGER trg_prevent_overbooking
BEFORE INSERT ON booking
FOR EACH ROW
BEGIN
    DECLARE status_value VARCHAR(150);

    SELECT availability_status
    INTO status_value
    FROM property
    WHERE property_id = NEW.property_id;

    IF status_value = 'unavailable' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Property is unavailable for booking';
    END IF;
END //

DELIMITER ;

INSERT INTO booking
(customer_id, property_id, check_in_date, check_out_date, total_amount, status)
VALUES (1, 8, '2026-02-01', '2026-02-05', 50000, 'PENDING');

/* =========================================================
   EXERCISE 2 – TASK 2
   Update Availability After Booking
========================================================= */

DELIMITER //

CREATE TRIGGER trg_update_property_availability
AFTER INSERT ON booking
FOR EACH ROW
BEGIN
    UPDATE property
    SET availability_status = 'unavailable'
    WHERE property_id = NEW.property_id;
END //

DELIMITER ;

INSERT INTO booking
(customer_id, property_id, check_in_date, check_out_date, total_amount, status)
VALUES (2, 1, '2026-03-01', '2026-03-04', 75000, 'CONFIRMED');


/* =========================================================
   EXERCISE 2 – TASK 3
   Property Price Log Table
========================================================= */

CREATE TABLE property_price_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    property_id INT,
    old_price DECIMAL(10,2),
    new_price DECIMAL(10,2),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //

CREATE TRIGGER trg_log_price_change
BEFORE UPDATE ON property
FOR EACH ROW
BEGIN
    IF OLD.price_per_night <> NEW.price_per_night THEN
        INSERT INTO property_price_log
        (property_id, old_price, new_price)
        VALUES
        (OLD.property_id, OLD.price_per_night, NEW.price_per_night);
    END IF;
END //

DELIMITER ;

UPDATE property
SET price_per_night = 28000
WHERE property_id = 1;

SELECT * FROM property_price_log;
