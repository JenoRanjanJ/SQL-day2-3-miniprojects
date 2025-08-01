CREATE DATABASE bookstore_db;
USE bookstore_db;

CREATE TABLE authors (
  author_id INT PRIMARY KEY,
  author_name VARCHAR(100)
);

CREATE TABLE books (
  book_id INT PRIMARY KEY,
  title VARCHAR(100),
  author_id INT,
  genre VARCHAR(50),
  rating DECIMAL(3,2),
  FOREIGN KEY (author_id) REFERENCES authors(author_id)
);

CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(100)
);

CREATE TABLE sales (
  sale_id INT PRIMARY KEY,
  book_id INT,
  customer_id INT,
  quantity INT,
  sale_date DATE,
  FOREIGN KEY (book_id) REFERENCES books(book_id),
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

SELECT a.author_id, a.author_name, SUM(s.quantity) AS total_sold
FROM authors a
JOIN books b ON a.author_id = b.author_id
JOIN sales s ON b.book_id = s.book_id
GROUP BY a.author_id, a.author_name;

SELECT b.book_id, b.title
FROM books b
JOIN sales s ON b.book_id = s.book_id
WHERE b.rating > 4.5
GROUP BY b.book_id, b.title
HAVING SUM(s.quantity) > 100;

SELECT c.customer_id, c.customer_name, COUNT(*) AS total_purchases
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(*) > 5;

SELECT b.book_id, b.title, s.sale_id, c.customer_name
FROM books b
JOIN sales s ON b.book_id = s.book_id
JOIN customers c ON s.customer_id = c.customer_id;

SELECT a.author_id, a.author_name, b.book_id, b.title
FROM authors a
LEFT JOIN books b ON a.author_id = b.author_id
UNION
SELECT a.author_id, a.author_name, b.book_id, b.title
FROM authors a
RIGHT JOIN books b ON a.author_id = b.author_id;

SELECT b1.book_id AS book1_id, b1.title AS book1_title,
       b2.book_id AS book2_id, b2.title AS book2_title,
       b1.genre
FROM books b1
JOIN books b2 ON b1.genre = b2.genre AND b1.book_id < b2.book_id;
