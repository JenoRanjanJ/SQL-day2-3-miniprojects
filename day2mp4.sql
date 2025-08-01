SHOW databases;
CREATE DATABASE IF NOT EXISTS bookstore_catalog;
USE bookstore_catalog;

CREATE TABLE books (
  book_id INT PRIMARY KEY,
  title VARCHAR(200),
  author VARCHAR(100),
  genre VARCHAR(50),
  price DECIMAL(10,2),
  published_year INT,
  stock INT
);

INSERT INTO books (book_id, title, author, genre, price, published_year, stock) VALUES
(1, 'The Great Adventure', 'Alice Walker', 'Fiction', 399.00, 2015, 12),
(2, 'Science Explained', 'Brian Cox', 'Science', 650.00, 2018, 5),
(3, 'The Mystery Island', 'Robert Louis', 'Fiction', 299.00, 2020, 0),
(4, 'Ancient Civilizations', 'Linda Holt', 'History', 480.00, 2012, 7),
(5, 'The World of Coding', 'James Lin', 'Technology', 899.00, 2021, 10),
(6, 'Fictional Realities', 'Nora Grey', 'Fiction', 450.00, 2013, NULL),
(7, 'The Time Machine', 'H.G. Wells', 'Fiction', 499.00, 2011, 3),
(8, 'Modern Politics', 'Sarah Dean', 'Politics', 750.00, 2017, 6),
(9, 'The Art of Zen', 'Leo Tanaka', 'Philosophy', 560.00, 2010, 8),
(10, 'Basic Astronomy', 'Carl Sagan', 'Science', 510.00, 2008, 2);

SELECT title, author, price FROM books WHERE genre = 'Fiction' AND price < 500;

SELECT DISTINCT genre FROM books;

SELECT * FROM books WHERE title LIKE 'The%';

SELECT * FROM books WHERE published_year BETWEEN 2010 AND 2023;

SELECT * FROM books WHERE stock IS NULL;

SELECT * FROM books ORDER BY published_year DESC, title ASC;
