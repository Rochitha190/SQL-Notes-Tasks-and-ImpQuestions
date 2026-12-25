create database day6;
use day6;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    location VARCHAR(50)
);
INSERT INTO departments
(department_id, department_name, location)
VALUES
(1, 'HR', 'Bangalore'),
(2, 'IT', 'Chennai'),
(3, 'Finance', 'Bangalore');

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    salary DECIMAL(10,2),
    department_id INT,
    manager_id INT,
    FOREIGN KEY (department_id)
    REFERENCES departments(department_id),
    FOREIGN KEY (manager_id)
    REFERENCES employees(employee_id)
);
INSERT INTO employees
(employee_id, employee_name, salary, department_id, manager_id)
VALUES
(101, 'Arun', 60000, 1, NULL),
(102, 'Bala', 45000, 1, 101),
(103, 'Charan', 75000, 2, 101),
(104, 'Divya', 50000, 2, 103),
(105, 'Esha', 40000, 3, 101),
(106, 'Farhan', 55000, 3, 105);

SELECT * FROM departments;
SELECT * FROM employees;	

INSERT INTO departments
(department_id, department_name, location)
VALUES
(4, 'Marketing', 'Mysore');

-- Task 1: Scalar Subquery
-- Question: Find employees earning more than the company's average salary.
SELECT employee_id, employee_name, salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);

-- Task 2: Multi-Row Subquery
-- Question: Find employees working in departments located in Bangalore.
SELECT employee_id, employee_name, department_id
FROM employees
WHERE department_id IN (
    SELECT department_id
    FROM departments
    WHERE location = 'Bangalore'
);

-- Task 3: Correlated Subquery
-- Question: Find employees earning more than their respective department's average salary.
SELECT employee_id, employee_name, salary, department_id
FROM employees e
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
    WHERE department_id = e.department_id
);

-- Task 4: IN vs EXISTS
-- Question: Find departments that have at least one employee using both IN and EXISTS.

-- Method 1: Using IN
SELECT department_id, department_name
FROM departments
WHERE department_id IN (
    SELECT department_id
    FROM employees
);

-- Method 2: Using EXISTS
SELECT d.department_id, d.department_name
FROM departments d
WHERE EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.department_id = d.department_id
);

-- Task 5: NOT EXISTS
-- Question: Find departments that do not have any employees.
SELECT d.department_id, d.department_name
FROM departments d
WHERE NOT EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.department_id = d.department_id
);

-- Task 6: CTE (Common Table Expression)
-- Question: Create a CTE to calculate department-wise average salary and 
-- display employees earning above that average.
WITH Dept_Avg AS (
    SELECT department_id,
           AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department_id
)
SELECT e.employee_id,
       e.employee_name,
       e.salary,
       e.department_id,
       d.avg_salary
FROM employees e
JOIN Dept_Avg d
ON e.department_id = d.department_id
WHERE e.salary > d.avg_salary;

-- Task 7: Multiple CTEs
-- Question: Create two CTEs:
-- First CTE: Calculate department-wise employee count.
-- Second CTE: Calculate department-wise average salary.
WITH Dept_Count AS (
    SELECT department_id,
           COUNT(*) AS employee_count
    FROM employees
    GROUP BY department_id
),

Dept_Avg AS (
    SELECT department_id,
           AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department_id
)

SELECT d.department_name,
       dc.employee_count,
       da.avg_salary
FROM departments d

JOIN Dept_Count dc
ON d.department_id = dc.department_id

JOIN Dept_Avg da
ON d.department_id = da.department_id;

-- Task 8: Recursive CTE
-- Question: Generate numbers from 1 to 10 using a recursive CTE.
WITH RECURSIVE Numbers AS (

    -- Anchor Query
    SELECT 1 AS num

    UNION ALL

    -- Recursive Query
    SELECT num + 1
    FROM Numbers
    WHERE num < 10

)

SELECT num
FROM Numbers;

