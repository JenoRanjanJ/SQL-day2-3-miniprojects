SHOW databases;
CREATE DATABASE IF NOT EXISTS hotel_registry_db;
USE hotel_registry_db;

CREATE TABLE guests (
  guest_id INT PRIMARY KEY,
  name VARCHAR(100),
  room_type VARCHAR(50),
  check_in DATE,
  check_out DATE,
  payment_status VARCHAR(20)
);

INSERT INTO guests (guest_id, name, room_type, check_in, check_out, payment_status) VALUES
(1, 'Kiran Rao', 'Deluxe', '2025-07-01', '2025-07-05', 'Paid'),
(2, 'John Smith', 'Suite', '2025-06-20', '2025-06-25', NULL),
(3, 'Karen Thomas', 'Standard', '2025-07-10', '2025-07-15', 'Paid'),
(4, 'Kavya Sharma', 'Deluxe', '2025-07-02', '2025-07-06', NULL),
(5, 'Mohan Das', 'Suite', '2025-07-08', '2025-07-12', 'Paid'),
(6, 'Kartik Iyer', 'Standard', '2025-06-15', '2025-06-18', NULL),
(7, 'Anita Joseph', 'Deluxe', '2025-07-03', '2025-07-04', 'Pending'),
(8, 'Kenny Paul', 'Executive', '2025-07-01', '2025-07-07', NULL);

SELECT name, room_type, check_in FROM guests WHERE check_in BETWEEN '2025-07-01' AND '2025-07-10';

SELECT * FROM guests WHERE payment_status IS NULL;

SELECT * FROM guests WHERE name LIKE 'K%';

SELECT DISTINCT room_type FROM guests;

SELECT * FROM guests ORDER BY check_out DESC, name ASC;
