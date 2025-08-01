SHOW DATABASES;
CREATE DATABASE it_support_db;
USE it_support_db;

CREATE TABLE technicians (
  technician_id INT PRIMARY KEY,
  technician_name VARCHAR(100)
);

CREATE TABLE clients (
  client_id INT PRIMARY KEY,
  client_name VARCHAR(100)
);

CREATE TABLE tickets (
  ticket_id INT PRIMARY KEY,
  client_id INT,
  technician_id INT,
  issue_type VARCHAR(100),
  created_at DATETIME,
  resolved_at DATETIME,
  FOREIGN KEY (client_id) REFERENCES clients(client_id),
  FOREIGN KEY (technician_id) REFERENCES technicians(technician_id)
);

SELECT technician_id, COUNT(*) AS ticket_count
FROM tickets
GROUP BY technician_id;

SELECT AVG(TIMESTAMPDIFF(HOUR, created_at, resolved_at)) AS avg_resolution_time
FROM tickets
WHERE resolved_at IS NOT NULL;

SELECT technician_id, COUNT(*) AS ticket_count
FROM tickets
GROUP BY technician_id
HAVING COUNT(*) > 10;

SELECT t.ticket_id, t.issue_type, tech.technician_name
FROM tickets t
INNER JOIN technicians tech ON t.technician_id = tech.technician_id;

SELECT c.client_id, c.client_name, t.ticket_id
FROM clients c
LEFT JOIN tickets t ON c.client_id = t.client_id;

SELECT t1.ticket_id AS ticket1_id, t1.issue_type AS issue,
       t2.ticket_id AS ticket2_id
FROM tickets t1
JOIN tickets t2 ON t1.issue_type = t2.issue_type AND t1.ticket_id < t2.ticket_id;
