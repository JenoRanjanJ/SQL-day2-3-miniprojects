SHOW databases;
CREATE DATABASE IF NOT EXISTS gym_membership_db;
USE gym_membership_db;

CREATE TABLE members (
  member_id INT PRIMARY KEY,
  name VARCHAR(100),
  age INT,
  plan_type VARCHAR(50),
  start_date DATE,
  status VARCHAR(50)
);


INSERT INTO members (member_id, name, age, plan_type, start_date, status) VALUES
(1, 'Samson Raj', 25, 'Gold', '2024-01-10', 'Active'),
(2, 'Sneha Kumar', 30, 'Silver', '2024-02-12', 'Active'),
(3, 'David Paul', 45, 'Platinum', '2023-12-01', 'Inactive'),
(4, 'Sandra Devi', 22, 'Gold', '2024-03-15', NULL),
(5, 'Steve Antony', 38, 'Bronze', '2024-05-05', 'Active'),
(6, 'Ravi Kumar', 29, 'Silver', '2024-06-01', NULL);

SELECT name, age, plan_type FROM members WHERE status = 'Active' AND age BETWEEN 20 AND 40;

SELECT DISTINCT plan_type FROM members;

SELECT * FROM members WHERE name LIKE 'S%';

SELECT * FROM members WHERE status IS NULL;

SELECT * FROM members ORDER BY age ASC, name ASC;
