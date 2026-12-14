-- task 
-- create insert update delete select
use mysqllearning10;

-- 1. CREATE: Create a table named Student with columns id, name, age, department and city.
CREATE TABLE Student (Student_id INT PRIMARY KEY, 
Student_name VARCHAR(50),
Age TINYINT,
department VARCHAR(100),
city VARCHAR(100)
);

-- 2. INSERT: Insert 5 student records into the Student table.
INSERT INTO Student VALUES(101, "Dharshan", 23, "Python", "Cuddalore"),
						  (102, "Sriram", 25, "Devops", "Chennai"),
                          (103, "Gowtham", 18, "FullStack", "chidambaram"),
                          (104, "Saumya", 21, "Java", "Thanjavur"),
                          (105, "Aswin", 19, "C++", "Trichy");
                          
-- 3. UPDATE: Update the department of the student whose ID is 101 to Java.                         
UPDATE Student SET department="Java" WHERE Student_id=101;

-- 4. DELETE: Delete the student record whose ID is 105.
DELETE FROM Student WHERE Student_id=105;

-- 5. SELECT:Display all student records
SELECT * FROM Student;