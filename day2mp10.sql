SHOW databases;
CREATE DATABASE IF NOT EXISTS vehicle_service_db;
USE vehicle_service_db;

CREATE TABLE services (
  service_id INT PRIMARY KEY,
  vehicle_no VARCHAR(20),
  service_type VARCHAR(50),
  cost DECIMAL(10,2),
  service_date DATE,
  technician VARCHAR(100)
);

INSERT INTO services (service_id, vehicle_no, service_type, cost, service_date, technician) VALUES
(1, 'KA01AB1239', 'Oil Change', 1200.00, CURDATE() - INTERVAL 5 DAY, 'John'),
(2, 'MH12CD4567', 'Brake Repair', 2200.00, CURDATE() - INTERVAL 10 DAY, 'Ravi'),
(3, 'DL05EF7899', 'Tire Rotation', 800.00, CURDATE() - INTERVAL 20 DAY, NULL),
(4, 'KA01AB2345', 'Battery Replacement', 1500.00, CURDATE() - INTERVAL 35 DAY, 'Sameer'),
(5, 'TN10GH9999', 'Engine Service', 1800.00, CURDATE() - INTERVAL 15 DAY, 'Kiran'),
(6, 'KL22IJ0001', 'General Service', 450.00, CURDATE() - INTERVAL 3 DAY, NULL);

SELECT vehicle_no, service_type, cost FROM services WHERE service_date >= CURDATE() - INTERVAL 30 DAY;

SELECT * FROM services WHERE vehicle_no LIKE '%9';

SELECT * FROM services WHERE cost BETWEEN 500 AND 2000;

SELECT * FROM services WHERE technician IS NULL;

SELECT DISTINCT service_type FROM services;

SELECT * FROM services ORDER BY service_date DESC, cost ASC;
