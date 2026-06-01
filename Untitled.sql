use hospital_db;
select * from patients where address = "Delhi";
select `name`, specialization from doctors;
select * from appointments where appointment_date > "2024-08-01";

select  p.name as patient_name, d.name as doctor_name
from admissions a
join patients p on a.patient_id = p.patient_id
join doctors d on a.doctor_id = d.doctor_id;

select  doc.name as doctor_name, dep.department_name 
from  departments dep
join doctors doc on dep.department_id = doc.department_id  ;

select p.name as patient_name, a.appointment_date, d.name as doctor_name
from appointments a 
join patients p on a.patient_id = p.patient_id
join doctors d on a.doctor_id  = d.doctor_id;