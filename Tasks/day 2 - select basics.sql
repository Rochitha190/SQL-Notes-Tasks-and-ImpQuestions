-- Day 2: SELECT basics
-- Learn: SELECT, WHERE, ORDER BY, LIMIT, DISTINCT, LIKE, IN, BETWEEN, IS NULL, aliases, COALESCE.
-- Practical:
-- Create an employees table with at least 20 sample records containing:
-- Employee ID
-- Employee Name
-- Department
-- Salary
-- City
-- Joining Date
-- Manager ID
-- Complete these activities:
-- 1. Retrieve all employee records.
-- 2. Display selected columns with meaningful aliases.
-- 3. Filter employees earning above ₹40,000.
-- 4. Find the top five highest-paid employees.
-- 5. Identify unique departments and cities.
-- 6. Find employees whose names start with 'S'.
-- 7. Filter employees belonging to multiple departments using IN.
-- 8. Identify employees with salaries between ₹30,000 and ₹70,000.
-- 9. Find employees with missing manager IDs using IS NULL.
-- 10. Replace missing city values with 'Unknown' using COALESCE().
-- 11. Sort employees by joining date.
-- 12. Prepare a report showing employee name, department, salary, and city.

create database Day2;
use Day2;

create table employees(
employee_id int primary key,
employee_name varchar(50),
department varchar(30),
salary decimal(10,2),
city varchar(30),
joining_date date,
manager_id int);

INSERT INTO employees VALUES
(101, 'Suresh', 'IT', 65000.67, 'Bengaluru', '2022-01-15', 201),
(102, 'Priya', 'HR', 45000.81, 'Mysuru', '2021-03-10', 202),
(103, 'Rahul', 'Finance', 55000, 'Bengaluru', '2020-06-20', 203),
(104, 'Sneha', 'IT', 72000.90, 'Chennai', '2019-08-12', 201),
(105, 'Amit', 'Sales', 38000, 'Mysuru', '2023-02-18', 204),
(106, 'Kavya', 'HR', 42000, 'Hyderabad', '2022-07-25', 202),
(107, 'Sanjay', 'Finance', 68000.34, 'Pune', '2018-11-05', 203),
(108, 'Divya', 'IT', 50000, 'Bengaluru', '2021-09-14', 201),
(109, 'Arjun', 'Sales', 3000.550, 'Chennai', '2024-01-10', 204),
(110, 'Swathi', 'Marketing', 75000, 'Mysuru', '2019-04-22', 205),
(111, 'Manoj', 'Finance', 62000, 'Hyderabad', '2020-12-01', 203),
(112, 'Snehal', 'IT', 48000.44, NULL, '2023-05-16', 201),
(113, 'Ramesh', 'Sales', 35000, 'Bengaluru', '2022-10-08', NULL),
(114, 'Shilpa', 'HR', 58000, 'Pune', '2020-02-28', 202),
(115, 'Kiran', 'Marketing', 80000, 'Chennai', '2017-06-15', 205),
(116, 'Sanjana', 'IT', 90000.56, 'Hyderabad', '2018-03-19', 201),
(117, 'Vijay', 'Sales', 47000.24, NULL, '2021-12-11', 204),
(118, 'Neha', 'Finance', 40000, 'Mysuru', '2023-08-21', NULL),
(119, 'Sandeep', 'Marketing', 69000, 'Bengaluru', '2019-10-30', 205),
(120, 'Pooja', 'HR', 32000, 'Chennai', '2024-04-05', 202),
(121, 'Suraj', 'IT', 56000, 'Pune', '2022-05-12', 201),
(122, 'Ananya', 'Finance', 71000, 'Hyderabad', '2020-07-17', 203),
(123, 'Siddharth', 'Sales', 43000.67, 'Mysuru', '2023-11-09', 204),
(124, 'Meena', 'Marketing', 52000, 'Bengaluru', '2021-01-25', 205),
(125, 'Sowmya', 'HR', 39000, 'Pune', '2024-06-14', NULL);

-- 1. Retrieve all employee records.
 select * from employees;
 
-- 2. display selected columns with meaningful aliases.
select employee_id as ID,
	employee_name as Name,
	department as Dept,
    salary as Monthly_Salary
    from employees;

-- 3. Filter employees earning above ₹40,000.
select * from employees
where salary > 40000;

-- 4. Find the top five highest-paid employees.
select * from employees
order by salary desc
limit 5;
    
-- 5. Identify unique departments and cities.
select distinct department
from employees;
select distinct city
from employees;
 
-- 6. Find employees whose names start with 'S'.
select * from employees
where employee_name like "s%";
 
-- 7. Filter employees belonging to multiple departments using IN.
select * from employees
where department in ('it','sales','hr');
 
-- 8. Identify employees with salaries between ₹30,000 and ₹70,000.
select * from employees
where salary between 30000 and 70000;
 
-- 9. Find employees with missing manager IDs.
select * from employees
where manager_id is null;
 
-- 10. Replace missing city values with 'Unknown' using COALESCE().
select employee_name, department,
coalesce(city,'unkonwn') as city
from employees;

-- 11. Sort employees by joining date.
-- Oldest joining date first:
select * from employees
order by joining_date asc; 
-- Newest joining date first:
select * from employees 
order by joining_date desc;

-- 12. Prepare an employee report showing employee name, department, salary and city.
select employee_name as EMPLOYEE_NAME,
department as DEPARTMENT,
salary as MONTHLY_SALARY,
coalesce(city, 'unknown') as CITY
from employees
order by city;