create database day4;
use day4;

CREATE TABLE Departments (
    Department_ID INT PRIMARY KEY,
    Department_Name VARCHAR(50)
);
INSERT INTO Departments (Department_ID, Department_Name)
VALUES
(101, 'HR'),
(102, 'IT'),
(103, 'Finance'),
(104, 'Marketing'),
(105, 'Sales');

CREATE TABLE Employees (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(50),
    Salary DECIMAL(10,2),
    Department_ID INT,
    FOREIGN KEY (Department_ID)
    REFERENCES Departments(Department_ID)
);
INSERT INTO Employees
(Employee_ID, Employee_Name, Salary, Department_ID)
VALUES
(1, 'Rahul', 30000, 101),
(2, 'Priya', 40000, 102),
(3, 'Amit', 35000, 102),
(4, 'Sneha', 45000, 103),
(5, 'Kiran', 28000, NULL),
(6, 'Anjali', 32000, 101);

SELECT * FROM Employees;

SELECT * FROM Departments;

-- 1. Retrieve employees with their department names using INNER JOIN.
SELECT
    Employees.Employee_Name,
    Departments.Department_Name
FROM Employees
INNER JOIN Departments
ON Employees.Department_ID = Departments.Department_ID;

-- 2. Display all employees, including those without departments, using LEFT JOIN.
SELECT
    Employees.Employee_Name,
    Departments.Department_Name
FROM Employees
LEFT JOIN Departments
ON Employees.Department_ID = Departments.Department_ID;

-- 3. Display all departments, including those without employees, using RIGHT JOIN.
SELECT
    Employees.Employee_Name,
    Departments.Department_Name
FROM Employees
RIGHT JOIN Departments
ON Employees.Department_ID = Departments.Department_ID;

-- 4. Retrieve all matching and non-matching records using FULL OUTER JOIN.
SELECT
    Employees.Employee_Name,
    Departments.Department_Name
FROM Employees
LEFT JOIN Departments
ON Employees.Department_ID = Departments.Department_ID
UNION
SELECT
    Employees.Employee_Name,
    Departments.Department_Name
FROM Employees
RIGHT JOIN Departments
ON Employees.Department_ID = Departments.Department_ID;

-- 5. Generate all possible employee and department combinations using CROSS JOIN.
SELECT
    Employees.Employee_Name,
    Departments.Department_Name
FROM Employees
CROSS JOIN Departments;

-- 6. Find employees who are not assigned to any department.
SELECT
    Employee_ID,
    Employee_Name,
    Department_ID
FROM Employees
WHERE Department_ID IS NULL;

-- 7. Find departments that have no employees.
SELECT
    Departments.Department_ID,
    Departments.Department_Name
FROM Departments
LEFT JOIN Employees
ON Departments.Department_ID = Employees.Department_ID
WHERE Employees.Employee_ID IS NULL;

-- 8. Retrieve employees who belong to the IT department.
SELECT
    Employees.Employee_Name,
    Departments.Department_Name
FROM Employees
INNER JOIN Departments
ON Employees.Department_ID = Departments.Department_ID
WHERE Departments.Department_Name = 'IT';

-- 9. Count the number of employees in each department using JOIN and GROUP BY.
SELECT
    Departments.Department_Name,
    COUNT(Employees.Employee_ID) AS Total_Employees
FROM Departments
LEFT JOIN Employees
ON Departments.Department_ID = Employees.Department_ID
GROUP BY Departments.Department_ID, Departments.Department_Name;

-- 10. Display employee name and department name in alphabetical order.
SELECT
    Employees.Employee_Name,
    Departments.Department_Name
FROM Employees
INNER JOIN Departments
ON Employees.Department_ID = Departments.Department_ID
ORDER BY Employees.Employee_Name ASC;