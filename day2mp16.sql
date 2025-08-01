SHOW DATABASES;
CREATE DATABASE IF NOT EXISTS appointment_db;
USE appointment_db;

CREATE TABLE appointments (
  appointment_id INT PRIMARY KEY,
  patient_name VARCHAR(100),
  doctor_name VARCHAR(100),
  date DATE,
  status VARCHAR(50),
  notes TEXT
);

INSERT INTO appointments (appointment_id, patient_name, doctor_name, date, status, notes) VALUES
(1, 'Rohit Mehra', 'Dr. Nair', '2025-07-28', 'Completed', 'Follow-up in 2 weeks'),
(2, 'Neethu Sharma', 'Dr. Gupta', '2025-07-29', 'Scheduled', NULL),
(3, 'Mohan Das', 'Dr. Reddy', '2025-07-30', 'Cancelled', NULL),
(4, 'Sathvik Rao', 'Dr. Nair', '2025-08-01', 'Scheduled', 'Needs X-ray'),
(5, 'Nithya Menon', 'Dr. Gupta', '2025-08-02', 'Completed', NULL),
(6, 'Rithvik Singh', 'Dr. Reddy', '2025-08-03', 'Scheduled', 'Annual checkup');

SELECT * FROM appointments WHERE date BETWEEN '2025-07-28' AND '2025-08-03';

SELECT * FROM appointments WHERE patient_name LIKE '%th%';

SELECT doctor_name, date, status FROM appointments;

SELECT * FROM appointments WHERE notes IS NULL;

SELECT DISTINCT doctor_name FROM appointments;

SELECT * FROM appointments ORDER BY date DESC;
