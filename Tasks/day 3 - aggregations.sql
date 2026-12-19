-- Day 3: Aggregations
-- Learn: COUNT, SUM, AVG, MIN, MAX, GROUP BY, HAVING.
-- Practical:
-- Dataset: Employee Table
-- 1. Find the total number of employees using COUNT().
-- 2. Calculate the total salary of all employees using SUM().
-- 3. Find the average salary using AVG().
-- 4. Find the highest and lowest salary using MAX() and MIN().
-- 5. Calculate department-wise employee count using GROUP BY.
-- 6. Calculate department-wise average salary.
-- 7. Find location-wise total salary expenditure.
-- 8. Display departments having more than two employees using HAVING.
-- 9. Find departments where average salary is greater than ₹50,000.
-- 10. Find the department with the highest total salary expenditure.

CREATE DATABASE Day3;
USE Day3;
CREATE TABLE Employees (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(50),
    Department VARCHAR(50),
    Salary DECIMAL(10,2),
    City VARCHAR(50)
);

INSERT INTO Employees
(Emp_ID, Emp_Name, Department, Salary, City)
VALUES
(101, 'Rahul', 'IT', 60000, 'Bangalore'),
(102, 'Priya', 'HR', 45000, 'Chennai'),
(103, 'Arun', 'IT', 75000, 'Bangalore'),
(104, 'Sneha', 'Finance', 55000, 'Mumbai'),
(105, 'Kiran', 'HR', 40000, 'Bangalore'),
(106, 'Divya', 'IT', 50000, 'Chennai'),
(107, 'Ramesh', 'Finance', 65000, 'Mumbai'),
(108, 'Meena', 'Sales', 35000, 'Bangalore'),
(109, 'Vikram', 'Sales', 45000, 'Chennai'),
(110, 'Anjali', 'Finance', 70000, 'Bangalore'),
(111, 'Suresh', 'HR', 55000, 'Mumbai'),
(112, 'Kavya', 'IT', 80000, 'Bangalore');

SELECT * FROM Employees;

-- 1. Find total number of employees
SELECT COUNT(*) AS Total_Employees
FROM Employees;

-- 2. Find total salary of all employees
SELECT SUM(Salary) AS Total_Salary
FROM Employees;

-- 3. Find the average salary
SELECT AVG(Salary) AS Average_Salary
FROM Employees;

-- 4. Find the highest and lowest salary
SELECT MAX(Salary) AS Highest_Salary,
       MIN(Salary) AS Lowest_Salary
FROM Employees;

-- 5. Calculate department-wise employee count
SELECT Department, COUNT(*) AS Total_Employees
FROM Employees
GROUP BY Department;

-- 6. Calculate department-wise average salary
SELECT Department, AVG(Salary) AS Average_Salary
FROM Employees
GROUP BY Department;

-- 7. Find location-wise total salary expenditure
SELECT City, SUM(Salary) AS Total_Salary
FROM Employees
GROUP BY City;

-- 8. Displya departments having more than two employees
SELECT Department, COUNT(*) AS Total_Employees
FROM Employees
GROUP BY Department
HAVING COUNT(*) > 2;

-- 9. Find departments where average salary is greater than ₹50,000
SELECT Department, AVG(Salary) AS Average_Salary
FROM Employees
GROUP BY Department
HAVING AVG(Salary) > 50000;

-- 10. Find the department with highest total salary expenditure
SELECT Department, SUM(Salary) AS Total_Salary
FROM Employees
GROUP BY Department
ORDER BY Total_Salary DESC
LIMIT 1;