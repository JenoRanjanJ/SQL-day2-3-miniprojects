SHOW DATABASES;
CREATE DATABASE IF NOT EXISTS pet_adoption_db;
USE pet_adoption_db;

CREATE TABLE pets (
  pet_id INT PRIMARY KEY,
  name VARCHAR(100),
  species VARCHAR(50),
  breed VARCHAR(100),
  age INT,
  adopted BOOLEAN,
  owner_name VARCHAR(100)
);

INSERT INTO pets (pet_id, name, species, breed, age, adopted, owner_name) VALUES
(1, 'Buddy', 'Dog', 'German Shepherd', 3, FALSE, NULL),
(2, 'Milo', 'Cat', 'Siamese', 2, TRUE, 'Ravi Shah'),
(3, 'Rocky', 'Dog', 'Australian Shepherd', 4, FALSE, NULL),
(4, 'Luna', 'Rabbit', 'Angora', 1, TRUE, 'Anita Roy'),
(5, 'Max', 'Dog', 'Labrador', 6, TRUE, 'Karan Verma'),
(6, 'Bella', 'Dog', 'Dutch Shepherd', 5, FALSE, NULL);

SELECT * FROM pets WHERE adopted = FALSE;

SELECT * FROM pets WHERE age BETWEEN 1 AND 5;

SELECT * FROM pets WHERE breed LIKE '%shepherd%';

SELECT name, breed, species FROM pets ORDER BY age ASC, name ASC;

SELECT * FROM pets WHERE owner_name IS NULL;

SELECT DISTINCT species FROM pets;
