SHOW databases;
CREATE DATABASE IF NOT EXISTS flight_schedule;
USE flight_schedule;

CREATE TABLE flights (
  flight_id INT PRIMARY KEY,
  flight_number VARCHAR(20),
  origin VARCHAR(100),
  destination VARCHAR(100),
  status VARCHAR(50),
  departure_time DATETIME
);

INSERT INTO flights (flight_id, flight_number, origin, destination, status, departure_time) VALUES
(1, '6E101', 'Delhi', 'Chennai', 'On Time', '2025-08-01 08:00:00'),
(2, 'AI204', 'Mumbai', 'Bangalore', 'Delayed', '2025-08-01 11:30:00'),
(3, 'SG503', 'Kolkata', 'Chennai', NULL, '2025-08-01 09:15:00'),
(4, 'AI777', 'Hyderabad', 'Delhi', 'Cancelled', '2025-08-01 07:00:00'),
(5, '6E420', 'Pune', 'Mumbai', 'On Time', '2025-08-01 13:45:00'),
(6, 'UK123', 'Delhi', 'Ahmedabad', 'On Time', '2025-08-01 06:15:00'),
(7, 'IX555', 'Kochi', 'Chennai', 'On Time', '2025-08-01 10:20:00'),
(8, 'AI898', 'Bangalore', 'Mumbai', NULL, '2025-08-01 12:30:00'),
(9, 'AI301', 'Delhi', 'Goa', 'On Time', '2025-08-01 14:00:00'),
(10, 'IX202', 'Indore', 'Lucknow', 'Delayed', '2025-08-01 15:20:00');

SELECT flight_number, origin, destination FROM flights WHERE destination IN ('Chennai', 'Mumbai');

SELECT * FROM flights WHERE flight_number LIKE '%AI';

SELECT * FROM flights WHERE departure_time BETWEEN '2025-08-01 00:00:00' AND '2025-08-01 23:59:59';

SELECT * FROM flights WHERE status IS NULL;

SELECT DISTINCT destination FROM flights;

SELECT * FROM flights ORDER BY departure_time ASC;
