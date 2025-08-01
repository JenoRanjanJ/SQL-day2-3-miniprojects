SHOW DATABASES;
CREATE DATABASE IF NOT EXISTS school_enrollment_db;
USE school_enrollment_db;

CREATE TABLE subject_enrollments (
  enroll_id INT PRIMARY KEY,
  student_name VARCHAR(100),
  subject VARCHAR(50),
  grade INT,
  status VARCHAR(50)
);

INSERT INTO subject_enrollments (enroll_id, student_name, subject, grade, status) VALUES
(1, 'Ananya Roy', 'Math', 85, 'Active'),
(2, 'Rahul Sen', 'English', 90, 'Active'),
(3, 'Kiran Das', 'Science', 75, NULL),
(4, 'Divya Iyer', 'Math', 78, 'Inactive'),
(5, 'Sathish Kumar', 'English', 82, NULL),
(6, 'Priya Nair', 'History', 88, 'Active');

SELECT * FROM subject_enrollments WHERE (subject = 'Math' OR subject = 'English') AND grade >= 80;

SELECT * FROM subject_enrollments WHERE student_name LIKE '%an%';

SELECT * FROM subject_enrollments WHERE status IS NULL;

SELECT DISTINCT subject FROM subject_enrollments;

SELECT * FROM subject_enrollments ORDER BY grade DESC;