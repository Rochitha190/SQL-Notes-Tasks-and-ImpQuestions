create database day10;
use day10;

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    city VARCHAR(50)
);
INSERT INTO Employees
(employee_id, employee_name, department, salary, city)
VALUES
(101, 'Arun', 'IT', 45000, 'Bangalore'),
(102, 'Balu', 'HR', 35000, 'Chennai'),
(103, 'Kiran', 'IT', 55000, 'Bangalore'),
(104, 'Divya', 'Finance', 50000, 'Hyderabad'),
(105, 'Priya', 'HR', 40000, 'Chennai'),
(106, 'Rahul', 'IT', 60000, 'Bangalore'),
(107, 'Sneha', 'Finance', 48000, 'Mumbai');
SELECT * FROM Employees;

-- Practical 1: Use ALTER TABLE to add an email column (DDL – ALTER TABLE)
ALTER TABLE Employees
ADD email VARCHAR(100);
-- Check the table structure:
DESCRIBE Employees;

-- Practical 2: Update the salary of employee ID 103 to ₹65,000 (DML – UPDATE)
UPDATE Employees
SET salary = 65000
WHERE employee_id = 103;
-- Check the updated record:
SELECT * FROM Employees
WHERE employee_id = 103;

-- Practical 3: Increase the salary of all IT employees by 10% (DML – UPDATE with calculation)
-- Temporarily disable Safe Update Mode:
SET SQL_SAFE_UPDATES = 0;
-- now can execute the this query:
UPDATE Employees
SET salary = salary * 1.10
WHERE department = 'IT';
-- Check the IT employees:
SELECT employee_id, employee_name,
	   department, salary
FROM Employees 
WHERE department = 'IT';
-- After completing the update, enable Safe Update Mode again:
SET SQL_SAFE_UPDATES = 1;

-- Practical 4: Delete employees belonging to the HR department (DML – DELETE)
 DELETE FROM Employees
 WHERE department = 'HR';
 -- Check the remaining records:
 SELECT * FROM Employees;
 
 -- Practical 5: Create a temporary table and practise TRUNCATE and DROP
 -- TRUNCATE:
 CREATE TEMPORARY TABLE Temp_Employees (
    employee_id INT,
    employee_name VARCHAR(50),
    salary INT
);
INSERT INTO Temp_Employees
VALUES
(201, 'Amit', 30000),
(202, 'Neha', 40000),
(203, 'Ravi', 50000);
SELECT * FROM Temp_Employees;
TRUNCATE TABLE Temp_Employees;
SELECT * FROM Temp_Employees;
-- DROP:
CREATE TEMPORARY TABLE Temp_Records (
    id INT,
    name VARCHAR(50)
);
INSERT INTO Temp_Records
VALUES
(1, 'Arun'),
(2, 'Kiran');
DROP TEMPORARY TABLE Temp_Records;
-- Check whether the table exists:
SHOW TABLES LIKE 'Temp_Records';

-- Practical 6: Create an index on the department column
CREATE INDEX idx_department
ON Employees(department);
-- Now retrieve employees from the IT department:
SHOW INDEX FROM Employees;
SELECT *
FROM Employees
WHERE department = 'IT';
-- You can also examine the query execution plan:
EXPLAIN
SELECT *
FROM Employees
WHERE department = 'IT';
-- An index helps MySQL locate matching records more efficiently without necessarily 
-- scanning every row in the table.
-- For example:
-- Without an index, MySQL may scan the entire Employees table to find IT employees.
-- With an index, MySQL can use the index to locate matching department values more efficiently.
-- Remember: Indexes are especially useful for large tables and frequently filtered columns. 
-- For a very small table, MySQL might still choose a full table scan.

-- Practical 7: Create a View displaying employee ID, name and department
CREATE VIEW Employee_View AS
SELECT
    employee_id,
    employee_name,
    department
FROM Employees;
-- Display the view:
SELECT * FROM Employee_View;
-- A VIEW is a virtual table based on an SQL query.
-- It displays selected columns from an existing table.
-- Here, the salary and city columns are excluded.
-- To see the view definition:
SHOW CREATE VIEW Employee_View;
-- To delete the view:
DROP VIEW Employee_view;

-- Practical 8: Create a stored procedure to retrieve employee details based on department
DELIMITER //
CREATE PROCEDURE GetEmployeesByDepartment(
    IN dept_name VARCHAR(50)
)
BEGIN
    SELECT *
    FROM Employees
    WHERE department = dept_name;
END //
DELIMITER ;
-- Call the stored procedure:
CALL GetEmployeesByDepartment('IT');
-- For Finance employees:
CALL GetEmployeesByDepartment('Finance');
-- Explanation:
-- CREATE PROCEDURE creates a stored procedure.
-- IN accepts an input value.
-- dept_name stores the department supplied by the user.
-- CALL executes the stored procedure.
-- DELIMITER // temporarily changes the statement delimiter so MySQL can interpret the procedure body correctly.
-- Why do we use stored procedures?
-- Stored procedures allow us to save SQL logic and execute it whenever required without rewriting the entire query.

-- Practical 9: Write a transaction to update an employee's salary and use COMMIT
-- Let's update Divya's salary by ₹5,000.
-- First, check her current salary:
SELECT * FROM Employees
WHERE employee_name = 'Divya';
-- Now start the transaction:
START TRANSACTION;
UPDATE Employees
SET salary = salary + 5000
WHERE employee_id = 104;
SELECT * FROM Employees
WHERE employee_id = 104;
COMMIT;

-- Practical 10: Update multiple employee records and use ROLLBACK
-- First, check the original salaries:
SELECT employee_id, employee_name, salary
FROM Employees
WHERE employee_id IN (101, 104, 106);
-- Now start the transaction:
START TRANSACTION;
UPDATE Employees
SET salary = salary + 10000
WHERE employee_id = 101;
UPDATE Employees
SET salary = salary + 10000
WHERE employee_id = 104;
UPDATE Employees
SET salary = salary + 10000
WHERE employee_id = 106;
-- Check the temporary updated salaries:
SELECT employee_id, employee_name, salary
FROM Employees
WHERE employee_id IN (101, 104, 106);
-- Now cancel all the above changes:
ROLLBACK;
-- Verify the original salaries:
SELECT employee_id, employee_name, salary
FROM Employees
WHERE employee_id IN (101, 104, 106);
-- ROLLBACK cancels all uncommitted changes made in that transaction.

-- Final verification queries:
-- Check all remaining employees
SELECT * FROM Employees;
-- Check table structure
DESCRIBE Employees;
-- Check indexes
SHOW INDEX FROM Employees;
-- Check created views
SHOW FULL TABLES
WHERE TABLE_TYPE = 'VIEW';
-- Check stored procedures
SHOW PROCEDURE STATUS
WHERE Db = 'day10';