-- TASK FOR DDL AND DML
CREATE DATABASE company;

CREATE TABLE employee (
employee_id INT,
first_name VARCHAR(50),
last_name VARCHAR(50),
department VARCHAR(50),
salary DECIMAL(10, 2));

INSERT INTO employee VALUES 
(101,"Alice", "Brown", "HR", 50000),
(102,"Bob", "Johnson", "IT", 65000),
(103,"Clara", "Wilson", "Marketing", 55000);

UPDATE employee SET
salary = 70000 WHERE employee_id = 102;

DELETE FROM employee 
WHERE employee_id = 101;

SELECT * FROM employee;