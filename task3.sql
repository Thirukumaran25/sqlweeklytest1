create database hospitalvisit_db;
use hospitalvisit_db;


CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);


INSERT INTO departments (department_id, department_name) VALUES
(1, 'Cardiology'),
(2, 'Neurology'),
(3, 'Pediatrics');


CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);


INSERT INTO doctors (doctor_id, doctor_name, department_id) VALUES
(101, 'Dr. Alice Johnson', 1),
(102, 'Dr. Bob Williams', 2),
(103, 'Dr. Cathy Davis', 3),
(104, 'Dr. Mike Brown', NULL);


CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    dob DATE
);


INSERT INTO patients (patient_id, patient_name, dob) VALUES
(201, 'John Smith', '1990-05-15'),
(202, 'Jane Doe', '1985-08-20'),
(203, 'Peter Jones', '2010-01-01'),
(204, 'Sarah Lee', '1975-04-30');


CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    appointment_type VARCHAR(20), -- 'Routine' or 'Emergency'
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);


INSERT INTO appointments (appointment_id, patient_id, doctor_id, appointment_date, appointment_type) VALUES
(301, 201, 101, '2025-07-28', 'Routine'),
(302, 202, 102, '2025-07-29', 'Emergency'),
(303, 203, 103, '2025-07-29', 'Routine'),
(304, 201, 101, '2025-08-01', 'Routine'),
(305, 202, 102, '2025-08-02', 'Emergency'),
(306, 203, 103, '2025-08-02', 'Routine');



SELECT
    p.patient_name,
    a.appointment_date,
    a.appointment_type,
    d.doctor_name
FROM patients p
LEFT JOIN appointments a ON p.patient_id = a.patient_id
LEFT JOIN doctors d ON a.doctor_id = d.doctor_id
ORDER BY p.patient_name;



SELECT
    a.appointment_id,
    p.patient_name,
    d.doctor_name,
    a.appointment_date
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id
WHERE a.appointment_date BETWEEN '2025-07-29' AND '2025-08-01'
ORDER BY a.appointment_date;



SELECT
    d.department_name,
    COUNT(a.appointment_id) AS total_visits
FROM departments d
JOIN doctors doc ON d.department_id = doc.department_id
JOIN appointments a ON doc.doctor_id = a.doctor_id
GROUP BY d.department_name
ORDER BY total_visits DESC;


SELECT
    doc.doctor_name,
    a.appointment_id,
    a.appointment_date
FROM doctors doc
join appointments a ON doc.doctor_id = a.doctor_id
ORDER BY doc.doctor_name, a.appointment_date;


SELECT
    daily_summary.appointment_date,
    daily_summary.appointment_count
FROM (
    SELECT
        appointment_date,
        COUNT(appointment_id) AS appointment_count
    FROM appointments
    GROUP BY appointment_date
) AS daily_summary
ORDER BY daily_summary.appointment_date;


SELECT
    a.appointment_id,
    p.patient_name,
    a.appointment_type,
    CASE a.appointment_type
        WHEN 'Emergency' THEN 'Emergency Visit'
        WHEN 'Routine' THEN 'Routine Check-up'
        ELSE 'Other'
    END AS visit_category
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
ORDER BY a.appointment_id;



SELECT
    a.appointment_id,
    p.patient_name,
    a.appointment_date,
    'Regular Visit' AS visit_type
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
WHERE a.appointment_type = 'Routine'

UNION

SELECT
    a.appointment_id,
    p.patient_name,
    a.appointment_date,
    'Emergency Visit' AS visit_type
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
WHERE a.appointment_type = 'Emergency'
ORDER BY visit_type, appointment_date DESC;


