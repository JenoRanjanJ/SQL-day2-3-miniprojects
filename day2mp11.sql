SHOW databases;
CREATE DATABASE IF NOT EXISTS music_album_db;
USE music_album_db;

CREATE TABLE albums (
  album_id INT PRIMARY KEY,
  artist VARCHAR(100),
  genre VARCHAR(50),
  title VARCHAR(100),
  release_year INT,
  price DECIMAL(10,2)
);

INSERT INTO albums (album_id, artist, genre, title, release_year, price) VALUES
(1, 'John Coltrane', 'Jazz', 'A Love Supreme', 2016, 499.99),
(2, 'Ludwig van Beethoven', 'Classical', 'Symphony No. 9', 2017, 599.99),
(3, 'Taylor Swift', 'Pop', 'Red', 2012, 399.99),
(4, 'Miles Davis', 'Jazz', 'Kind of Blue', 2018, NULL),
(5, 'Adele', 'Soul', 'Love in the Dark', 2020, 699.99),
(6, 'Mozart', 'Classical', 'The Magic Flute', 2021, 349.99);

SELECT title, artist, price FROM albums WHERE genre IN ('Jazz', 'Classical') AND release_year > 2015;

SELECT DISTINCT artist FROM albums;


SELECT * FROM albums WHERE title LIKE '%Love%';

SELECT * FROM albums WHERE price IS NULL;

SELECT * FROM albums ORDER BY release_year DESC, title ASC;
