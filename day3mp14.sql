SHOW DATABASES;
CREATE DATABASE fitness_tracker_db;
USE fitness_tracker_db;

CREATE TABLE users (
  user_id INT PRIMARY KEY,
  user_name VARCHAR(100),
  goal_id INT
);

CREATE TABLE trainers (
  trainer_id INT PRIMARY KEY,
  trainer_name VARCHAR(100)
);

CREATE TABLE goals (
  goal_id INT PRIMARY KEY,
  goal_description VARCHAR(100)
);

CREATE TABLE workouts (
  workout_id INT PRIMARY KEY,
  user_id INT,
  trainer_id INT,
  workout_date DATE,
  calories_burned INT,
  FOREIGN KEY (user_id) REFERENCES users(user_id),
  FOREIGN KEY (trainer_id) REFERENCES trainers(trainer_id)
);

SELECT AVG(calories_burned) AS avg_calories
FROM workouts;

SELECT user_id, COUNT(*) AS session_count
FROM workouts
GROUP BY user_id
HAVING COUNT(*) > 10;

SELECT u.user_id, u.user_name, w.workout_id, w.calories_burned
FROM users u
INNER JOIN workouts w ON u.user_id = w.user_id;

SELECT t.trainer_id, t.trainer_name, u.user_id, u.user_name
FROM trainers t
LEFT JOIN workouts w ON t.trainer_id = w.trainer_id
LEFT JOIN users u ON w.user_id = u.user_id;

SELECT u1.user_id AS user1_id, u1.user_name AS user1_name,
       u2.user_id AS user2_id, u2.user_name AS user2_name,
       g.goal_description
FROM users u1
JOIN users u2 ON u1.goal_id = u2.goal_id AND u1.user_id < u2.user_id
JOIN goals g ON u1.goal_id = g.goal_id;
