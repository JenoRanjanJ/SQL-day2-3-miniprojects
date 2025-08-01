CREATE DATABASE crm_db;
USE crm_db;

CREATE TABLE sales_reps (
  rep_id INT PRIMARY KEY,
  rep_name VARCHAR(100),
  region VARCHAR(100)
);

CREATE TABLE leads (
  lead_id INT PRIMARY KEY,
  rep_id INT,
  lead_date DATE,
  converted_date DATE,
  status VARCHAR(50),
  FOREIGN KEY (rep_id) REFERENCES sales_reps(rep_id)
);

CREATE TABLE clients (
  client_id INT PRIMARY KEY,
  rep_id INT,
  client_name VARCHAR(100),
  deal_closed_date DATE,
  FOREIGN KEY (rep_id) REFERENCES sales_reps(rep_id)
);

CREATE TABLE meetings (
  meeting_id INT PRIMARY KEY,
  client_id INT,
  rep_id INT,
  meeting_date DATE,
  FOREIGN KEY (client_id) REFERENCES clients(client_id),
  FOREIGN KEY (rep_id) REFERENCES sales_reps(rep_id)
);

SELECT rep_id, COUNT(*) AS lead_count
FROM leads
GROUP BY rep_id;

SELECT AVG(DATEDIFF(converted_date, lead_date)) AS avg_conversion_time
FROM leads
WHERE converted_date IS NOT NULL;

SELECT rep_id, COUNT(*) AS deals_closed
FROM clients
GROUP BY rep_id
HAVING COUNT(*) > 5;

SELECT r.rep_id, r.rep_name, l.lead_id, l.status
FROM sales_reps r
INNER JOIN leads l ON r.rep_id = l.rep_id;

SELECT r.rep_id, r.rep_name, c.client_id, c.client_name
FROM clients c
RIGHT JOIN sales_reps r ON c.rep_id = r.rep_id;

SELECT r1.rep_id AS rep1_id, r1.rep_name AS rep1_name,
       r2.rep_id AS rep2_id, r2.rep_name AS rep2_name,
       r1.region
FROM sales_reps r1
JOIN sales_reps r2 ON r1.region = r2.region AND r1.rep_id < r2.rep_id;
