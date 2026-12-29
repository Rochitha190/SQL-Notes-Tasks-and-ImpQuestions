create database day9;
use day9;

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    sale_date DATE,
    employee VARCHAR(50),
    department VARCHAR(50),
    amount DECIMAL(10,2)
);
INSERT INTO sales
(sale_id, sale_date, employee, department, amount)
VALUES
(1, '2026-01-01', 'Arun', 'IT', 5000),
(2, '2026-01-02', 'Arun', 'IT', 7000),
(3, '2026-01-03', 'Balu', 'HR', 4000),
(4, '2026-01-04', 'Arun', 'IT', 6000),
(5, '2026-01-05', 'Balu', 'HR', 8000),
(6, '2026-01-06', 'Arun', 'IT', 9000),
(7, '2026-01-07', 'Balu', 'HR', 5000);
SELECT * FROM sales;

-- Task 1: Write a query to display each employee's current sales amount and previous sales amount using LAG()
-- LAG() retrieves the sales amount from the previous row without requiring a self-join.
SELECT
    employee,
    sale_date,
    amount AS current_sales,
    LAG(amount) OVER (
        PARTITION BY employee
        ORDER BY sale_date
    ) AS previous_sales
FROM sales;

-- Task 2: Display current sales amount and next sales amount using LEAD()
-- LEAD() retrieves the sales amount from the next row.
SELECT
    employee,
    sale_date,
    amount AS current_sales,
    LEAD(amount) OVER (
        PARTITION BY employee
        ORDER BY sale_date
    ) AS next_sales
FROM sales;

-- Task 3: Calculate the daily running total of sales using SUM() OVER()
-- A running total calculates cumulative sales as each new transaction occurs.
SELECT
	employee,
    sale_date,
    amount,
    SUM(amount) OVER (
        ORDER BY sale_date
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_total
FROM sales;

-- Task 4: Calculate department-wise running total using PARTITION BY
-- PARTITION BY department calculates separate running totals for each department.
SELECT
    employee,
    department,
    sale_date,
    amount,
    SUM(amount) OVER (
        PARTITION BY department
        ORDER BY sale_date
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS department_running_total
FROM sales;

-- Task 5: Calculate a 3-row moving average using AVG() and window frames
-- A moving average calculates the average of the current row and the previous two rows.
SELECT
    sale_date,
    amount,
    ROUND(
        AVG(amount) OVER (
            ORDER BY sale_date
            ROWS BETWEEN 2 PRECEDING
            AND CURRENT ROW
            ), 2
		) AS moving_average
FROM sales;

-- Task 6: Find the first sales transaction of each employee using FIRST_VALUE()
-- FIRST_VALUE() returns the first value within each employee's window.
SELECT
    employee,
    sale_date,
    amount,
    FIRST_VALUE(amount) OVER (
        PARTITION BY employee
        ORDER BY sale_date
    ) AS first_sales
FROM sales;

-- Task 7: Find the last sales transaction of each employee using LAST_VALUE()
-- LAST_VALUE() retrieves the last value in the specified window frame.
SELECT
    employee,
    sale_date,
    amount,
    LAST_VALUE(amount) OVER (
        PARTITION BY employee
        ORDER BY sale_date
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND UNBOUNDED FOLLOWING
    ) AS last_sales
FROM sales;
-- We use:
-- ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
-- This ensures that the window includes all rows, including the employee's final transaction.


-- Task 8: Calculate the difference between current sales and previous sales
-- Subtract the previous transaction's amount from the current transaction's amount.
SELECT
    employee,
    sale_date,
    amount AS current_sales,
    LAG(amount) OVER (
        PARTITION BY employee
        ORDER BY sale_date
    ) AS previous_sales,
    amount - LAG(amount) OVER (
        PARTITION BY employee
        ORDER BY sale_date
    ) AS sales_difference
FROM sales;

-- Task 9: Calculate percentage growth compared with the previous transaction
-- Formula: Growth % = (Sales - Previous Sales) / Previous Sales X 100
SELECT
    employee,
    sale_date,
    amount AS current_sales,
    LAG(amount) OVER (
        PARTITION BY employee
        ORDER BY sale_date
    ) AS previous_sales,
    ROUND(
			(amount - LAG(amount) OVER (
			 PARTITION BY employee
			 ORDER BY sale_date)
			 ) * 100.0 /
        NULLIF(
            LAG(amount) OVER (
                PARTITION BY employee
                ORDER BY sale_date), 0
         ), 2
    ) AS growth_percentage
FROM sales;


-- Task 10: Generate a combined sales report
-- Required columns:
-- Employee name
-- Sale date
-- Sales amount
-- Previous sales
-- Next sales
-- Running total
-- 3-row moving average
SELECT
    employee,
    sale_date,
    amount AS sales_amount,
    LAG(amount) OVER (
        PARTITION BY employee
        ORDER BY sale_date
    ) AS previous_sales,
    LEAD(amount) OVER (
        PARTITION BY employee
        ORDER BY sale_date
    ) AS next_sales,
    SUM(amount) OVER (
        PARTITION BY employee
        ORDER BY sale_date
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_total,
    ROUND(
        AVG(amount) OVER (
            PARTITION BY employee
            ORDER BY sale_date
            ROWS BETWEEN 2 PRECEDING
            AND CURRENT ROW
        ), 2
    ) AS moving_average
FROM sales
ORDER BY employee, sale_date;