/*
HOSPITAL PATIENT CARE OPERATIONS ANALYTICS
MySQL Business Analytics Project
SPRINT 1: BUSINESS UNDERSTANDING AND DATA UNDERSTANDING

1.1 COMPANY BACKGROUND
CarePlus Hospital is a multi-specialty healthcare provider
serving patients through outpatient consultations,
diagnostics, follow-ups, procedures, and emergency care.
The Hospital Operations team wants to use data to understand
patient demand, appointment behaviour, treatment performance,
doctor and room utilization, and operational problems.

1.2 ROLE
Assume the role of a Data Analyst supporting Hospital
Operations and Patient Services.

1.3 ER DIAGRAM INTERPRETATION
The project contains five tables:
1. patients
2. appointments
3. treatments
4. doctors
5. rooms

PRIMARY KEYS
patients       -> patient_id
appointments   -> appointment_id
treatments     -> treatment_id
doctors        -> doctor_id
rooms          -> room_id

FOREIGN KEYS
appointments.patient_id
    -> patients.patient_id
appointments.doctor_id
    -> doctors.doctor_id
treatments.appointment_id
    -> appointments.appointment_id
treatments.doctor_id
    -> doctors.doctor_id
treatments.room_id
    -> rooms.room_id
    
RELATIONSHIPS
One patient can have many appointments.
One appointment can have many treatment records.
One doctor can handle many appointments.
One doctor can handle many treatments.
One room can be used for many treatments.

RELATIONSHIP FLOW
patients -> appointments -> treatments
doctors -> appointments
doctors -> treatments
rooms -> treatments

1.4 ANALYTICAL THINKING FROM THE ER DIAGRAM
QUESTION 1
Management wants to identify patients who have booked
multiple appointments. Which table and columns are needed?
Answer:
The appointments table is required.
Columns:
- patient_id
- appointment_id
The patient_id can be grouped and the number of appointments
can be counted for each patient.

QUESTION 2
Operations wants to identify appointments that required more
than one treatment attempt. Where is this information found?
Answer:
The information is found in the treatments table.
Columns:
- appointment_id
- treatment_attempt

The appointment_id connects treatment records to the
appointment, while treatment_attempt shows the treatment
attempt number.

QUESTION 3
Patient Services wants to compare General, Corporate, and
Insurance patients based on appointment activity. Which
tables must be connected?
Answer:
The patients and appointments tables must be connected.
Columns:
- patients.patient_id
- patients.patient_type
- appointments.patient_id
- appointments.appointment_id

QUESTION 4
Operations wants to compare service types based on treatment
duration and waiting time. Which tables are required?
Answer:
The appointments and treatments tables are required.
Columns:
- appointments.appointment_id
- appointments.service_type
- treatments.appointment_id
- treatments.treatment_duration_min
- treatments.waiting_time_min

QUESTION 5
The team wants to identify which doctors handled treatments
and examine their recorded ratings. What information is needed?
Answer:
The doctors and treatments tables are required.
Columns:
- doctors.doctor_id
- doctors.doctor_name
- doctors.rating
- treatments.doctor_id
- treatments.treatment_id

QUESTION 6
Operations wants to understand whether different room/equipment
types are used for different service types. Which tables and
columns are required?
Answer:
The appointments, treatments, and rooms tables are required.
Columns:
- appointments.appointment_id
- appointments.service_type
- treatments.appointment_id
- treatments.room_id
- rooms.room_id
- rooms.room_type
- rooms.equipment_type

QUESTION 7
Management wants to compare treatment performance across
cities. What information must be connected?
Answer:
The patients, appointments, and treatments tables must be
connected.

Columns:
- patients.patient_id
- patients.city
- appointments.patient_id
- appointments.appointment_id
- treatments.appointment_id
- treatments.status
- treatments.treatment_duration_min
- treatments.waiting_time_min

QUESTION 8
Operations wants to investigate whether higher-priority
appointments have longer waiting times or different outcomes.
What information is needed?
Answer:
The appointments and treatments tables are required.
Columns:
- appointments.appointment_id
- appointments.priority
- treatments.appointment_id
- treatments.waiting_time_min
- treatments.status

QUESTION 9
Management wants to understand whether treatment outcomes
differ across service types. What tables and fields should
be combined?
Answer:
The appointments and treatments tables should be combined.
Columns:
- appointments.appointment_id
- appointments.service_type
- treatments.appointment_id
- treatments.status

QUESTION 10
The Patient Services team wants to connect each patient to
their appointments and treatment outcomes. What relationships
are required?
Answer:
The patients, appointments, and treatments tables are required.
Relationships:
patients.patient_id
    -> appointments.patient_id
appointments.appointment_id
    -> treatments.appointment_id
Therefore, the relationship is:
patients -> appointments -> treatments
*/


-- SPRINT 2: DATABASE SETUP
-- 2.1 CREATE DATABASE

CREATE DATABASE hospital_patient_care_analytics;
USE hospital_patient_care_analytics;

-- 2.2 CREATE PATIENTS TABLE
CREATE TABLE patients (
    patient_id VARCHAR(10) PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    age INT NOT NULL,
    gender VARCHAR(10) NOT NULL,
    city VARCHAR(50) NOT NULL,
    patient_type VARCHAR(20) NOT NULL,
    preferred_time_slot VARCHAR(20) NOT NULL,
    registration_date DATE NOT NULL
);

-- 2.3 CREATE DOCTORS TABLE
CREATE TABLE doctors (
    doctor_id VARCHAR(10) PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    specialty VARCHAR(50) NOT NULL,
    hire_date DATE NOT NULL,
    rating DECIMAL(3,2) NOT NULL,
    employment_type VARCHAR(20) NOT NULL,
    is_active VARCHAR(3) NOT NULL
);

-- 2.4 CREATE ROOMS TABLE
CREATE TABLE rooms (
    room_id VARCHAR(10) PRIMARY KEY,
    room_type VARCHAR(30) NOT NULL,
    floor INT NOT NULL,
    equipment_type VARCHAR(50) NOT NULL,
    capacity INT NOT NULL,
    last_maintenance_date DATE NOT NULL,
    is_available VARCHAR(3) NOT NULL
);

-- 2.5 CREATE APPOINTMENTS TABLE
CREATE TABLE appointments (
    appointment_id VARCHAR(10) PRIMARY KEY,
    patient_id VARCHAR(10) NOT NULL,
    appointment_date DATE NOT NULL,
    doctor_id VARCHAR(10) NOT NULL,
    service_type VARCHAR(30) NOT NULL,
    priority VARCHAR(20) NOT NULL,
    estimated_cost DECIMAL(10,2) NOT NULL,
    booking_channel VARCHAR(20) NOT NULL,

    FOREIGN KEY (patient_id)
        REFERENCES patients(patient_id),

    FOREIGN KEY (doctor_id)
        REFERENCES doctors(doctor_id)
);

-- 2.6 CREATE TREATMENTS TABLE
CREATE TABLE treatments (
    treatment_id VARCHAR(10) PRIMARY KEY,
    appointment_id VARCHAR(10) NOT NULL,
    doctor_id VARCHAR(10) NOT NULL,
    room_id VARCHAR(10) NOT NULL,
    actual_treatment_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    treatment_attempt INT NOT NULL,
    treatment_duration_min INT NOT NULL,
    waiting_time_min INT NOT NULL,
    treatment_cost DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (appointment_id)
        REFERENCES appointments(appointment_id),

    FOREIGN KEY (doctor_id)
        REFERENCES doctors(doctor_id),

    FOREIGN KEY (room_id)
        REFERENCES rooms(room_id)
);

-- 2.7 CHECK TABLES
SHOW TABLES;

-- Select the project database.
USE hospital_patient_care_analytics;

-- Check that all five tables exist.
SHOW TABLES;

-- Verify the number of records imported into each table.
SELECT 'patients' AS table_name, COUNT(*) AS total_rows FROM patients
UNION ALL
SELECT 'doctors', COUNT(*) FROM doctors
UNION ALL
SELECT 'rooms', COUNT(*) FROM rooms
UNION ALL
SELECT 'appointments', COUNT(*) FROM appointments
UNION ALL
SELECT 'treatments', COUNT(*) FROM treatments;

-- -- Check the structure of all five project tables.
DESCRIBE patients;
DESCRIBE doctors;
DESCRIBE rooms;
DESCRIBE appointments;
DESCRIBE treatments;


-- HOSPITAL PATIENT CARE OPERATIONS ANALYTICS
-- SPRINT 3: BASIC ANALYSIS / DATA EXPLORATION
/*-- Purpose:
-- To perform basic analysis on the hospital database and understand the overall size, services, doctors,
rooms, appointment values, and treatment performance.
*/

-- STEP 1: SELECT THE PROJECT DATABASE
-- Select the hospital analytics database before analysis.
USE hospital_patient_care_analytics;

-- QUESTION 1
-- What is the total number of patients?
-- COUNT(*) counts all patient records in the patients table.
SELECT COUNT(*) AS total_patients
FROM patients;

-- QUESTION 2
-- What is the total number of appointments?
-- COUNT(*) counts all appointment records.
SELECT COUNT(*) AS total_appointments
FROM appointments;


-- QUESTION 3
-- What is the total number of treatment records?
-- COUNT(*) counts all treatment records.
SELECT COUNT(*) AS total_treatment_records
FROM treatments;

-- QUESTION 4
-- What are the different medical service types?
-- DISTINCT removes duplicate service types
-- and shows each different service available.
SELECT DISTINCT service_type
FROM appointments
ORDER BY service_type;

-- QUESTION 5
-- How many doctors are currently active?
-- Count doctors whose is_active value is 'Yes'.
SELECT COUNT(*) AS active_doctors
FROM doctors
WHERE is_active = 'Yes';


-- QUESTION 6
-- What are the different room types?

-- DISTINCT shows each different room type
-- available in the hospital.
SELECT DISTINCT room_type
FROM rooms
ORDER BY room_type;

-- QUESTION 7
-- What is the total estimated appointment value?
-- SUM() adds the estimated cost of all appointments.
SELECT ROUND(SUM(estimated_cost), 2) AS total_estimated_appointment_value
FROM appointments;

-- QUESTION 8
-- What is the average treatment duration?
-- AVG() calculates the average treatment duration
-- in minutes.
SELECT ROUND(AVG(treatment_duration_min), 2)
       AS average_treatment_duration_minutes
FROM treatments;


/*
SPRINT 4: OBJECTIVE-BASED ANALYSIS
HOSPITAL PATIENT CARE OPERATIONS ANALYTICS
The following analytical questions are formulated from the
five Sprint 4 objectives.
The queries are used to analyse patient demand, appointment
behaviour, treatment performance, doctor and room performance,
and treatment/appointment problems.
*/
-- 4.1 UNDERSTAND PATIENT AND APPOINTMENT DEMAND

-- QUESTION 4.1.1
-- Which cities have the highest appointment volume?
SELECT
    p.city,
    COUNT(a.appointment_id) AS appointment_volume
FROM patients p
JOIN appointments a
    ON p.patient_id = a.patient_id
GROUP BY p.city
ORDER BY appointment_volume DESC;

-- QUESTION 4.1.2
-- How does appointment volume differ across service types and priority levels?
SELECT
    service_type,
    priority,
    COUNT(*) AS appointment_volume
FROM appointments
GROUP BY service_type, priority
ORDER BY service_type, appointment_volume DESC;

-- QUESTION 4.1.3
-- How does appointment volume change over time?
SELECT
    YEAR(appointment_date) AS appointment_year,
    MONTH(appointment_date) AS appointment_month,
    COUNT(*) AS appointment_volume
FROM appointments
GROUP BY
    YEAR(appointment_date),
    MONTH(appointment_date)
ORDER BY
    appointment_year,
    appointment_month;
    
-- QUESTION 4.1.4
-- Which patient types contribute the highest estimated appointment value?
SELECT
    p.patient_type,
    ROUND(SUM(a.estimated_cost), 2) AS total_estimated_value
FROM patients p
JOIN appointments a
    ON p.patient_id = a.patient_id
GROUP BY p.patient_type
ORDER BY total_estimated_value DESC;

-- QUESTION 4.1.5
-- How does each booking channel contribute to appointment demand?
SELECT
    booking_channel,
    COUNT(*) AS appointment_volume,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM appointments),
        2
    ) AS demand_percentage
FROM appointments
GROUP BY booking_channel
ORDER BY appointment_volume DESC;

-- 4.2 UNDERSTAND PATIENT APPOINTMENT BEHAVIOUR

-- QUESTION 4.2.1
-- Which patients have the highest number of appointments?

SELECT
    p.patient_id,
    p.patient_name,
    COUNT(a.appointment_id) AS appointment_count
FROM patients p
JOIN appointments a
    ON p.patient_id = a.patient_id
GROUP BY
    p.patient_id,
    p.patient_name
ORDER BY appointment_count DESC;

-- QUESTION 4.2.2
-- Which patients have the highest cumulative estimated appointment value?

SELECT
    p.patient_id,
    p.patient_name,
    ROUND(SUM(a.estimated_cost), 2) AS cumulative_estimated_value
FROM patients p
JOIN appointments a
    ON p.patient_id = a.patient_id
GROUP BY
    p.patient_id,
    p.patient_name
ORDER BY cumulative_estimated_value DESC;

-- QUESTION 4.2.3
-- How does patient appointment activity differ across cities?

SELECT
    p.city,
    COUNT(DISTINCT p.patient_id) AS active_patients,
    COUNT(a.appointment_id) AS appointment_count
FROM patients p
JOIN appointments a
    ON p.patient_id = a.patient_id
GROUP BY p.city
ORDER BY appointment_count DESC;

-- QUESTION 4.2.4
-- How do General, Corporate, and Insurance patients differ in appointment activity?
SELECT
    p.patient_type,
    COUNT(DISTINCT p.patient_id) AS patient_count,
    COUNT(a.appointment_id) AS appointment_count,
    ROUND(SUM(a.estimated_cost), 2) AS total_estimated_value
FROM patients p
JOIN appointments a
    ON p.patient_id = a.patient_id
GROUP BY p.patient_type
ORDER BY appointment_count DESC;

-- QUESTION 4.2.5
-- How do patient booking patterns change over time?

SELECT
    YEAR(a.appointment_date) AS appointment_year,
    MONTH(a.appointment_date) AS appointment_month,
    p.patient_type,
    COUNT(a.appointment_id) AS appointment_count
FROM patients p
JOIN appointments a
    ON p.patient_id = a.patient_id
GROUP BY
    YEAR(a.appointment_date),
    MONTH(a.appointment_date),
    p.patient_type
ORDER BY
    appointment_year,
    appointment_month,
    p.patient_type;


-- 4.3 EVALUATE TREATMENT PERFORMANCE
-- QUESTION 4.3.1
-- How do treatment outcomes differ across cities?
SELECT
    p.city,
    t.status,
    COUNT(t.treatment_id) AS treatment_count
FROM patients p
JOIN appointments a
    ON p.patient_id = a.patient_id
JOIN treatments t
    ON a.appointment_id = t.appointment_id
GROUP BY
    p.city,
    t.status
ORDER BY
    p.city,
    treatment_count DESC;

-- QUESTION 4.3.2
-- What are the average treatment duration and waiting time?
SELECT
    ROUND(AVG(treatment_duration_min), 2)
        AS average_treatment_duration,
    ROUND(AVG(waiting_time_min), 2)
        AS average_waiting_time
FROM treatments;

-- QUESTION 4.3.3
-- How many treatments are Completed, Cancelled, No-Show, Rescheduled, and In Progress?

SELECT
    status,
    COUNT(*) AS treatment_count
FROM treatments
GROUP BY status
ORDER BY treatment_count DESC;

-- QUESTION 4.3.4
-- Which cities have higher treatment activity or poorer treatment outcomes?

SELECT
    p.city,
    COUNT(t.treatment_id) AS total_treatments,
    SUM(
        CASE
            WHEN t.status IN ('Cancelled', 'No-Show', 'Rescheduled')
            THEN 1
            ELSE 0
        END
    ) AS problem_treatments
FROM patients p
JOIN appointments a
    ON p.patient_id = a.patient_id
JOIN treatments t
    ON a.appointment_id = t.appointment_id
GROUP BY p.city
ORDER BY problem_treatments DESC, total_treatments DESC;


-- QUESTION 4.3.5
-- How does treatment performance change over time?
SELECT
    YEAR(actual_treatment_date) AS treatment_year,
    MONTH(actual_treatment_date) AS treatment_month,
    COUNT(treatment_id) AS treatment_count,
    ROUND(AVG(treatment_duration_min), 2)
        AS average_treatment_duration,
    ROUND(AVG(waiting_time_min), 2)
        AS average_waiting_time
FROM treatments
GROUP BY
    YEAR(actual_treatment_date),
    MONTH(actual_treatment_date)
ORDER BY
    treatment_year,
    treatment_month;


-- 4.4 UNDERSTAND DOCTOR AND ROOM PERFORMANCE
-- QUESTION 4.4.1
-- Which doctors handled the highest number of treatments?
SELECT
    d.doctor_id,
    d.doctor_name,
    COUNT(t.treatment_id) AS treatment_count
FROM doctors d
JOIN treatments t
    ON d.doctor_id = t.doctor_id
GROUP BY
    d.doctor_id,
    d.doctor_name
ORDER BY treatment_count DESC;

-- QUESTION 4.4.2
-- How do doctor treatment outcomes compare?

SELECT
    d.doctor_id,
    d.doctor_name,
    t.status,
    COUNT(t.treatment_id) AS treatment_count
FROM doctors d
JOIN treatments t
    ON d.doctor_id = t.doctor_id
GROUP BY
    d.doctor_id,
    d.doctor_name,
    t.status
ORDER BY
    d.doctor_name,
    treatment_count DESC;

-- QUESTION 4.4.3
-- How does treatment duration differ across doctors?
SELECT
    d.doctor_id,
    d.doctor_name,
    COUNT(t.treatment_id) AS treatment_count,
    ROUND(AVG(t.treatment_duration_min), 2)
        AS average_treatment_duration
FROM doctors d
JOIN treatments t
    ON d.doctor_id = t.doctor_id
GROUP BY
    d.doctor_id,
    d.doctor_name
ORDER BY average_treatment_duration DESC;


-- QUESTION 4.4.4
-- How is room usage distributed across room types and equipment types?
SELECT
    r.room_type,
    r.equipment_type,
    COUNT(t.treatment_id) AS treatment_count
FROM rooms r
JOIN treatments t
    ON r.room_id = t.room_id
GROUP BY
    r.room_type,
    r.equipment_type
ORDER BY treatment_count DESC;

-- QUESTION 4.4.5
-- How does treatment performance differ across rooms?
SELECT
    r.room_id,
    r.room_type,
    r.equipment_type,
    COUNT(t.treatment_id) AS treatment_count,
    ROUND(AVG(t.treatment_duration_min), 2)
        AS average_treatment_duration,
    ROUND(AVG(t.waiting_time_min), 2)
        AS average_waiting_time
FROM rooms r
JOIN treatments t
    ON r.room_id = t.room_id
GROUP BY
    r.room_id,
    r.room_type,
    r.equipment_type
ORDER BY treatment_count DESC;

-- 4.5 IDENTIFY TREATMENT AND APPOINTMENT PROBLEMS
-- QUESTION 4.5.1
-- Which appointments required multiple treatment attempts?
SELECT
    appointment_id,
    COUNT(*) AS treatment_attempt_count
FROM treatments
GROUP BY appointment_id
HAVING COUNT(*) > 1
ORDER BY treatment_attempt_count DESC;

-- QUESTION 4.5.2
-- What are the common treatment problem statuses?
SELECT
    status,
    COUNT(*) AS treatment_count
FROM treatments
WHERE status IN
    ('Cancelled', 'No-Show', 'Rescheduled')
GROUP BY status
ORDER BY treatment_count DESC;

-- QUESTION 4.5.3
-- Is waiting time higher for appointments requiring multiple treatment attempts?
SELECT
    CASE
        WHEN treatment_attempt > 1
        THEN 'Multiple Attempts'
        ELSE 'Single Attempt'
    END AS attempt_category,
    COUNT(*) AS treatment_count,
    ROUND(AVG(waiting_time_min), 2)
        AS average_waiting_time
FROM treatments
GROUP BY
    CASE
        WHEN treatment_attempt > 1
        THEN 'Multiple Attempts'
        ELSE 'Single Attempt'
    END
ORDER BY average_waiting_time DESC;

-- QUESTION 4.5.4
-- Which cities or service types have more cancellations, no-shows, or rescheduling?
SELECT
    p.city,
    a.service_type,
    t.status,
    COUNT(t.treatment_id) AS problem_count
FROM patients p
JOIN appointments a
    ON p.patient_id = a.patient_id
JOIN treatments t
    ON a.appointment_id = t.appointment_id
WHERE t.status IN
    ('Cancelled', 'No-Show', 'Rescheduled')
GROUP BY
    p.city,
    a.service_type,
    t.status
ORDER BY problem_count DESC;

-- QUESTION 4.5.5
-- Is appointment priority associated with waiting time or treatment outcomes?

SELECT
    a.priority,
    t.status,
    COUNT(t.treatment_id) AS treatment_count,
    ROUND(AVG(t.waiting_time_min), 2)
        AS average_waiting_time
FROM appointments a
JOIN treatments t
    ON a.appointment_id = t.appointment_id
GROUP BY
    a.priority,
    t.status
ORDER BY
    a.priority,
    average_waiting_time DESC;
    

/* FINDINGS
1. The mobile App is the largest appointment booking channel, contributing
29.57% of appointment demand with 887 appointments.
2. General patients represent the largest patient segment, contributing
1,594 appointments or approximately 53.13% of the available appointment
activity.
3. Appointment demand varies by month, with July 2025 recording the highest
monthly appointment volume of 276 appointments.
4. Treatment activity varies over time, with April 2025 recording the
highest treatment volume in the 2025 data at 327 treatments.
5. The overall treatment analysis contains 3,500 treatment records, with
an approximate average treatment duration of 38.72 minutes and average
waiting time of 15.62 minutes.
6. Room utilization varies across the hospital. Room R006 recorded the
highest treatment activity with 88 treatments.
7. Room R023 recorded the highest average waiting time at 18.15 minutes,
indicating an area that may require operational review.
8. Completed treatments are the dominant outcome, accounting for 2,464
records or approximately 70.40% of treatments.
9. Rescheduled treatments are the largest non-completed outcome, with
366 records, followed by cancellations and no-shows.
10. Routine treatments account for the largest treatment volume, while
Urgent treatments show the highest weighted average waiting time among
the priority groups.
*/
/* BUSINESS INSIGHTS
The App is the largest booking channel, so the hospital should continue improving its digital booking system.
General patients have the highest demand, so resources should be planned accordingly.
Appointment and treatment demand varies over time, helping management plan staff and capacity.
Waiting times vary across rooms and periods, so high-waiting areas should be monitored.
Room R006 has high treatment activity, so its workload should be monitored.
Room R023 has the highest waiting time, requiring investigation of scheduling and patient flow.
Completed treatments are the majority, but cancellations, rescheduling, and no-shows remain operational concerns.
Urgent treatments have higher waiting times, suggesting a need for better priority-based scheduling.
Overall, the analysis helps management improve patient flow, resource utilization, scheduling, and operational efficiency.
*/
/*
## Final Conclusion
The Hospital Patient Care Operations Analytics project successfully used MySQL to analyze healthcare operations data. The project covered database design, CSV data import, data exploration, and objective-based analysis.
The analysis identified important patterns in appointment demand, patient behaviour, treatment performance, room utilization, and treatment outcomes. These findings provide useful insights for improving hospital resource planning, patient flow, and operational efficiency.
Overall, the project demonstrates how SQL and data analysis can support **data-driven decision-making in healthcare operations**.
*/

/* 
## Practical Recommendations:-
1. Improve the mobile App booking system.
2. Plan staff and rooms based on appointment demand.
3. Reduce cancellations, rescheduling, and no-shows.
4. Monitor rooms with high waiting times.
5. Improve scheduling for urgent appointments.
6. Regularly monitor treatment duration and waiting time.
7. Use SQL analysis for continuous operational decision-making.
*/





















































