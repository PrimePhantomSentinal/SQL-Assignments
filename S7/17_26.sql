USE hospital_db;  -- Select the hospital database


-- =========================================================
-- Q17 & Q26:
-- Automatically update the final bill when a patient
-- is discharged from the hospital
-- =========================================================

DELIMITER //

CREATE TRIGGER trg_update_final_bill_on_discharge
AFTER UPDATE ON Admissions                -- Trigger fires after an admission record is updated
FOR EACH ROW                             -- Executes once for each updated row
BEGIN
    IF NEW.discharge_date IS NOT NULL THEN  -- Check if discharge has happened
        UPDATE Billing
        SET total_amount =
              consultation_fee             -- Add consultation fee
            + treatment_cost               -- Add treatment cost
            + room_charges                 -- Add room charges
        WHERE admission_id = NEW.admission_id;  -- Update bill for the same admission
    END IF;
END //

DELIMITER ;


-- =========================================================
-- Q18:
-- Notify hospital staff if a patient's vital signs
-- cross critical thresholds
-- =========================================================

DELIMITER //

CREATE TRIGGER trg_critical_vitals_alert
AFTER INSERT ON vital_signs               -- Trigger fires after vital signs are recorded
FOR EACH ROW
BEGIN
    IF NEW.heart_rate < 50                -- Check for low heart rate
       OR NEW.oxygen_level < 90           -- Check for low oxygen level
       OR NEW.temperature > 39.0 THEN     -- Check for high body temperature

        INSERT INTO appointment_alerts
        (appointment_id, patient_id, doctor_id, alert_message)
        VALUES
        (NULL, NEW.patient_id, NULL,      -- Insert alert for the affected patient
         'CRITICAL: Patient vital signs below safe threshold');
    END IF;
END //

DELIMITER ;


-- =========================================================
-- Q19:
-- Prevent duplicate patient records using phone number
-- =========================================================

ALTER TABLE patients
ADD CONSTRAINT uq_patient_phone UNIQUE (phone); -- Enforces uniqueness of phone numbers


-- =========================================================
-- Q20:
-- Mark a room as occupied when a patient is admitted
-- =========================================================

DELIMITER //

CREATE TRIGGER trg_room_occupied
AFTER INSERT ON Admissions                -- Trigger fires when a new admission is created
FOR EACH ROW
BEGIN
    UPDATE Rooms
    SET is_occupied = TRUE                -- Mark room as occupied
    WHERE room_id = NEW.room_id;          -- Update the assigned room
END //

DELIMITER ;


-- =========================================================
-- Q20:
-- Mark a room as available when a patient is discharged
-- =========================================================

DELIMITER //

CREATE TRIGGER trg_room_vacated
AFTER UPDATE ON Admissions                -- Trigger fires after admission record update
FOR EACH ROW
BEGIN
    IF NEW.discharge_date IS NOT NULL THEN -- Check if discharge occurred
        UPDATE Rooms
        SET is_occupied = FALSE           -- Mark room as available
        WHERE room_id = NEW.room_id;
    END IF;
END //

DELIMITER ;


-- =========================================================
-- Q21:
-- Verify pharmacy stock before issuing medicines
-- =========================================================

DELIMITER //

CREATE TRIGGER trg_check_medicine_stock
BEFORE INSERT ON prescriptions            -- Trigger fires before a prescription is inserted
FOR EACH ROW
BEGIN
    DECLARE available INT;                -- Variable to store available stock

    SELECT available_quantity
    INTO available
    FROM pharmacy_inventory
    WHERE medicine_name = NEW.medication; -- Fetch stock for the requested medicine

    IF available IS NULL                  -- Medicine not found
       OR available < NEW.quantity THEN   -- Or insufficient quantity
        SIGNAL SQLSTATE '45000'            -- Raise custom error
        SET MESSAGE_TEXT = 'Insufficient medicine stock';
    END IF;
END //

DELIMITER ;


-- =========================================================
-- Q22:
-- Restrict modification of sensitive patient data
-- =========================================================

CREATE ROLE IF NOT EXISTS hospital_admin; -- Create role for authorized staff

GRANT SELECT, UPDATE, DELETE
ON hospital_db.patients
TO hospital_admin;                        -- Grant full access to patient records

REVOKE UPDATE, DELETE
ON hospital_db.patients
FROM 'staff_user'@'%';                   -- Remove modification rights from regular staff


-- =========================================================
-- Q23:
-- Generate alerts for missed follow-up appointments
-- =========================================================

CREATE EVENT IF NOT EXISTS evt_missed_appointments
ON SCHEDULE EVERY 1 DAY                   -- Event runs automatically once per day
DO
INSERT INTO appointment_alerts
(appointment_id, patient_id, doctor_id, alert_message)
SELECT appointment_id,
       patient_id,
       doctor_id,
       'Patient missed scheduled follow-up appointment'
FROM appointments
WHERE status = 'Scheduled'                -- Appointment was not completed
  AND appointment_date < CURDATE();       -- Appointment date has already passed


-- =========================================================
-- Q24:
-- Automatically update medical inventory based on usage
-- or receipt of supplies
-- =========================================================

DELIMITER //

CREATE TRIGGER trg_inventory_update
AFTER INSERT ON inventory_transaction     -- Trigger fires after inventory transaction
FOR EACH ROW
BEGIN
    IF NEW.transaction_type = 'Received' THEN
        UPDATE medical_inventory
        SET available_quantity = available_quantity + NEW.quantity -- Increase stock
        WHERE supply_id = NEW.supply_id;
    ELSE
        UPDATE medical_inventory
        SET available_quantity = available_quantity - NEW.quantity -- Decrease stock
        WHERE supply_id = NEW.supply_id;
    END IF;
END //

DELIMITER ;


-- =========================================================
-- Q25:
-- Generate monthly hospital admission and prescription report
-- =========================================================

DELIMITER //

CREATE PROCEDURE monthly_hospital_report
(IN report_month INT, IN report_year INT) -- Input parameters for month and year
BEGIN
    -- Calculate total admissions for the given month
    SELECT COUNT(*) AS total_admissions
    FROM Admissions
    WHERE MONTH(admission_date) = report_month
      AND YEAR(admission_date) = report_year;

    -- Calculate prescription trends by medication
    SELECT medication,
           COUNT(*) AS total_prescriptions
    FROM prescriptions
    GROUP BY medication;
END //

DELIMITER ;


-- =========================================================
-- Optional Test Call
-- =========================================================

CALL monthly_hospital_report(8, 2024);    -- Example: August 2024 report
