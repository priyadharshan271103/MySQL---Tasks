-- 1. Student Database – DDL, DML and Constraints
-- Create a database named college. Create a table student with the following columns: student_id, student_name,
-- age, email, department and phone. Apply PRIMARY KEY, NOT NULL, UNIQUE and CHECK constraints. Insert 5 student 
-- records and update one student's department.

# create database
create database college;
use college;
create table student(
student_id int primary key auto_increment,
student_name varchar(50),
age int check (17<=age),
email varchar(100) unique key not null,
department varchar(50),
phone bigint unique key
);

insert into student values(1, "Dharshan", 23, "d@gmail.com", "SQL", 7339427628),
                          (2, "Sri", 26, "s@gmail.com", "dEVOPs", 7904102044),
                          (3, "Gowtham", 18, "G@gmail.com", "Python", 9986567876),
                          (4, "Shai", 19, "Sh@gmail.com", "Java", 7655678876);
insert into student(student_name, age, email, department, phone) value("naveen", 23, "n@gmail.com","Data Science", 9987657898);

update student set department="data analytics" where student_id=1;
                          