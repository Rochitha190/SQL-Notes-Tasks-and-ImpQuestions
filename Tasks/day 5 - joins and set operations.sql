create database day5;
use day5;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    manager_id INT,
    department_id INT
);
INSERT INTO employees
(employee_id, employee_name, manager_id, department_id)
VALUES
(101, 'Arun', NULL, 1),
(102, 'Bala', 101, 1),
(103, 'Charan', 101, 2),
(104, 'Divya', 102, 2),
(105, 'Esha', 103, 3);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);
INSERT INTO departments
(department_id, department_name)
VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance');

SELECT * FROM employees;
SELECT * FROM departments;

-- Practical:-

-- Task 1: Self Join => Display employee names and their manager names.
SELECT
    e.employee_name AS Employee,
    m.employee_name AS Manager
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.employee_id;

-- Task 2: Self Join – Same Manager  => Find employees who report to the same manager.
SELECT
    e1.employee_name AS Employee1,
    e2.employee_name AS Employee2,
    m.employee_name AS Manager
FROM employees e1
JOIN employees e2
ON e1.manager_id = e2.manager_id
AND e1.employee_id < e2.employee_id
JOIN employees m
ON e1.manager_id = m.employee_id;

-- Task 3: Multi-Table Join => Display employee name and department name using employees and departments.
SELECT
    e.employee_name,
    d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;
	
-- Task 4: Three-Table Join => Assume the following tables exist:
-- customers
-- orders
-- payments
-- Display customer name, order ID and payment amount.
USE day5;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);
INSERT INTO customers
(customer_id, customer_name, city)
VALUES
(1, 'Rahul', 'Bengaluru'),
(2, 'Priya', 'Mysuru'),
(3, 'Kiran', 'Chennai'),
(4, 'Sneha', 'Hyderabad'),
(5, 'Amit', 'Mumbai');

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);
INSERT INTO orders
(order_id, customer_id, order_date)
VALUES
(201, 1, '2026-12-01'),
(202, 2, '2026-12-02'),
(203, 1, '2026-12-03'),
(204, 3, '2026-12-04'),
(205, 4, '2026-12-05');

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    FOREIGN KEY (order_id)
    REFERENCES orders(order_id)
);
INSERT INTO payments
(payment_id, order_id, payment_amount, payment_status)
VALUES
(301, 201, 2500.00, 'Paid'),
(302, 202, 1800.00, 'Paid'),
(303, 203, 3200.00, 'Pending'),
(304, 204, 1500.00, 'Paid'),
(305, 205, 4000.00, 'Paid');

SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM payments;

SELECT
    c.customer_name,
    o.order_id,
    p.payment_amount
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN payments p
ON o.order_id = p.order_id;

-- Task 5: UNION => Create two queries to retrieve employee names from two different departments and 
-- combine the results without duplicates.
SELECT employee_name
FROM employees 
WHERE department_id = 1
UNION
SELECT employee_name
FROM employees 
WHERE department_id = 2;

-- Task 6: UNION ALL => Combine employee names from two departments while retaining duplicates.
SELECT employee_name
FROM employees
WHERE department_id = 1
UNION ALL
SELECT employee_name
FROM employees
WHERE department_id = 2;

-- Task 7: INTERSECT => Find common employee names between two department-wise employee lists.
SELECT employee_name
FROM employees
WHERE department_id = 1
INTERSECT
SELECT employee_name
FROM employees
WHERE department_id = 2;

-- Task 8: EXCEPT => Find employees present in the first department-wise list but not in the second.
SELECT employee_name
FROM employees
WHERE department_id = 1
EXCEPT
SELECT employee_name
FROM employees
WHERE department_id = 2;


-- Real-Time Challenges:-

-- 1. Display employees with their respective managers.
SELECT
    e.employee_name AS Employee,
    m.employee_name AS Manager
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.employee_id;

-- 2. Display employee names with department names.
SELECT
    e.employee_name,
    d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;

-- 3. Find employees working under the same manager.
SELECT
    e1.employee_name AS Employee1,
    e2.employee_name AS Employee2,
    m.employee_name AS Manager
FROM employees e1
JOIN employees e2
ON e1.manager_id = e2.manager_id
AND e1.employee_id < e2.employee_id
JOIN employees m
ON e1.manager_id = m.employee_id;

-- 4. Combine employee lists from HR and IT departments.
SELECT employee_name
FROM employees
WHERE department_id = 1
UNION
SELECT employee_name
FROM employees
WHERE department_id = 2;

-- 5. Find common employees between two employee lists.
SELECT employee_name
FROM employees
WHERE department_id = 1
INTERSECT
SELECT employee_name
FROM employees
WHERE department_id = 2;

-- 6. Identify employees present in one list but missing from another.
SELECT employee_name
FROM employees
WHERE department_id = 1
EXCEPT
SELECT employee_name
FROM employees
WHERE department_id = 2;