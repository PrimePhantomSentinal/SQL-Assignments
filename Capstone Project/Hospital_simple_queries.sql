use hospital_db;
SELECT 
    a.appointment_id,
    p.first_name AS patient,
    d.first_name AS doctor,
    a.appointment_date,
    a.reason
FROM appointment a
JOIN patient p ON a.patient_id = p.patient_id
JOIN doctor d ON a.doctor_id = d.doctor_id;

SELECT 
    d.first_name AS doctor,
    COUNT(a.appointment_id) AS total_appointments
FROM doctor d
LEFT JOIN appointment a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id;


SELECT p.*
FROM patient p
LEFT JOIN appointment a ON p.patient_id = a.patient_id
WHERE a.patient_id IS NULL;

SELECT 
    m.medicine_name,
    COUNT(prescription_id) AS times_prescribed
FROM prescription ps
JOIN medicine m ON ps.medicine_id = m.medicine_id
GROUP BY m.medicine_id
ORDER BY times_prescribed DESC;

SELECT 
    w.ward_name,
    AVG(DATEDIFF(a.discharge_date, a.admission_date)) AS avg_stay
FROM admission a
JOIN ward w ON a.ward_id = w.ward_id
WHERE a.discharge_date IS NOT NULL
GROUP BY w.ward_id;

SELECT 
    p.first_name,
    mr.diagnosis,
    mr.treatment,
    mr.record_date
FROM medical_record mr
JOIN patient p ON mr.patient_id = p.patient_id
WHERE p.patient_id = 1;

SELECT d.*
FROM doctor d
JOIN specialization s ON d.specialization_id = s.specialization_id
WHERE s.specialization_name = 'Neurology';

SELECT *
FROM appointment
WHERE DATE(appointment_date) = CURDATE();

SELECT *
FROM admission
ORDER BY admission_date DESC
LIMIT 5;
