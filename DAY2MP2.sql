SHOW databases;
CREATE DATABASE IF NOT EXISTS product_inventory;
USE product_inventory;

CREATE TABLE products (
  product_id INT PRIMARY KEY,
  name VARCHAR(100),
  category VARCHAR(50),
  price DECIMAL(10,2),
  stock INT,
  supplier VARCHAR(100),
  description TEXT
);

INSERT INTO products (product_id, name, category, price, stock, supplier, description) VALUES
(1, 'Smartphone X', 'Electronics', 899.99, 50, 'TechCorp', 'Latest model with advanced features'),
(2, 'Office Chair', 'Furniture', 250.00, 20, 'FurniPro', 'Ergonomic and adjustable'),
(3, 'Laptop Pro', 'Electronics', 1500.00, 15, 'TechCorp', 'High performance laptop'),
(4, 'Wireless Mouse', 'Accessories', 45.00, 200, 'ClickIt', 'Comfortable and long battery'),
(5, 'Gaming Phone Z', 'Electronics', 999.99, 5, 'GameTech', 'Built for high performance gaming'),
(6, 'Dining Table', 'Furniture', 750.00, 0, 'WoodWorks', NULL),
(7, 'Smartphone Y', 'Electronics', 650.00, 10, 'TechCorp', ''),
(8, 'Luxury Sofa', 'Furniture', 5200.00, 2, 'FurniPro', 'Premium leather finish'),
(9, 'Bluetooth Headphones', 'Accessories', 120.00, 75, 'SoundMax', 'Noise-cancelling feature'),
(10, 'Phone Case', 'Accessories', 99.00, 120, 'ProtectPlus', 'Shockproof and stylish');

SELECT name, category, price FROM products WHERE price BETWEEN 100 AND 1000;

SELECT name, category, price FROM products WHERE name LIKE '%phone%';

SELECT * FROM products WHERE description IS NULL;

SELECT DISTINCT supplier FROM products;

SELECT * FROM products WHERE stock = 0 OR price > 5000;

SELECT * FROM products ORDER BY category, price DESC;
