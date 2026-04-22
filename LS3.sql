create database user_manager;
use user_manager;

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    room_id INT,
    booking_date DATETIME,
    status VARCHAR(20) -- CONFIRMED, CANCELLED, PENDING
);

INSERT INTO bookings (user_id, room_id, booking_date, status) 
VALUES
	(1, 101, NOW(), 'CANCELLED'),
	(1, 102, NOW(), 'CANCELLED'),
	(1, 103, NOW(), 'CANCELLED'),
	(1, 104, NOW(), 'CANCELLED'),
	(1, 105, NOW(), 'CANCELLED'),
	(1, 106, NOW(), 'CANCELLED'),
	(1, 107, NOW(), 'COMPLETED'),
	(1, 108, NOW(), 'COMPLETED'),
	(1, 109, NOW(), 'PENDING'),
	(1, 110, NOW(), 'PENDING');


INSERT INTO bookings (user_id, room_id, booking_date, status) VALUES
(2, 201, NOW(), 'CANCELLED'),
(2, 202, NOW(), 'CANCELLED'),
(2, 203, NOW(), 'CANCELLED'),
(2, 204, NOW(), 'CANCELLED'),
(2, 205, NOW(), 'COMPLETED'),
(2, 206, NOW(), 'COMPLETED'),
(2, 207, NOW(), 'PENDING'),
(2, 208, NOW(), 'PENDING'),
(2, 209, NOW(), 'COMPLETED'),
(2, 210, NOW(), 'COMPLETED');

INSERT INTO bookings (user_id, room_id, booking_date, status) VALUES
(3, 301, NOW(), 'CANCELLED'),
(3, 302, NOW(), 'CANCELLED'),
(3, 303, NOW(), 'CANCELLED'),
(3, 304, NOW(), 'CONFIRMED'),
(3, 305, NOW(), 'COMPLETED'),
(3, 306, NOW(), 'PENDING'),
(3, 307, NOW(), 'COMPLETED'),
(3, 308, NOW(), 'PENDING');

INSERT INTO bookings (user_id, room_id, booking_date, status) VALUES
(4, 401, NOW(), 'CANCELLED'),
(4, 402, NOW(), 'CANCELLED'),
(4, 403, NOW(), 'CANCELLED'),
(4, 404, NOW(), 'CANCELLED'),
(4, 405, NOW(), 'CANCELLED'),
(4, 406, NOW(), 'CANCELLED'),
(4, 407, NOW(), 'COMPLETED'),
(4, 408, NOW(), 'COMPLETED'),
(4, 409, NOW(), 'COMPLETED'),
(4, 410, NOW(), 'PENDING');


SELECT user_id, count(*) AS total_orders, SUM(status = 'CANCELLED') AS total_canceled 
FROM bookings
GROUP BY user_id
HAVING total_orders >= 10 AND total_canceled > 5;
