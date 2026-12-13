-- SQL Problem Solving: CRUD Operations
-- Topics: CREATE, INSERT, SELECT, UPDATE, DELETE

CREATE DATABASE IF NOT EXISTS sql_practice;
USE sql_practice;

DROP TABLE IF EXISTS students;
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    course VARCHAR(40),
    mark INT
);

-- CREATE TABLE is demonstrated above.

-- CREATE records using INSERT
INSERT INTO students VALUES
(1, 'Asha', 'Computer Science', 85),
(2, 'Bharath', 'Information Technology', 78),
(3, 'Chitra', 'Computer Science', 92),
(4, 'Dinesh', 'Electronics', 69);

-- READ: retrieve all student records
SELECT * FROM students;

-- READ: retrieve students scoring at least 80
SELECT * FROM students
WHERE mark >= 80;

-- UPDATE: change a student's mark
UPDATE students
SET mark = 82
WHERE student_id = 2;

SELECT * FROM students;

-- DELETE: remove one student record
DELETE FROM students
WHERE student_id = 4;

SELECT * FROM students;

-- Add a new column to the table
ALTER TABLE students
ADD email VARCHAR(100);

-- Update the new column for one student
UPDATE students
SET email = 'asha@example.com'
WHERE student_id = 1;

SELECT * FROM students;
