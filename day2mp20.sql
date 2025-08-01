SHOW DATABASES;
CREATE DATABASE IF NOT EXISTS retail_sales_db;
USE retail_sales_db;

CREATE TABLE sales (
  sale_id INT PRIMARY KEY,
  item_name VARCHAR(100),
  category VARCHAR(50),
  price DECIMAL(10,2),
  quantity INT,
  sale_date DATE
);

INSERT INTO sales (sale_id, item_name, category, price, quantity, sale_date) VALUES
(1, 'iPhone 13 Pro', 'Electronics', 89000, 1, '2024-07-01'),
(2, 'MacBook Pro', 'Electronics', 145000, 2, '2024-07-15'),
(3, 'Galaxy Tab', 'Electronics', 34000, 3, '2024-07-12'),
(4, 'AirPods Pro', 'Accessories', 18000, 2, '2024-07-10'),
(5, 'Pro Blender', 'Kitchen', 850, NULL, '2024-07-18'),
(6, 'Running Shoes', 'Footwear', 2500, 2, '2024-07-16');

SELECT * FROM sales WHERE price > 500 AND quantity >= 2;

SELECT * FROM sales WHERE item_name LIKE '%Pro%';

SELECT * FROM sales WHERE quantity IS NULL;

SELECT DISTINCT category FROM sales;

SELECT * FROM sales ORDER BY sale_date DESC, price DESC;
