SHOW DATABASES;
CREATE DATABASE elearning_db;
USE elearning_db;

CREATE TABLE users (
  user_id INT PRIMARY KEY,
  user_name VARCHAR(100)
);

CREATE TABLE instructors (
  instructor_id INT PRIMARY KEY,
  instructor_name VARCHAR(100)
);

CREATE TABLE courses (
  course_id INT PRIMARY KEY,
  course_name VARCHAR(100),
  instructor_id INT,
  FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
);

CREATE TABLE enrollments (
  enrollment_id INT PRIMARY KEY,
  user_id INT,
  course_id INT,
  completion_rate DECIMAL(5,2),
  FOREIGN KEY (user_id) REFERENCES users(user_id),
  FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

SELECT course_id, COUNT(*) AS total_enrollments
FROM enrollments
GROUP BY course_id;

SELECT c.instructor_id, AVG(e.completion_rate) AS avg_completion
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.instructor_id;

SELECT course_id, COUNT(*) AS completions
FROM enrollments
WHERE completion_rate = 100
GROUP BY course_id
HAVING COUNT(*) > 20;

SELECT u.user_id, u.user_name, c.course_name
FROM users u
JOIN enrollments e ON u.user_id = e.user_id
JOIN courses c ON e.course_id = c.course_id;

SELECT c.course_id, c.course_name
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
WHERE e.enrollment_id IS NULL;

SELECT u1.user_id AS user1_id, u1.user_name AS user1_name,
       u2.user_id AS user2_id, u2.user_name AS user2_name,
       e1.course_id
FROM enrollments e1
JOIN enrollments e2 ON e1.course_id = e2.course_id AND e1.user_id < e2.user_id AND e1.completion_rate = 100 AND e2.completion_rate = 100
JOIN users u1 ON e1.user_id = u1.user_id
JOIN users u2 ON e2.user_id = u2.user_id;
