CREATE DATABASE EmployeeDB;
USE EmployeeDB;

CREATE TABLE Employee (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

INSERT INTO Employee (employee_id, employee_name, department, salary) VALUES
(1, 'Aarav Sharma', 'Engineering', 55000.00),
(2, 'Priya Verma', 'HR', 28000.00),
(3, 'Rohan Das', 'Finance', 42000.00),
(4, 'Neha Gupta', 'Marketing', 25000.00),
(5, 'Vikram Nair', 'Engineering', 62000.00);

SELECT * FROM Employee;

SELECT * FROM Employee
WHERE salary > 30000;

UPDATE Employee
SET salary = 34000.00
WHERE employee_id = 2;

SELECT * FROM Employee;

DELETE FROM Employee
WHERE employee_id = 4;



CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    location VARCHAR(50)
);

INSERT INTO Department (dept_id, department_name, location) VALUES
(1, 'Engineering', 'Bengaluru'),
(2, 'HR', 'Mumbai'),
(3, 'Finance', 'Delhi'),
(4, 'Marketing', 'Pune');

SELECT e.employee_id, e.employee_name, e.department, d.location, e.salary
FROM Employee e
INNER JOIN Department d ON e.department = d.department_name;


SELECT employee_id, employee_name, department, salary
FROM Employee
WHERE salary > (SELECT AVG(salary) FROM Employee);