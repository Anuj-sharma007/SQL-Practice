CREATE DATABASE IF NOT EXISTS HospitalDB;
USE HospitalDB;

CREATE TABLE province_names (
    province_id CHAR(2) PRIMARY KEY,
    province_name VARCHAR(30) NOT NULL);
show tables;

CREATE TABLE patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(30) NOT NULL,
    last_name VARCHAR(30) NOT NULL,
    gender CHAR(1) CHECK (gender IN ('M','F')),
    birth_date DATE,
    city VARCHAR(30),
    province_id CHAR(2),
    allergies VARCHAR(80),
    height DECIMAL(3,0),
    weight DECIMAL(4,0),
    FOREIGN KEY (province_id) REFERENCES province_names(province_id)
);

CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(30) NOT NULL,
    last_name VARCHAR(30) NOT NULL,
    specialty VARCHAR(25)
);

CREATE TABLE admissions (
    patient_id INT,
    admission_date DATE NOT NULL,
    discharge_date DATE,
    diagnosis VARCHAR(50),
    attending_doctor_id INT,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (attending_doctor_id) REFERENCES doctors(doctor_id)
);

INSERT INTO province_names (province_id, province_name) VALUES
('DL', 'Delhi'),
('MH', 'Maharashtra'),
('KA', 'Karnataka'),
('TN', 'Tamil Nadu'),
('RJ', 'Rajasthan');

select * from province_names;

INSERT INTO patients (first_name, last_name, gender, birth_date, city, province_id, allergies, height, weight) VALUES
('Ravi', 'Sharma', 'M', '1985-06-15', 'Delhi', 'DL', 'Peanuts', 170, 70),
('Priya', 'Verma', 'F', '1992-11-20', 'Mumbai', 'MH', 'Dust', 160, 55),
('Amit', 'Kumar', 'M', '1978-03-10', 'Bengaluru', 'KA', 'None', 175, 72),
('Sneha', 'Iyer', 'F', '1990-05-05', 'Chennai', 'TN', 'Pollen', 158, 52),
('Arjun', 'Singh', 'M', '1983-12-01', 'Jaipur', 'RJ', 'Gluten', 180, 80),
('Neha', 'Gupta', 'F', '1995-08-18', 'Delhi', 'DL', 'None', 162, 54),
('Vikram', 'Patil', 'M', '1987-09-09', 'Pune', 'MH', 'Lactose', 174, 68),
('Divya', 'Reddy', 'F', '1993-04-04', 'Mysuru', 'KA', 'Dust', 165, 58),
('Manoj', 'Yadav', 'M', '1989-02-22', 'Madurai', 'TN', 'Peanuts', 172, 75),
('Kavita', 'Mehta', 'F', '1991-07-07', 'Udaipur', 'RJ', 'None', 160, 50);
select * from patients;

INSERT INTO doctors (first_name, last_name, specialty) VALUES
('Anil', 'Kapoor', 'Cardiology'),
('Sunita', 'Joshi', 'Neurology'),
('Rajesh', 'Mishra', 'Orthopedics'),
('Meera', 'Nair', 'Dermatology'),
('Suresh', 'Rao', 'Pediatrics');

INSERT INTO admissions (patient_id, admission_date, discharge_date, diagnosis, attending_doctor_id) VALUES
(1, '2023-01-10', '2023-01-20', 'Heart Disease', 1),
(6, '2023-02-15', '2023-02-25', 'Chest Pain', 1),
(2, '2023-03-05', '2023-03-12', 'Migraine', 2),
(8, '2023-03-18', '2023-03-28', 'Epilepsy', 2),
(3, '2023-04-01', '2023-04-10', 'Fracture', 3),
(7, '2023-04-15', '2023-04-25', 'Back Pain', 3),
(4, '2023-05-01', '2023-05-08', 'Skin Allergy', 4),
(10, '2023-05-12', '2023-05-20', 'Eczema', 4),
(5, '2023-06-02', '2023-06-15', 'Fever', 5),
(9, '2023-06-18', '2023-06-27', 'Flu', 5);

-- 1. Display all patient details from the patients table.
select * from patients;
-- 2. Show first_name, last_name, and city of all patients living in Delhi.
select first_name,last_name,city
from patients
where city="delhi";
-- 3. Display patients who are allergic to "Peanuts".
select * from patients where allergies="peanuts";
-- 4. Display all doctors, ordered by specialty in ascending order.
select * from doctors;
select * from doctors
order by specialty;
-- 5. Find all distinct city names from the patients table.
select distinct city from patients;
-- 6. Show all patients whose province_id is in ('DL','MH').
select * from patients
where province_id in ('dl','mh');
-- 7. Display patients whose height is between 160 and 170.
select * from patients 
where height between 160 and 170;
-- 8. Find patients whose first_name starts with "S".
select * from patients
where first_name like 's%';
-- 9. Display patient name, city, and province name .
select concat(first_name," ",last_name) Full_Name,city,province_name
from patients p,province_names pv
where p.province_id=pv.province_id;
-- 10. Show patient name, diagnosis, and doctor name by joining patients, admissions, and doctors.
-- 11. Find all patients admitted under "Cardiology" doctors.
select * from admissions;
-- 12. Count the total number of patients in each province.
select province_id,count(*)
from patients
group by 1;

-- 13. Find the average weight of patients grouped by gender.
select gender,
avg(weight) Avg_Weight
from patients
group by 1;

-- 14. Show the number of admissions handled by each doctor.

-- 15. Display doctors who treated more than 1 patient (use HAVING).
select * from doctors;
select * from admissions;


-- 16. Display patients’ names and show "Minor" if weight < 55, "Normal" if weight between 55–75, else "Overweight".
select *,
case
when weight<55 then 'Minor'
when weight between 55 and 75 then 'Normal'
else 'Overweight'
end "Status"
from patients;
-- 17. Show patient names with a column Manager_Status using IF: "Female" if gender = 'F' "Male" otherwise.
select concat(first_name," ",last_name) Patient_name, 
if(gender='f','Female','Male') Manager_Status
from patients;

-- 18. Display patient names with their birth year (use YEAR(birth_date)).
select first_name,
year(birth_date) Birth_year
from patients;

-- 19. Find patients who were born in the month of August.
select *
from patients
where month(birth_date)=8;
select month(birth_date) from patients;

-- 20. Display admission details with length of stay (DATEDIFF(discharge_date, admission_date)) for each patient.
select * from admissions;
select *,datediff(discharge_date, admission_date)Admission_length  from admissions;
-- 21. Show all admissions made in the year 2023.
select *
from admissions 
where year(admission_date)=2023;
-- 22. Display patients with their age (use TIMESTAMPDIFF(YEAR, birth_date, CURDATE())).
select * ,TIMESTAMPDIFF(YEAR, birth_date, CURDATE()) Current_Age
from patients;
-- 23. Find patients admitted in the last 90 days (admission_date >= CURDATE() - INTERVAL 90 DAY).



-- 24. Update all patients from Delhi and set their city = 'New Delhi'.
set sql_safe_updates=1;
update  patients set city="New Delhi"
where city ="Delhi";
select * from patients;

-- 25. Delete all admissions where the diagnosis = 'Flu'.
select * from admissions;
delete from admissions where diagnosis="flu";

-- 26. Insert a new patient: 'Rohit', 'Bansal', 'M', '1998-09-15', 'Pune', 'MH', 'None', 170, 65.
INSERT INTO patients (first_name, last_name, gender, birth_date, city, province_id, allergies, height, weight) VALUES(
'Rohit', 'Bansal', 'M', '1998-09-15', 'Pune', 'MH', 'None', 170, 65);
select * from patients;

use hospitaldb;

select * from patients;
select * from admissions;
select * from doctors;

select
concat_ws(" ",p.first_name,p.last_name),
p.allergies,
a.diagnosis,
concat(d.first_name,d.last_name) Doctor
from patients as p
join admissions as a
join doctors as d
on p.patient_id=a.patient_id
and a.attending_doctor_id=d.doctor_id;

-- display patient details: name,gender,allergies, diagnosis,admission date
select concat(first_name,last_name) Patient_name,
gender,
allergies,
diagnosis,
admission_date
from patients
join admissions
on patients.patient_id=admissions.patient_id;

select concat(first_name,last_name) Doctor,
count(*) no_of_patients
from admissions a
join doctors d
on a.attending_doctor_id=d.doctor_id
group by 1;