CREATE DATABASE music_streaming_db;
USE music_streaming_db;

CREATE TABLE artists (
  artist_id INT PRIMARY KEY,
  artist_name VARCHAR(100)
);

CREATE TABLE songs (
  song_id INT PRIMARY KEY,
  title VARCHAR(100),
  genre VARCHAR(50),
  artist_id INT,
  FOREIGN KEY (artist_id) REFERENCES artists(artist_id)
);

CREATE TABLE listeners (
  listener_id INT PRIMARY KEY,
  listener_name VARCHAR(100)
);

CREATE TABLE plays (
  play_id INT PRIMARY KEY,
  song_id INT,
  listener_id INT,
  duration INT,
  play_date DATE,
  FOREIGN KEY (song_id) REFERENCES songs(song_id),
  FOREIGN KEY (listener_id) REFERENCES listeners(listener_id)
);

SELECT song_id, COUNT(*) AS total_plays
FROM plays
GROUP BY song_id;

SELECT s.genre, AVG(p.duration) AS avg_duration
FROM plays p
JOIN songs s ON p.song_id = s.song_id
GROUP BY s.genre;

SELECT a.artist_id, a.artist_name, SUM(play_count) AS total_plays
FROM (
  SELECT s.artist_id, COUNT(*) AS play_count
  FROM songs s
  JOIN plays p ON s.song_id = p.song_id
  GROUP BY s.artist_id, s.song_id
) AS sub
JOIN artists a ON sub.artist_id = a.artist_id
GROUP BY a.artist_id, a.artist_name
HAVING SUM(play_count) > 1000;

SELECT s.song_id, s.title, p.play_id, p.duration
FROM songs s
INNER JOIN plays p ON s.song_id = p.song_id;

SELECT l.listener_id, l.listener_name, p.play_id
FROM plays p
RIGHT JOIN listeners l ON p.listener_id = l.listener_id;

SELECT l1.listener_id AS listener1_id, l1.listener_name AS listener1_name,
       l2.listener_id AS listener2_id, l2.listener_name AS listener2_name,
       s1.genre
FROM plays p1
JOIN songs s1 ON p1.song_id = s1.song_id
JOIN plays p2 ON s1.genre = (SELECT genre FROM songs WHERE song_id = p2.song_id)
              AND p1.listener_id < p2.listener_id
JOIN listeners l1 ON p1.listener_id = l1.listener_id
JOIN listeners l2 ON p2.listener_id = l2.listener_id;
