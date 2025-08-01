SHOW databases;
CREATE DATABASE IF NOT EXISTS movie_rental_db;
USE movie_rental_db;

CREATE TABLE movies (
  movie_id INT PRIMARY KEY,
  title VARCHAR(150),
  genre VARCHAR(50),
  price DECIMAL(6,2),
  rating DECIMAL(3,1),
  available BOOLEAN
);

INSERT INTO movies (movie_id, title, genre, price, rating, available) VALUES
(1, 'Star Wars: A New Hope', 'Action', 150.00, 8.7, TRUE),
(2, 'The Starry Night', 'Drama', 120.00, NULL, TRUE),
(3, 'Mission Impossible', 'Thriller', 180.00, 7.8, TRUE),
(4, 'Inception', 'Sci-Fi', 200.00, 8.8, FALSE),
(5, 'Star Trek', 'Action', 170.00, 7.9, TRUE),
(6, 'The Conjuring', 'Horror', 140.00, 6.9, TRUE),
(7, 'Taken', 'Thriller', 130.00, 7.5, TRUE),
(8, 'The Notebook', 'Romance', 110.00, NULL, TRUE),
(9, 'Star Dust', 'Fantasy', 160.00, 7.0, FALSE),
(10, 'Fast & Furious', 'Action', 150.00, 6.8, TRUE);

SELECT title, genre, rating FROM movies WHERE available = TRUE AND genre IN ('Action', 'Thriller');

SELECT * FROM movies WHERE title LIKE '%Star%';

SELECT * FROM movies WHERE genre IN ('Action', 'Thriller');

SELECT * FROM movies WHERE rating IS NULL;

SELECT DISTINCT genre FROM movies;

SELECT * FROM movies ORDER BY rating DESC, price ASC;
