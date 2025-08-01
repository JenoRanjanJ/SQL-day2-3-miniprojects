SHOW DATABASES;
CREATE DATABASE IF NOT EXISTS wallet_db;
USE wallet_db;

CREATE TABLE transactions (
  txn_id INT PRIMARY KEY,
  user_id INT,
  amount DECIMAL(10,2),
  txn_type VARCHAR(50),
  txn_date DATE,
  status VARCHAR(50)
);

INSERT INTO transactions (txn_id, user_id, amount, txn_type, txn_date, status) VALUES
(1, 101, 150.00, 'mobile_recharge', '2024-07-01', 'Success'),
(2, 102, 999.00, 'bill_recharge', '2024-07-10', 'Pending'),
(3, 103, 1200.00, 'transfer', '2024-07-11', 'Success'),
(4, 104, 500.00, 'recharge_offer', '2024-07-20', NULL),
(5, 105, 250.00, 'cashback_recharge', '2024-07-25', 'Failed'),
(6, 106, 50.00, 'withdrawal', '2024-07-27', NULL);

SELECT user_id, amount, txn_type FROM transactions WHERE amount BETWEEN 100 AND 1000;

SELECT * FROM transactions WHERE txn_type LIKE '%recharge%';

SELECT * FROM transactions WHERE status IS NULL;

SELECT * FROM transactions ORDER BY txn_date DESC;
