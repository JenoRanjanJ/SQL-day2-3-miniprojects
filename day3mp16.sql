CREATE DATABASE flight_booking_db;
USE flight_booking_db;

CREATE TABLE airlines (
  airline_id INT PRIMARY KEY,
  airline_name VARCHAR(100)
);

CREATE TABLE flights (
  flight_id INT PRIMARY KEY,
  airline_id INT,
  route VARCHAR(100),
  capacity INT,
  FOREIGN KEY (airline_id) REFERENCES airlines(airline_id)
);

CREATE TABLE passengers (
  passenger_id INT PRIMARY KEY,
  passenger_name VARCHAR(100)
);

CREATE TABLE bookings (
  booking_id INT PRIMARY KEY,
  flight_id INT,
  passenger_id INT,
  booking_date DATE,
  FOREIGN KEY (flight_id) REFERENCES flights(flight_id),
  FOREIGN KEY (passenger_id) REFERENCES passengers(passenger_id)
);

SELECT f.airline_id, COUNT(*) AS total_bookings
FROM bookings b
JOIN flights f ON b.flight_id = f.flight_id
GROUP BY f.airline_id;

SELECT p.passenger_id, p.passenger_name, COUNT(*) AS flights_taken
FROM bookings b
JOIN passengers p ON b.passenger_id = p.passenger_id
GROUP BY p.passenger_id, p.passenger_name
ORDER BY flights_taken DESC;

SELECT f.flight_id, AVG(occupancy) AS avg_occupancy
FROM (
  SELECT f.flight_id, f.capacity, COUNT(b.booking_id) AS booked,
         (COUNT(b.booking_id) / f.capacity) * 100 AS occupancy
  FROM flights f
  LEFT JOIN bookings b ON f.flight_id = b.flight_id
  GROUP BY f.flight_id, f.capacity
) AS flight_stats
GROUP BY flight_id
HAVING AVG(occupancy) > 80;

SELECT b.booking_id, f.route, p.passenger_name
FROM bookings b
INNER JOIN flights f ON b.flight_id = f.flight_id
INNER JOIN passengers p ON b.passenger_id = p.passenger_id;

SELECT a.airline_id, a.airline_name, f.flight_id
FROM airlines a
RIGHT JOIN flights f ON a.airline_id = f.airline_id;

SELECT p1.passenger_id AS passenger1_id, p1.passenger_name AS passenger1_name,
       p2.passenger_id AS passenger2_id, p2.passenger_name AS passenger2_name,
       f.route
FROM bookings b1
JOIN bookings b2 ON b1.flight_id = b2.flight_id AND b1.passenger_id < b2.passenger_id
JOIN flights f ON b1.flight_id = f.flight_id
JOIN passengers p1 ON b1.passenger_id = p1.passenger_id
JOIN passengers p2 ON b2.passenger_id = p2.passenger_id;
