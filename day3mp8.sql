SHOW DATABASES;
CREATE DATABASE food_delivery_db;
USE food_delivery_db;

CREATE TABLE restaurants (
  restaurant_id INT PRIMARY KEY,
  restaurant_name VARCHAR(100),
  location VARCHAR(100)
);

CREATE TABLE delivery_agents (
  agent_id INT PRIMARY KEY,
  agent_name VARCHAR(100)
);

CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  restaurant_id INT,
  agent_id INT,
  order_date DATE,
  FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id),
  FOREIGN KEY (agent_id) REFERENCES delivery_agents(agent_id)
);

CREATE TABLE order_items (
  item_id INT PRIMARY KEY,
  order_id INT,
  item_name VARCHAR(100),
  price DECIMAL(10,2),
  quantity INT,
  FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

SELECT restaurant_id, COUNT(*) AS total_orders
FROM orders
GROUP BY restaurant_id;

SELECT o.agent_id, SUM(oi.price * oi.quantity) AS total_value
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.agent_id;

SELECT o.restaurant_id, SUM(oi.price * oi.quantity) AS total_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.restaurant_id
HAVING SUM(oi.price * oi.quantity) > 50000;

SELECT r.restaurant_id, r.restaurant_name, o.order_id
FROM restaurants r
INNER JOIN orders o ON r.restaurant_id = o.restaurant_id;

SELECT d.agent_id, d.agent_name, o.order_id
FROM delivery_agents d
LEFT JOIN orders o ON d.agent_id = o.agent_id;

SELECT r1.restaurant_id AS restaurant1_id, r1.restaurant_name AS restaurant1_name,
       r2.restaurant_id AS restaurant2_id, r2.restaurant_name AS restaurant2_name,
       r1.location
FROM restaurants r1
JOIN restaurants r2 ON r1.location = r2.location AND r1.restaurant_id < r2.restaurant_id;
