SHOW databases;
CREATE DATABASE IF NOT EXISTS bus_route_db;
USE bus_route_db;

CREATE TABLE routes (
  route_id INT PRIMARY KEY,
  bus_no VARCHAR(20),
  origin VARCHAR(100),
  destination VARCHAR(100),
  departure TIME,
  arrival TIME,
  status VARCHAR(50)
);

INSERT INTO routes (route_id, bus_no, origin, destination, departure, arrival, status) VALUES
(1, 'TN01AB1234', 'Coimbatore', 'Madurai', '06:30:00', '10:30:00', 'On Time'),
(2, 'TN01AB5678', 'Chennai', 'Nagapattinam', '09:00:00', '14:00:00', 'Delayed'),
(3, 'TN01AC1111', 'Coimbatore', 'Salem', '08:00:00', '11:00:00', NULL),
(4, 'TN01AD2222', 'Coimbatore', 'Tiruchirappalli', '07:00:00', '11:00:00', 'Cancelled'),
(5, 'TN01AE3333', 'Erode', 'Thanjavur', '05:30:00', '10:30:00', 'On Time'),
(6, 'TN01AF4444', 'Coimbatore', 'Madurai', '04:45:00', '09:15:00', NULL);

SELECT bus_no, departure, arrival FROM routes WHERE origin = 'Coimbatore' AND destination = 'Madurai';

SELECT * FROM routes WHERE destination LIKE '%pur';

SELECT * FROM routes WHERE origin IN ('Coimbatore', 'Chennai', 'Erode');

SELECT * FROM routes WHERE status IS NULL;

SELECT * FROM routes ORDER BY departure ASC;
