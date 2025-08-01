SHOW databases;
CREATE DATABASE IF NOT EXISTS course_catalog;
USE course_catalog;

CREATE TABLE courses (
  course_id INT PRIMARY KEY,
  title VARCHAR(200),
  category VARCHAR(100),
  duration INT,
  price DECIMAL(10,2),
  instructor VARCHAR(100),
  status VARCHAR(50)
);

INSERT INTO courses (course_id, title, category, duration, price, instructor, status) VALUES
(1, 'Data Science Basics', 'Tech', 30, 799.00, 'Dr. Ahuja', 'Active'),
(2, 'Business Analytics', 'Business', 45, 950.00, 'Mr. Verma', 'Active'),
(3, 'Creative Writing', 'Arts', 25, 1200.00, 'Ms. Roy', 'Inactive'),
(4, 'Data Structures', 'Tech', 40, 999.00, 'Mrs. Gupta', 'Active'),
(5, 'Marketing 101', 'Business', 35, 1050.00, 'Mr. Khan', 'Active'),
(6, 'Photography Mastery', 'Arts', 20, 850.00, NULL, 'Active'),
(7, 'Data Visualization', 'Tech', 50, 999.00, 'Dr. Rao', 'Inactive'),
(8, 'Startup Strategies', 'Business', 60, 999.00, 'Ms. Sharma', 'Active'),
(9, 'AI for Everyone', 'Tech', 28, 700.00, 'Dr. Bansal', 'Active'),
(10, 'Graphic Design Basics', 'Design', 33, 890.00, NULL, 'Inactive');

SELECT title, category, price FROM courses WHERE status = 'Active' AND price < 1000;

SELECT DISTINCT instructor FROM courses;

SELECT * FROM courses WHERE title LIKE 'Data%';

SELECT * FROM courses WHERE category IN ('Tech', 'Business');

SELECT * FROM courses WHERE instructor IS NULL;

SELECT * FROM courses ORDER BY price DESC, duration ASC;
