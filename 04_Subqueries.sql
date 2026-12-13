-- SQL Problem Solving: Subqueries
-- Topics: scalar subquery, IN, EXISTS, correlated subquery

CREATE DATABASE IF NOT EXISTS sql_practice;
USE sql_practice;

DROP TABLE IF EXISTS employees;
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department VARCHAR(30),
    salary DECIMAL(10,2)
);

INSERT INTO employees VALUES
(1, 'Anu', 'IT', 45000),
(2, 'Bala', 'HR', 35000),
(3, 'Charan', 'IT', 55000),
(4, 'Divya', 'Finance', 50000),
(5, 'Ezhil', 'HR', 32000),
(6, 'Farah', 'IT', 60000);

-- Find employees earning more than the overall average salary
SELECT employee_name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- Find employees who work in departments that have an employee earning above 50000
SELECT employee_name, department
FROM employees
WHERE department IN (
    SELECT department
    FROM employees
    WHERE salary > 50000
);

-- Find the employee or employees receiving the highest salary
SELECT employee_name, salary
FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);

-- Correlated subquery: employees earning more than their department average
SELECT e.employee_name, e.department, e.salary
FROM employees e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.department = e.department
);

-- EXISTS: show departments that have at least one employee
SELECT DISTINCT e.department
FROM employees e
WHERE EXISTS (
    SELECT 1
    FROM employees e2
    WHERE e2.department = e.department
);
