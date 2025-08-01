SHOW DATABASES;
CREATE DATABASE IF NOT EXISTS order_management_db;
USE order_management_db;

CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  customer_name VARCHAR(100),
  total DECIMAL(10,2),
  order_date DATE,
  status VARCHAR(50),
  address VARCHAR(200)
);

INSERT INTO orders (order_id, customer_name, total, order_date, status, address) VALUES
(1, 'Ravi Kumar', 1500.00, CURDATE() - INTERVAL 2 DAY, 'Shipped', '123 Street A'),
(2, 'Riya Sen', 3000.00, CURDATE() - INTERVAL 5 DAY, 'Pending', '456 Street B'),
(3, 'Anita Das', 1200.00, CURDATE() - INTERVAL 10 DAY, NULL, '789 Street C'),
(4, 'Ramesh Babu', 2000.00, CURDATE() - INTERVAL 1 DAY, 'Delivered', '123 Street A'),
(5, 'Meena Paul', 1800.00, CURDATE() - INTERVAL 3 DAY, NULL, '999 Street D'),
(6, 'Rajiv Rao', 2200.00, CURDATE() - INTERVAL 6 DAY, 'Processing', '456 Street B');

SELECT * FROM orders WHERE order_date >= CURDATE() - INTERVAL 7 DAY;

SELECT * FROM orders WHERE customer_name LIKE 'R%';

SELECT * FROM orders WHERE status IS NULL;

SELECT DISTINCT address FROM orders;

SELECT * FROM orders ORDER BY order_date DESC, total DESC;

