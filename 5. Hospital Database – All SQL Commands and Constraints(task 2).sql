-- 5. Hospital Database – All SQL Commands and Constraints
-- Create a database named hospital. Create a patient table with patient_id, patient_name, age, email, doctor_id and fees.
-- Apply the following constraints:
-- PRIMARY KEY
-- NOT NULL
-- UNIQUE
-- CHECK
-- DEFAULT

use college;
create table patient (
patient_id INT PRIMARY KEY AUTO_INCREMENT,
patient_name VARCHAR(50) NOT NULL,
age TINYINT,
email VARCHAR(100),
doctor_id INT,
fees double,
constraint email_address unique key(email),
constraint doctor_id_unique unique key(doctor_id),
constraint age_check check(18<=age)
);

show create table patient;