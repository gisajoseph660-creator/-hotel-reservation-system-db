CREATE DATABASE hotel_db;
USE hotel_db;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
);
CREATE TABLE rooms (
    room_id INT PRIMARY KEY,
    room_type VARCHAR(50),
    price DECIMAL(10,2) NOT NULL
);
CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    customer_id INT,
    room_id INT,
    check_in DATE,
    check_out DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);
CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    booking_id INT,
    amount DECIMAL(10,2),
    payment_date DATE,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
);
SHOW DATABASES;
SHOW TABLES;
INSERT INTO customers VALUES (1, 'Alice Johnson', 'alice@example.com');
INSERT INTO customers VALUES (2, 'Bob Smith', 'bob@example.com');
INSERT INTO rooms VALUES (101, 'Single', 50.00);
INSERT INTO rooms VALUES (102, 'Double', 80.00);
INSERT INTO bookings VALUES (1, 1, 101, '2026-04-10', '2026-04-12');
INSERT INTO bookings VALUES (2, 2, 102, '2026-04-11', '2026-04-13');
INSERT INTO payments VALUES (1, 1, 100.00, '2026-04-09');
INSERT INTO payments VALUES (2, 2, 160.00, '2026-04-09');
SELECT * FROM customers;
SELECT * FROM rooms;
SELECT * FROM bookings;
SELECT * FROM payments;
SELECT customers.name, rooms.room_type, bookings.check_in, bookings.check_out
FROM bookings
JOIN customers ON bookings.customer_id = customers.customer_id
JOIN rooms ON bookings.room_id = rooms.room_id;
SELECT COUNT(*) AS total_bookings FROM bookings;
SELECT SUM(amount) AS total_revenue FROM payments;
SELECT * FROM rooms WHERE price > 60;
SELECT customer_id, COUNT(*) AS number_of_bookings
FROM bookings
GROUP BY customer_id;
