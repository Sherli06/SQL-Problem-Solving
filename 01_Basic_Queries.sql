-- SQL Problem Solving: Basic Queries
-- Topics: SELECT, DISTINCT, WHERE, LIKE, BETWEEN, IN, ORDER BY, LIMIT

CREATE DATABASE IF NOT EXISTS sql_practice;
USE sql_practice;

DROP TABLE IF EXISTS employees;
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department VARCHAR(30),
    city VARCHAR(30),
    salary DECIMAL(10,2)
);

INSERT INTO employees VALUES
(1, 'Anu', 'IT', 'Chennai', 45000),
(2, 'Bala', 'HR', 'Trichy', 35000),
(3, 'Charan', 'IT', 'Coimbatore', 55000),
(4, 'Divya', 'Finance', 'Chennai', 50000),
(5, 'Ezhil', 'HR', 'Madurai', 32000),
(6, 'Farah', 'IT', 'Trichy', 60000);

-- Display all employees
SELECT * FROM employees;

-- Display only employee names and salaries
SELECT employee_name, salary FROM employees;

-- Find employees working in the IT department
SELECT * FROM employees
WHERE department = 'IT';

-- Find employees earning between 35000 and 55000
SELECT * FROM employees
WHERE salary BETWEEN 35000 AND 55000;

-- Find employees whose names start with 'D'
SELECT * FROM employees
WHERE employee_name LIKE 'D%';

-- Display the unique department names
SELECT DISTINCT department FROM employees;

-- Sort employees by salary from highest to lowest
SELECT * FROM employees
ORDER BY salary DESC;

-- Display the three highest-paid employees
SELECT * FROM employees
ORDER BY salary DESC
LIMIT 3;
