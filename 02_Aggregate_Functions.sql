-- SQL Problem Solving: Aggregate Functions
-- Topics: COUNT, SUM, AVG, MIN, MAX, GROUP BY, HAVING

CREATE DATABASE IF NOT EXISTS sql_practice;
USE sql_practice;

DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    product_name VARCHAR(50),
    category VARCHAR(30),
    quantity INT,
    price DECIMAL(10,2)
);

INSERT INTO orders VALUES
(101, 'Arun', 'Keyboard', 'Electronics', 2, 1200),
(102, 'Banu', 'Mouse', 'Electronics', 3, 500),
(103, 'Arun', 'Notebook', 'Stationery', 5, 60),
(104, 'Charu', 'Pen', 'Stationery', 10, 20),
(105, 'Banu', 'Monitor', 'Electronics', 1, 8500),
(106, 'Deepak', 'Notebook', 'Stationery', 4, 60);

-- Count the total number of orders
SELECT COUNT(*) AS total_orders FROM orders;

-- Calculate the total sales value
SELECT SUM(quantity * price) AS total_sales FROM orders;

-- Find the average product price
SELECT AVG(price) AS average_price FROM orders;

-- Find the minimum and maximum product prices
SELECT MIN(price) AS lowest_price, MAX(price) AS highest_price
FROM orders;

-- Calculate sales for each product category
SELECT category, SUM(quantity * price) AS category_sales
FROM orders
GROUP BY category;

-- Find categories with total sales greater than 2000
SELECT category, SUM(quantity * price) AS category_sales
FROM orders
GROUP BY category
HAVING SUM(quantity * price) > 2000;

-- Count how many orders each customer placed
SELECT customer_name, COUNT(*) AS order_count
FROM orders
GROUP BY customer_name
ORDER BY order_count DESC;
