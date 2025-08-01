SHOW DATABASES;
CREATE DATABASE IF NOT EXISTS loan_tracker_db;
USE loan_tracker_db;

CREATE TABLE loans (
  loan_id INT PRIMARY KEY,
  applicant_name VARCHAR(100),
  amount INT,
  loan_type VARCHAR(50),
  status VARCHAR(50),
  approval_date DATE
);

INSERT INTO loans (loan_id, applicant_name, amount, loan_type, status, approval_date) VALUES
(1, 'Arun Raj', 75000, 'Home', 'Approved', '2024-04-10'),
(2, 'Divya Kumar', 150000, 'Education', 'Pending', NULL),
(3, 'Manoj Singh', 500000, 'Personal', 'Rejected', '2024-05-01'),
(4, 'Priya Nair', 95000, 'Education', 'Approved', '2024-03-20'),
(5, 'Sanjay Mehra', 200000, 'Home', 'Pending', NULL),
(6, 'Kavitha Reddy', 45000, 'Auto', 'Approved', '2024-06-10');

SELECT * FROM loans WHERE amount BETWEEN 50000 AND 200000;

SELECT * FROM loans WHERE loan_type IN ('Home', 'Education');

SELECT * FROM loans WHERE approval_date IS NULL;

SELECT applicant_name, amount, status FROM loans;

SELECT * FROM loans ORDER BY amount DESC;
