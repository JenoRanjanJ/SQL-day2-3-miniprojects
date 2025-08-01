DROP DATABASE library_db;
CREATE DATABASE library_db;
USE library_db;

CREATE TABLE members (
  member_id INT PRIMARY KEY,
  member_name VARCHAR(100)
);

CREATE TABLE books (
  book_id INT PRIMARY KEY,
  title VARCHAR(200),
  author VARCHAR(100)
);

CREATE TABLE checkouts (
  checkout_id INT PRIMARY KEY,
  member_id INT,
  book_id INT,
  checkout_date DATE,
  return_date DATE,
  FOREIGN KEY (member_id) REFERENCES members(member_id),
  FOREIGN KEY (book_id) REFERENCES books(book_id)
);

CREATE TABLE fines (
  fine_id INT PRIMARY KEY,
  member_id INT,
  amount DECIMAL(8,2),
  paid BOOLEAN,
  FOREIGN KEY (member_id) REFERENCES members(member_id)
);

-- Sample Data
INSERT INTO members VALUES
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie'),
(4, 'David');

INSERT INTO books VALUES
(101, 'The Great Gatsby', 'F. Scott Fitzgerald'),
(102, '1984', 'George Orwell'),
(103, 'To Kill a Mockingbird', 'Harper Lee'),
(104, 'The Hobbit', 'J.R.R. Tolkien'),
(105, 'Pride and Prejudice', 'Jane Austen');

INSERT INTO checkouts VALUES
(1, 1, 101, '2025-07-01', '2025-07-10'),
(2, 1, 102, '2025-07-15', '2025-07-20'),
(3, 2, 101, '2025-07-05', '2025-07-12'),
(4, 3, 103, '2025-07-03', '2025-07-13'),
(5, 4, 101, '2025-07-08', '2025-07-18'),
(6, 1, 101, '2025-07-20', NULL),
(7, 2, 104, '2025-07-22', NULL),
(8, 2, 101, '2025-07-25', NULL);

INSERT INTO fines VALUES
(1, 1, 100.00, TRUE),
(2, 2, 600.00, FALSE),
(3, 3, 300.00, TRUE),
(4, 4, 800.00, FALSE);

-- 1. Count books issued per member
SELECT member_id, COUNT(*) AS books_issued
FROM checkouts
GROUP BY member_id;

-- 2. Members with fines over ₹500
SELECT member_id, SUM(amount) AS total_fine
FROM fines
GROUP BY member_id
HAVING SUM(amount) > 500;

-- 3. Books with > 5 checkouts
SELECT book_id, COUNT(*) AS checkout_count
FROM checkouts
GROUP BY book_id
HAVING COUNT(*) > 5;

-- 4. INNER JOIN: checkouts ↔ members ↔ books
SELECT c.checkout_id, m.member_name, b.title, c.checkout_date
FROM checkouts c
INNER JOIN members m ON c.member_id = m.member_id
INNER JOIN books b ON c.book_id = b.book_id;

-- 5. LEFT JOIN: books ↔ checkouts
SELECT b.book_id, b.title, c.checkout_id
FROM books b
LEFT JOIN checkouts c ON b.book_id = c.book_id;

-- 6. SELF JOIN: members who borrowed the same books
SELECT m1.member_id AS member1_id, m1.member_name AS member1_name,
       m2.member_id AS member2_id, m2.member_name AS member2_name,
       c1.book_id
FROM checkouts c1
JOIN checkouts c2 ON c1.book_id = c2.book_id AND c1.member_id < c2.member_id
JOIN members m1 ON c1.member_id = m1.member_id
JOIN members m2 ON c2.member_id = m2.member_id;
