SHOW DATABASES;
CREATE DATABASE marketplace_db;
USE marketplace_db;

CREATE TABLE sellers (
  seller_id INT PRIMARY KEY,
  seller_name VARCHAR(100),
  city VARCHAR(100)
);

CREATE TABLE buyers (
  buyer_id INT PRIMARY KEY,
  buyer_name VARCHAR(100)
);

CREATE TABLE products (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(100),
  price DECIMAL(10,2),
  seller_id INT,
  FOREIGN KEY (seller_id) REFERENCES sellers(seller_id)
);

CREATE TABLE purchases (
  purchase_id INT PRIMARY KEY,
  product_id INT,
  buyer_id INT,
  quantity INT,
  purchase_date DATE,
  FOREIGN KEY (product_id) REFERENCES products(product_id),
  FOREIGN KEY (buyer_id) REFERENCES buyers(buyer_id)
);

SELECT p.seller_id, SUM(pr.price * pu.quantity) AS total_revenue
FROM products pr
JOIN purchases pu ON pr.product_id = pu.product_id
JOIN sellers p ON pr.seller_id = p.seller_id
GROUP BY p.seller_id;

SELECT pr.product_id, pr.product_name, COUNT(*) AS total_purchases
FROM products pr
JOIN purchases pu ON pr.product_id = pu.product_id
GROUP BY pr.product_id, pr.product_name
ORDER BY total_purchases DESC;

SELECT p.seller_id, SUM(pr.price * pu.quantity) AS total_revenue
FROM products pr
JOIN purchases pu ON pr.product_id = pu.product_id
JOIN sellers p ON pr.seller_id = p.seller_id
GROUP BY p.seller_id
HAVING SUM(pr.price * pu.quantity) > 100000;

SELECT pu.purchase_id, pr.product_name, s.seller_name
FROM purchases pu
INNER JOIN products pr ON pu.product_id = pr.product_id
INNER JOIN sellers s ON pr.seller_id = s.seller_id;

SELECT s.seller_id, s.seller_name, p.product_id
FROM sellers s
LEFT JOIN products p ON s.seller_id = p.seller_id;

SELECT s1.seller_id AS seller1_id, s1.seller_name AS seller1_name,
       s2.seller_id AS seller2_id, s2.seller_name AS seller2_name,
       s1.city
FROM sellers s1
JOIN sellers s2 ON s1.city = s2.city AND s1.seller_id < s2.seller_id;
