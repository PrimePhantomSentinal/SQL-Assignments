USE hospital_db;

-- =========================================================
-- TEST FOR Q17 & Q26
-- Proof: Final bill updates automatically on discharge
-- =========================================================

-- Before discharge
SELECT admission_id, total_amount
FROM Billing
WHERE admission_id = 3;

-- Discharge the patient
UPDATE Admissions
SET discharge_date = CURDATE()
WHERE admission_id = 3;

-- After discharge (total_amount should be recalculated)
SELECT admission_id, total_amount
FROM Billing
WHERE admission_id = 3;



-- =========================================================
-- TEST FOR Q18
-- Proof: Critical vitals automatically generate alerts
-- =========================================================

-- Insert critical vital signs
INSERT INTO vital_signs
VALUES (999, 1, 1, 45, '90/60', 40.5, 85);

-- Verify alert creation
SELECT *
FROM appointment_alerts
WHERE patient_id = 1;




-- =========================================================
-- TEST FOR Q19
-- Proof: Duplicate patient records are blocked
-- =========================================================

-- This should FAIL due to UNIQUE constraint on phone
INSERT INTO patients
VALUES (999, 'Test User', 'Male', '2000-01-01', '9876543210', 'Test City');



-- =========================================================
-- TEST FOR Q20 (Admission)
-- Proof: Room becomes occupied when patient is admitted
-- =========================================================

-- Check room status before admission
SELECT room_id, is_occupied
FROM Rooms
WHERE room_id = 105;

-- Admit a patient into room 105
INSERT INTO Admissions
VALUES (999, 2, 105, 1, CURDATE(), NULL);

-- Check room status after admission
SELECT room_id, is_occupied
FROM Rooms
WHERE room_id = 105;



-- =========================================================
-- TEST FOR Q20 (Discharge)
-- Proof: Room becomes available after discharge
-- =========================================================

UPDATE Admissions
SET discharge_date = CURDATE()
WHERE admission_id = 999;

SELECT room_id, is_occupied
FROM Rooms
WHERE room_id = 105;



-- =========================================================
-- TEST FOR Q21
-- Proof: Prescription blocked if medicine stock insufficient
-- =========================================================

-- This should FAIL with "Insufficient medicine stock"
INSERT INTO prescriptions
VALUES (999, 1, 1, 'Insulin 10ml', '10 units', 500, CURDATE());



-- =========================================================
-- TEST FOR Q22
-- Proof: Role-based access control (conceptual test)
-- =========================================================

-- Show roles
SHOW ROLES;

-- Show grants for role
SHOW GRANTS FOR hospital_admin;



-- =========================================================
-- TEST FOR Q23
-- Proof: Missed appointments generate alerts
-- =========================================================

-- Manually run event logic for demonstration
INSERT INTO appointment_alerts
(appointment_id, patient_id, doctor_id, alert_message)
SELECT appointment_id,
       patient_id,
       doctor_id,
       'Patient missed scheduled follow-up appointment'
FROM appointments
WHERE status = 'Scheduled'
  AND appointment_date < CURDATE();

-- Verify alerts
SELECT *
FROM appointment_alerts;



-- =========================================================
-- TEST FOR Q24
-- Proof: Inventory auto-updates on transaction
-- =========================================================

-- Check inventory before transaction
SELECT supply_id, available_quantity
FROM medical_inventory
WHERE supply_id = 1;

-- Use inventory
INSERT INTO inventory_transaction
(supply_id, transaction_type, quantity)
VALUES (1, 'Used', 50);

-- Check inventory after transaction
SELECT supply_id, available_quantity
FROM medical_inventory
WHERE supply_id = 1;



-- =========================================================
-- TEST FOR Q25
-- Proof: Monthly hospital report procedure works
-- =========================================================

CALL monthly_hospital_report(8, 2024);
