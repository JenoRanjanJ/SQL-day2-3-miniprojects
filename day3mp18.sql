SHOW DATABASES;
CREATE DATABASE real_estate_db;
USE real_estate_db;

CREATE TABLE agents (
  agent_id INT PRIMARY KEY,
  agent_name VARCHAR(100),
  area VARCHAR(100)
);

CREATE TABLE properties (
  property_id INT PRIMARY KEY,
  agent_id INT,
  location VARCHAR(100),
  price DECIMAL(10,2),
  FOREIGN KEY (agent_id) REFERENCES agents(agent_id)
);

CREATE TABLE clients (
  client_id INT PRIMARY KEY,
  client_name VARCHAR(100)
);

CREATE TABLE inquiries (
  inquiry_id INT PRIMARY KEY,
  property_id INT,
  client_id INT,
  inquiry_date DATE,
  FOREIGN KEY (property_id) REFERENCES properties(property_id),
  FOREIGN KEY (client_id) REFERENCES clients(client_id)
);

SELECT agent_id, COUNT(*) AS property_count
FROM properties
GROUP BY agent_id;

SELECT location, AVG(price) AS avg_price
FROM properties
GROUP BY location;

SELECT p.agent_id, COUNT(*) AS inquiry_count
FROM inquiries i
JOIN properties p ON i.property_id = p.property_id
GROUP BY p.agent_id
HAVING COUNT(*) > 20;

SELECT p.property_id, p.location, a.agent_name, i.inquiry_id
FROM properties p
INNER JOIN agents a ON p.agent_id = a.agent_id
INNER JOIN inquiries i ON p.property_id = i.property_id;

SELECT p.property_id, p.location, i.inquiry_id
FROM properties p
LEFT JOIN inquiries i ON p.property_id = i.property_id;

SELECT a1.agent_id AS agent1_id, a1.agent_name AS agent1_name,
       a2.agent_id AS agent2_id, a2.agent_name AS agent2_name,
       a1.area
FROM agents a1
JOIN agents a2 ON a1.area = a2.area AND a1.agent_id < a2.agent_id;
