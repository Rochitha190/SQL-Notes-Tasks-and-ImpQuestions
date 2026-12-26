create database day7;
use day7;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    email VARCHAR(100),
    salary DECIMAL(10,2),
    joining_date DATE,
    performance_score INT
);
INSERT INTO employees
(employee_id, employee_name, email, salary, joining_date, performance_score)
VALUES
(101, 'Arun', 'ARUN@GMAIL.COM', 75000, '2022-05-10', 92),
(102, 'Bala', 'bala@gmail.com', 45000, '2023-08-15', 68),
(103, 'Charan', 'CHARAN@GMAIL.COM', 60000, '2021-03-20', 82),
(104, 'Divya', 'divya@gmail.com', 85000, '2020-11-05', 95),
(105, 'Esha', 'ESHA@GMAIL.COM', 35000, '2024-01-12', 55);

SELECT * FROM employees;

-- Task 1: String Functions
-- Display:
-- Employee name in uppercase.
-- Email in lowercase.
-- Length of employee name.
-- Clean employee name using TRIM().
SELECT
    UPPER(employee_name) AS Uppercase_Name,
    LOWER(email) AS Lowercase_Email,
    LENGTH(employee_name) AS Name_Length,
    TRIM(employee_name) AS Clean_Name
FROM employees;

-- Task 2: String Manipulation
-- Replace gmail.com with company.com in the email column.
SELECT
    employee_id,
    employee_name, 
    lower(email) AS Original_Email,
    REPLACE(lower(email), 'gmail.com', 'company.com') AS Updated_Email
FROM employees;

-- Task 3: Date Functions
-- Extract joining year and joining month for every employee.
SELECT
    employee_id,
    employee_name,
    joining_date,
    YEAR(joining_date) AS Joining_Year,
    MONTH(joining_date) AS Joining_Month
FROM employees;

-- Task 4: Monthly Analysis
-- Display employee count for each joining month.
SELECT 
	MONTH(joining_date) AS joining_Month,
    MONTHNAME(joining_date) AS Month_Name,
    COUNT(*) AS Employee_Count
FROM employees
GROUP BY 
		MONTH(joining_date),
        MONTHNAME(joining_date)
ORDER BY Joining_Month;

-- Task 5: Numeric Functions
-- Display:
-- Salary rounded to nearest integer.
-- Salary rounded to two decimal places.
-- Absolute salary difference from ₹50,000.
SELECT
    employee_id,
    employee_name,
    salary,
    ROUND(salary, 0) AS Rounded_Salary,
    ROUND(salary, 2) AS Two_Decimal_Salary,
    ABS(salary - 50000) AS Salary_Difference
FROM employees;

-- Task 6: CAST Function
-- Display: Assume salary is stored as VARCHAR in another table. 
-- Convert it into an integer or decimal and calculate the average salary.
CREATE TABLE employee_salary (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    salary VARCHAR(20)
);
INSERT INTO employee_salary
VALUES
(101, 'Arun', '75000'),
(102, 'Bala', '45000'),
(103, 'Charan', '60000'),
(104, 'Divya', '85000'),
(105, 'Esha', '35000');
select * from employee_salary;

SELECT
    AVG(CAST(salary AS DECIMAL(10,2))) AS AVERAGE_SALARY
FROM employee_salary;

-- Task 7: CASE WHEN – Salary Classification
-- Classify employees into:
-- Salary above ₹70,000 → High
-- Salary between ₹50,000 and ₹70,000 → Medium
-- Salary below ₹50,000 → Low
SELECT
    employee_id,
    employee_name,
    salary,
    CASE
        WHEN salary > 70000 THEN 'High'
        WHEN salary > 50000 AND 70000 THEN 'Medium'
        WHEN salary < 50000 THEN 'Low'
    END AS Salary_Category
FROM employees;

-- Task 8: CASE WHEN – Performance Classification
-- Classify performance:
-- 90 and above → Excellent
-- 75–89 → Good
-- 60–74 → Average
-- Below 60 → Needs Improvement
SELECT
    employee_id,
    employee_name,
    performance_score,
    CASE
        WHEN performance_score >= 90 THEN 'Excellent'
        WHEN performance_score BETWEEN 75 AND 89 THEN 'Good'
        WHEN performance_score BETWEEN 60 AND 74 THEN 'Average'
        WHEN performance_score < 60 THEN 'Needs Improvement'
    END AS Performance_Category
FROM employees;