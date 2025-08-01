CREATE DATABASE loan_analysis_db;
USE loan_analysis_db;

CREATE TABLE officers (
  officer_id INT PRIMARY KEY,
  officer_name VARCHAR(100)
);

CREATE TABLE clients (
  client_id INT PRIMARY KEY,
  client_name VARCHAR(100),
  city VARCHAR(100)
);

CREATE TABLE loans (
  loan_id INT PRIMARY KEY,
  client_id INT,
  officer_id INT,
  loan_amount DECIMAL(12,2),
  FOREIGN KEY (client_id) REFERENCES clients(client_id),
  FOREIGN KEY (officer_id) REFERENCES officers(officer_id)
);

CREATE TABLE repayments (
  repayment_id INT PRIMARY KEY,
  loan_id INT,
  amount_paid DECIMAL(12,2),
  repayment_date DATE,
  FOREIGN KEY (loan_id) REFERENCES loans(loan_id)
);

INSERT INTO officers VALUES
(1, 'Officer A'),
(2, 'Officer B'),
(3, 'Officer C');

INSERT INTO clients VALUES
(101, 'Alice', 'Delhi'),
(102, 'Bob', 'Mumbai'),
(103, 'Charlie', 'Delhi'),
(104, 'David', 'Chennai'),
(105, 'Eve', 'Mumbai');

INSERT INTO loans VALUES
(1001, 101, 1, 500000),
(1002, 102, 1, 200000),
(1003, 103, 2, 300000),
(1004, 104, 2, 150000),
(1005, 105, 3, 100000),
(1006, 101, 1, 250000),
(1007, 102, 1, 300000),
(1008, 103, 1, 180000),
(1009, 104, 2, 220000),
(1010, 105, 3, 160000),
(1011, 101, 2, 120000),
(1012, 102, 2, 90000);

INSERT INTO repayments VALUES
(1, 1001, 300000, '2025-06-01'),
(2, 1002, 200000, '2025-06-10'),
(3, 1003, 250000, '2025-06-15'),
(4, 1004, 150000, '2025-06-20'),
(5, 1005, 80000, '2025-06-25'),
(6, 1006, 250000, '2025-07-01'),
(7, 1007, 300000, '2025-07-02'),
(8, 1008, 180000, '2025-07-03'),
(9, 1009, 220000, '2025-07-04'),
(10, 1010, 160000, '2025-07-05'),
(11, 1011, 120000, '2025-07-06'),
(12, 1012, 90000, '2025-07-07');

-- Total loans issued per officer
SELECT officer_id, COUNT(*) AS total_loans
FROM loans
GROUP BY officer_id;

-- Clients with repayment > ₹1,00,000
SELECT l.client_id, SUM(r.amount_paid) AS total_repaid
FROM loans l
JOIN repayments r ON l.loan_id = r.loan_id
GROUP BY l.client_id
HAVING SUM(r.amount_paid) > 100000;

-- Officers approving more than 10 loans
SELECT officer_id, COUNT(*) AS approved_loans
FROM loans
GROUP BY officer_id
HAVING COUNT(*) > 10;

-- INNER JOIN: clients ↔ loans ↔ officers
SELECT c.client_id, c.client_name, l.loan_id, o.officer_name
FROM clients c
INNER JOIN loans l ON c.client_id = l.client_id
INNER JOIN officers o ON l.officer_id = o.officer_id;

-- FULL OUTER JOIN: loans ↔ repayments
SELECT l.loan_id, r.repayment_id, l.loan_amount, r.amount_paid
FROM loans l
LEFT JOIN repayments r ON l.loan_id = r.loan_id
UNION
SELECT l.loan_id, r.repayment_id, l.loan_amount, r.amount_paid
FROM repayments r
RIGHT JOIN loans l ON l.loan_id = r.loan_id;

-- SELF JOIN: clients from same city
SELECT c1.client_id AS client1_id, c1.client_name AS client1_name,
       c2.client_id AS client2_id, c2.client_name AS client2_name,
       c1.city
FROM clients c1
JOIN clients c2 ON c1.city = c2.city AND c1.client_id < c2.client_id;
