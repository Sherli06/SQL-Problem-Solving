-- SQL Problem Solving: Joins
-- Topics: INNER JOIN, LEFT JOIN, RIGHT JOIN

CREATE DATABASE IF NOT EXISTS sql_practice;
USE sql_practice;

DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(40)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department_id INT,
    salary DECIMAL(10,2)
);

INSERT INTO departments VALUES
(10, 'IT'),
(20, 'HR'),
(30, 'Finance'),
(40, 'Marketing');

INSERT INTO employees VALUES
(1, 'Anu', 10, 45000),
(2, 'Bala', 20, 35000),
(3, 'Charan', 10, 55000),
(4, 'Divya', 30, 50000),
(5, 'Ezhil', NULL, 30000);

-- INNER JOIN: employees who belong to a department
SELECT e.employee_name, d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;

-- LEFT JOIN: all employees, including those without a department
SELECT e.employee_name, d.department_name
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id;

-- RIGHT JOIN: all departments, including departments without employees
SELECT e.employee_name, d.department_name
FROM employees e
RIGHT JOIN departments d
ON e.department_id = d.department_id;

-- Display employee names and salaries with their department names
SELECT e.employee_name, e.salary, d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
ORDER BY e.salary DESC;
