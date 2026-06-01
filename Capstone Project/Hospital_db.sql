---------------------------------------------------
-- RESET (IMPORTANT)
---------------------------------------------------
DROP DATABASE IF EXISTS hospital_db;
CREATE DATABASE hospital_db;
USE hospital_db;

---------------------------------------------------
-- 1. Specialization
---------------------------------------------------
CREATE TABLE specialization (
    specialization_id INT AUTO_INCREMENT PRIMARY KEY,
    specialization_name VARCHAR(100) NOT NULL UNIQUE
);

---------------------------------------------------
-- 2. Doctor
---------------------------------------------------
CREATE TABLE doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    specialization_id INT NOT NULL,
    FOREIGN KEY (specialization_id)
        REFERENCES specialization(specialization_id)
);

---------------------------------------------------
-- 3. Patient
---------------------------------------------------
CREATE TABLE patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    date_of_birth DATE NOT NULL,
    gender ENUM('Male', 'Female', 'Other') NOT NULL,
    blood_group VARCHAR(5)
);

---------------------------------------------------
-- 4. Appointment
---------------------------------------------------
CREATE TABLE appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATETIME NOT NULL,
    reason TEXT,
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctor(doctor_id)
);

---------------------------------------------------
-- 5. Medical Record
---------------------------------------------------
CREATE TABLE medical_record (
    record_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    diagnosis TEXT NOT NULL,
    treatment TEXT,
    record_date DATE NOT NULL,
    FOREIGN KEY (patient_id)
        REFERENCES patient(patient_id)
);

---------------------------------------------------
-- 6. Medicine
---------------------------------------------------
CREATE TABLE medicine (
    medicine_id INT AUTO_INCREMENT PRIMARY KEY,
    medicine_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

---------------------------------------------------
-- 7. Prescription
---------------------------------------------------
CREATE TABLE prescription (
    prescription_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT NOT NULL,
    medicine_id INT NOT NULL,
    dosage VARCHAR(100) NOT NULL,
    instructions TEXT,
    FOREIGN KEY (appointment_id)
        REFERENCES appointment(appointment_id),
    FOREIGN KEY (medicine_id)
        REFERENCES medicine(medicine_id)
);

---------------------------------------------------
-- 8. Ward
---------------------------------------------------
CREATE TABLE ward (
    ward_id INT AUTO_INCREMENT PRIMARY KEY,
    ward_name VARCHAR(100) NOT NULL,
    ward_type ENUM('General', 'ICU', 'Emergency', 'Maternity', 'Surgery') NOT NULL
);

---------------------------------------------------
-- 9. Admission
---------------------------------------------------
CREATE TABLE admission (
    admission_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    ward_id INT NOT NULL,
    admission_date DATE NOT NULL,
    discharge_date DATE,
    reason TEXT,
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
    FOREIGN KEY (ward_id) REFERENCES ward(ward_id)
);

---------------------------------------------------
-- INSERT DATA (ALL GUARANTEED TO MATCH STRUCTURE)
---------------------------------------------------

-- Specialization
INSERT INTO specialization (specialization_name)
VALUES 
('Cardiology'),
('Neurology'),
('Orthopedics'),
('Pediatrics'),
('General Medicine');

-- Doctor
INSERT INTO doctor (first_name, last_name, phone, specialization_id)
VALUES
('Arun', 'Sharma', '9876543210', 1),
('Meera', 'Nair', '9123456780', 2),
('Ravi', 'Kumar', '9988776655', 3),
('Priya', 'Menon', '9090909090', 4),
('Sameer', 'Joshi', '9000011111', 5);

-- Patient
INSERT INTO patient (first_name, last_name, phone, date_of_birth, gender, blood_group)
VALUES
('Amit', 'Verma', '8000000001', '1990-05-14', 'Male', 'A+'),
('Sneha', 'Rao', '8000000002', '1985-09-22', 'Female', 'O+'),
('Kiran', 'Patil', '8000000003', '2000-12-01', 'Male', 'B+'),
('Anita', 'Shah', '8000000004', '1998-03-11', 'Female', 'AB+'),
('Rohit', 'Das', '8000000005', '2002-07-30', 'Male', 'O-');

-- Appointments
INSERT INTO appointment (patient_id, doctor_id, appointment_date, reason)
VALUES
(1, 1, '2025-01-10 10:00:00', 'Chest pain'),
(2, 2, '2025-01-11 11:30:00', 'Migraine'),
(3, 3, '2025-01-12 09:45:00', 'Back pain'),
(4, 4, '2025-01-13 14:00:00', 'Fever & cough'),
(5, 5, '2025-01-14 16:15:00', 'General checkup');

-- Medical Records
INSERT INTO medical_record (patient_id, diagnosis, treatment, record_date)
VALUES
(1, 'Hypertension', 'Medication + Lifestyle changes', '2025-01-10'),
(2, 'Migraine', 'Pain relief medication', '2025-01-11'),
(3, 'Muscle strain', 'Physiotherapy recommended', '2025-01-12'),
(4, 'Viral Infection', 'Antibiotics prescribed', '2025-01-13'),
(5, 'Routine Checkup', 'No treatment required', '2025-01-14');

-- Medicine
INSERT INTO medicine (medicine_name, description)
VALUES
('Paracetamol', 'Fever reducer and pain reliever'),
('Ibuprofen', 'Anti-inflammatory and pain reliever'),
('Aspirin', 'Pain reliever and anticoagulant'),
('Amoxicillin', 'Antibiotic medication'),
('Cough Syrup', 'Relieves cough and throat irritation');

-- Prescription
INSERT INTO prescription (appointment_id, medicine_id, dosage, instructions)
VALUES
(1, 1, '500mg', 'Take twice daily'),
(2, 2, '200mg', 'Take after meals'),
(3, 3, '100mg', 'Take once daily'),
(4, 4, '250mg', 'Take every 8 hours'),
(5, 5, '10ml', 'Take before bedtime');

-- Ward
INSERT INTO ward (ward_name, ward_type)
VALUES
('General Ward A', 'General'),
('ICU Block 1', 'ICU'),
('Emergency Unit', 'Emergency'),
('Maternity Ward', 'Maternity'),
('Surgical Ward 2', 'Surgery');

-- Admission
INSERT INTO admission (patient_id, ward_id, admission_date, discharge_date, reason)
VALUES
(1, 2, '2025-01-15', '2025-01-20', 'Heart monitoring'),
(2, 3, '2025-01-16', '2025-01-17', 'Severe headache'),
(3, 5, '2025-01-18', '2025-01-25', 'Spine treatment'),
(4, 1, '2025-01-19', NULL, 'Fever observation'),
(5, 4, '2025-01-20', '2025-01-23', 'Routine delivery');
