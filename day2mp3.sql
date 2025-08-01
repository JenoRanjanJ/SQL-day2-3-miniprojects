SHOW databases;
CREATE DATABASE IF NOT EXISTS employee_directory;
USE employee_directory;

CREATE TABLE employees (
  emp_id INT PRIMARY KEY,
  name VARCHAR(100),
  department VARCHAR(50),
  salary DECIMAL(10,2),
  email VARCHAR(100),
  hire_date DATE,
  manager_id INT
);

INSERT INTO employees (emp_id, name, department, salary, email, hire_date, manager_id) VALUES
(1, 'John Smith', 'Sales', 60000, 'john.smith@example.com', '2020-05-10', 5),
(2, 'Emily Johnson', 'Marketing', 55000, 'emily.j@example.com', '2021-01-15', 6),
(3, 'Michael Brown', 'IT', 72000, 'michael.b@example.com', '2019-03-23', NULL),
(4, 'Sarah Wilson', 'HR', 48000, 'sarah.w@example.com', '2022-07-01', 7),
(5, 'William Anderson', 'Sales', 51000, 'william.a@example.com', '2018-09-12', NULL),
(6, 'Emma Clark', 'Marketing', 82000, 'emma.c@example.com', '2020-11-30', NULL),
(7, 'Daniel Morgan', 'HR', 46000, 'daniel.m@example.com', '2017-02-18', 4),
(8, 'Susan Bryan', 'IT', 90000, 'susan.b@example.com', '2021-10-05', 3),
(9, 'Ryan Logan', 'Sales', 39000, 'ryan.l@example.com', '2022-02-01', 1),
(10, 'Megan Duran', 'Marketing', 73000, 'megan.d@example.com', '2019-12-20', 6);

SELECT name, salary, department FROM employees WHERE salary > 50000 AND department IN ('Sales', 'Marketing');

SELECT DISTINCT department FROM employees;

SELECT * FROM employees WHERE name LIKE '%an';

SELECT * FROM employees WHERE manager_id IS NULL;

SELECT * FROM employees WHERE salary BETWEEN 40000 AND 80000;

SELECT * FROM employees ORDER BY department ASC, salary DESC;
