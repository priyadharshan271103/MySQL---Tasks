-- 2. Employee Database – DDL and DML
-- Create an employee table with emp_id, emp_name, salary, joining_date and city. Perform the following operations:
-- Insert 5 employee records.
-- Update the salary of one employee.
-- Delete an employee record.
-- Add a new column experience.
-- Modify the salary column datatype.

use college;
create table employee(
emp_id int PRIMARY KEY AUTO_INCREMENT,
emp_name varchar(50),
salary bigint,
joining_date date,
city varchar(100)
);

insert into employee values (1, "dharshan", 25000, "2027-04-28", "chennai"),
                            (2, "sriram", 40000, "2022-08-28", "cuddalore"),
                            (3, "gowtham", 30000, "2026-08-10", "chidambaram"),
                            (4, "Saumya", 23000, "2026-09-18", "thanjavur"),
                            (5, "aswin", 10000, "2025-11-27", "Trichy");
                            
update employee set salary=50000 where emp_id=1;
delete from employee where emp_id=5;
alter table employee add column experience varchar(50);
alter table employee modify column salary double;
select * from employee;