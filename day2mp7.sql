SHOW databases;
CREATE DATABASE IF NOT EXISTS feedback_db;
USE feedback_db;

CREATE TABLE feedback (
  feedback_id INT PRIMARY KEY,
  customer_name VARCHAR(100),
  rating INT,
  comment TEXT,
  product VARCHAR(100),
  submitted_date DATE
);

INSERT INTO feedback (feedback_id, customer_name, rating, comment, product, submitted_date) VALUES
(1, 'Aarav Mehta', 5, 'Excellent performance', 'Smartphone', CURDATE() - INTERVAL 5 DAY),
(2, 'Sneha Rao', 4, 'Battery drains slow', 'Smartphone', CURDATE() - INTERVAL 10 DAY),
(3, 'Karan Patel', 3, 'Not satisfied', 'Laptop', CURDATE() - INTERVAL 35 DAY),
(4, 'Nisha Sharma', 2, 'Very slow interface', 'Tablet', CURDATE() - INTERVAL 20 DAY),
(5, 'Ravi Jain', 5, 'Great value for money', 'Smartphone', CURDATE() - INTERVAL 3 DAY),
(6, 'Priya Das', 4, NULL, 'Headphones', CURDATE() - INTERVAL 8 DAY),
(7, 'Manoj Verma', 4, 'Interface is a bit slow', 'Smartphone', CURDATE() - INTERVAL 15 DAY),
(8, 'Meera Iyer', 5, 'Fast and responsive', 'Laptop', CURDATE() - INTERVAL 25 DAY),
(9, 'Sahil Singh', 1, 'Very slow performance', 'Smartphone', CURDATE() - INTERVAL 7 DAY),
(10, 'Anjali Joshi', 3, NULL, 'Tablet', CURDATE() - INTERVAL 12 DAY);

SELECT customer_name, rating, comment FROM feedback WHERE rating >= 4 AND product = 'Smartphone';

SELECT * FROM feedback WHERE comment LIKE '%slow%';

SELECT * FROM feedback WHERE submitted_date BETWEEN CURDATE() - INTERVAL 30 DAY AND CURDATE();

SELECT * FROM feedback WHERE comment IS NULL;

SELECT DISTINCT product FROM feedback;

SELECT * FROM feedback ORDER BY rating DESC, submitted_date DESC;
