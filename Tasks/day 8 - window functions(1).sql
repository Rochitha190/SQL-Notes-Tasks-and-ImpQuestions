create database day8;
use day8;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);
INSERT INTO employees
(emp_id, emp_name, department, salary)
VALUES
(101, 'Arun', 'IT', 60000),
(102, 'Banu', 'HR', 45000),
(103, 'Kiran', 'IT', 75000),
(104, 'Divya', 'HR', 55000),
(105, 'Ravi', 'IT', 75000),
(106, 'Priya', 'Finance', 50000),
(107, 'Manoj', 'Finance', 65000),
(108, 'Sneha', 'HR', 45000),
(109, 'Ajay', 'IT', 50000),
(110, 'Meena', 'Finance', 55000);
SELECT * FROM employees;

-- Task 1: ROW_NUMBER()
-- Question: Display all employees with a unique row number
-- based on salary in descending order using ROW_NUMBER().
SELECT
    emp_id,
    emp_name,
    department,
    salary,
    ROW_NUMBER() OVER (
        ORDER BY salary DESC, emp_id
    ) AS row_num
FROM employees;

-- Task 2: RANK()
-- Question: Display employee names, salaries, and ranks using RANK() based on salary from highest to lowest.
SELECT
    emp_name,
    salary,
    RANK() OVER (
        ORDER BY salary DESC
    ) AS salary_rank
FROM employees;

-- Task 3: DENSE_RANK()
-- Question: Display employee names, salaries, and ranks using DENSE_RANK()
-- based on salary from highest to lowest.
SELECT
    emp_name,
    salary,
    DENSE_RANK() OVER (
        ORDER BY salary DESC
    ) AS dense_salary_rank
FROM employees;

-- Task 4: ROW_NUMBER() with PARTITION BY
-- Question: Assign row numbers separately for each department based on salary in descending order.
SELECT
    emp_name,
    department,
    salary,
    ROW_NUMBER() OVER (
        PARTITION BY department
        ORDER BY salary DESC, emp_id
    ) AS dept_row_num
FROM employees;

-- Task 5: RANK() with PARTITION BY
-- Question: Rank employees department-wise using RANK() and PARTITION BY.
SELECT
    emp_name,
    department,
    salary,
    RANK() OVER (
        PARTITION BY department
        ORDER BY salary DESC
    ) AS dept_rank
FROM employees;

-- Task 6: DENSE_RANK() department-wise and compare with RANK()
-- Question: Rank employees department-wise using DENSE_RANK() and compare the output with RANK().
SELECT
    emp_name,
    department,
    salary,
    RANK() OVER (
        PARTITION BY department
        ORDER BY salary DESC
    ) AS dept_rank,
    DENSE_RANK() OVER (
        PARTITION BY department
        ORDER BY salary DESC
    ) AS dept_dense_rank
FROM employees;

-- Task 7: NTILE(4)
-- Question: Divide all employees into four salary groups using NTILE(4).
SELECT
    emp_name,
    salary,
    NTILE(4) OVER (
        ORDER BY salary DESC, emp_id
    ) AS salary_group
FROM employees;

-- Task 8: NTILE(3) with PARTITION BY
-- Question: Divide employees into three performance groups separately within each department using NTILE(3).
SELECT
    emp_name,
    department,
    salary,
    NTILE(3) OVER (
        PARTITION BY department
        ORDER BY salary DESC, emp_id
    ) AS performance_group
FROM employees;

-- Task 9: Find the highest-paid employee in each department using ROW_NUMBER() and CTE
-- Question: Identify the highest-paid employee in each department using ROW_NUMBER() and a CTE or subquery.
WITH EmployeeRank AS (
    SELECT
        emp_id,
        emp_name,
        department,
        salary,

        ROW_NUMBER() OVER (
            PARTITION BY department
            ORDER BY salary DESC, emp_id
        ) AS rn

    FROM employees
)
SELECT
    emp_id,
    emp_name,
    department,
    salary
FROM EmployeeRank
WHERE rn = 1;