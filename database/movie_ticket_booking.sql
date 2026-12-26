USE movie_ticket_booking;
SELECT DATABASE();

-- 1. CUSTOMER TABLE
CREATE TABLE Customer (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15)
);


-- 2. MOVIE TABLE
CREATE TABLE Movie (
    movie_id INT PRIMARY KEY AUTO_INCREMENT,
    movie_name VARCHAR(150) NOT NULL,
    genre VARCHAR(50) NOT NULL,
    language VARCHAR(50) NOT NULL,
    duration_minutes INT NOT NULL,
    release_date DATE,
    CHECK (duration_minutes > 0)
);

-- 3. CINEMA TABLE
CREATE TABLE Cinema (
    cinema_id INT PRIMARY KEY AUTO_INCREMENT,
    cinema_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    address VARCHAR(255) NOT NULL
);

-- 4. SCREEN TABLE
CREATE TABLE Screen (
    screen_id INT PRIMARY KEY AUTO_INCREMENT,
    cinema_id INT NOT NULL,
    screen_name VARCHAR(50) NOT NULL,
    screen_type VARCHAR(30) DEFAULT 'STANDARD',
    FOREIGN KEY (cinema_id) REFERENCES Cinema(cinema_id),
    UNIQUE (cinema_id, screen_name),
    CHECK (screen_type IN ('STANDARD','3D','IMAX','4DX'))
);

-- 5. SEAT TABLE
CREATE TABLE Seat (
    seat_id INT PRIMARY KEY AUTO_INCREMENT,
    screen_id INT NOT NULL,
    seat_number VARCHAR(10) NOT NULL,
    seat_type VARCHAR(20) DEFAULT 'REGULAR',
    FOREIGN KEY (screen_id) REFERENCES Screen(screen_id),
    UNIQUE (screen_id, seat_number),
    CHECK (seat_type IN ('REGULAR','PREMIUM','RECLINER'))
);

-- 6. SHOW TABLE
CREATE TABLE `Show` (
    show_id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id INT NOT NULL,
    screen_id INT NOT NULL,
    show_date DATE NOT NULL,
    show_time TIME NOT NULL,
    ticket_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (movie_id) REFERENCES Movie(movie_id),
    FOREIGN KEY (screen_id) REFERENCES Screen(screen_id),
    CHECK (ticket_price > 0),
    UNIQUE (screen_id, show_date, show_time)
);

-- 7. BOOKING TABLE
CREATE TABLE Booking (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    show_id INT NOT NULL,
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2) NOT NULL,
    booking_status VARCHAR(20) DEFAULT 'PENDING',
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (show_id) REFERENCES `Show`(show_id),
    CHECK (total_amount >= 0),
    CHECK (booking_status IN ('PENDING','CONFIRMED','CANCELLED','EXPIRED'))
);

-- 8. BOOKING_SEATS TABLE
CREATE TABLE Booking_Seats (
    booking_seat_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT NOT NULL,
    seat_id INT NOT NULL,
    FOREIGN KEY (booking_id) REFERENCES Booking(booking_id),
    FOREIGN KEY (seat_id) REFERENCES Seat(seat_id),
    UNIQUE (booking_id, seat_id)
);

-- 9. PAYMENT TABLE
CREATE TABLE Payment (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT NOT NULL UNIQUE,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATETIME,
    payment_method VARCHAR(30),
    payment_status VARCHAR(20) DEFAULT 'PENDING',
    FOREIGN KEY (booking_id) REFERENCES Booking(booking_id),
    CHECK (amount >= 0),
    CHECK (payment_status IN ('PENDING','PAID','FAILED','REFUNDED')),
    CHECK (payment_method IS NULL OR payment_method IN ('UPI','CARD','NET_BANKING','WALLET'))
);

-- 10. UPDATE CUSTOMER TABLE
ALTER TABLE Customer
ADD city VARCHAR(50) NOT NULL,
ADD registered_date DATE DEFAULT (CURRENT_DATE),
MODIFY phone VARCHAR(15) NOT NULL UNIQUE;

DESCRIBE Customer;

INSERT INTO Customer (customer_name, phone, email, city)
VALUES
('Arun', '9876500001', 'arun@gmail.com', 'Hyderabad'),
('Priya', '9876500002', 'priya@gmail.com', 'Hyderabad'),
('Rahul', '9876500003', 'rahul@gmail.com', 'Secunderabad'),
('Sneha', '9876500004', 'sneha@gmail.com', 'Hyderabad'),
('Kiran', '9876500005', 'kiran@gmail.com', 'Kukatpally');

SELECT * FROM Customer;

-- 12. INSERT MOVIE DATA
INSERT INTO Movie (movie_name, genre, language, duration_minutes, release_date)
VALUES
('Pushpa 2', 'Action', 'Telugu', 200, '2024-12-05'),
('Kalki 2898 AD', 'Sci-Fi', 'Telugu', 181, '2024-06-27'),
('Devara', 'Action', 'Telugu', 178, '2024-09-27'),
('Interstellar', 'Sci-Fi', 'English', 169, '2014-11-07'),
('Inception', 'Thriller', 'English', 148, '2010-07-16');

SELECT * FROM Movie;

SELECT * FROM Cinema;

-- 13. INSERT CINEMA DATA
INSERT INTO Cinema (cinema_name, city, address)
VALUES
('PVR Cinemas', 'Hyderabad', 'Inorbit Mall, Madhapur'),
('INOX', 'Hyderabad', 'GVK One Mall, Banjara Hills'),
('AMB Cinemas', 'Hyderabad', 'Sarath City Capital Mall, Kondapur'),
('Asian Cinemas', 'Hyderabad', 'Kukatpally'),
('Cinepolis', 'Hyderabad', 'Manjeera Mall, Kukatpally');

SELECT * FROM Cinema;

-- 14. INSERT SCREEN DATA
INSERT INTO Screen (cinema_id, screen_name, screen_type)
VALUES
(1,'Screen 1','STANDARD'),(1,'Screen 2','3D'),
(2,'Screen 1','STANDARD'),(2,'Screen 2','IMAX'),
(3,'Screen 1','IMAX'),(3,'Screen 2','4DX'),
(4,'Screen 1','STANDARD'),(4,'Screen 2','3D'),
(5,'Screen 1','STANDARD'),(5,'Screen 2','3D');

SELECT * FROM Screen;

-- 15. INSERT SEAT DATA
INSERT INTO Seat (screen_id, seat_number, seat_type)
VALUES
(1,'A1','REGULAR'),(1,'A2','REGULAR'),(1,'A3','PREMIUM'),(1,'A4','PREMIUM'),
(2,'B1','REGULAR'),(2,'B2','PREMIUM'),
(3,'A1','REGULAR'),(3,'A2','RECLINER'),
(4,'B1','REGULAR'),(4,'B2','PREMIUM'),
(5,'C1','REGULAR'),(5,'C2','RECLINER'),
(6,'C1','REGULAR'),(6,'C2','PREMIUM'),
(7,'A1','REGULAR'),(7,'A2','PREMIUM'),
(8,'B1','REGULAR'),(8,'B2','RECLINER'),
(9,'A1','REGULAR'),(9,'A2','PREMIUM'),
(10,'B1','REGULAR'),(10,'B2','RECLINER');

SELECT * FROM Seat;

-- 16. INSERT SHOW DATA
INSERT INTO `Show` (movie_id, screen_id, show_date, show_time, ticket_price)
VALUES
(1,1,'2026-12-27','10:00:00',250),
(2,2,'2026-12-27','13:00:00',300),
(3,3,'2026-12-27','16:00:00',220),
(4,4,'2026-12-27','19:00:00',350),
(5,5,'2026-12-28','10:00:00',280),
(1,6,'2026-12-28','13:00:00',250),
(2,7,'2026-12-28','16:00:00',300),
(3,8,'2026-12-28','19:00:00',220),
(4,9,'2026-12-29','10:00:00',350),
(5,10,'2026-12-29','13:00:00',280);

SELECT * FROM `Show`;

-- 17. INSERT BOOKING DATA
INSERT INTO Booking (customer_id, show_id, total_amount, booking_status)
VALUES
(1,1,500,'CONFIRMED'),
(2,2,600,'CONFIRMED'),
(3,3,440,'PENDING'),
(4,4,700,'CONFIRMED'),
(5,5,560,'PENDING');

SELECT * FROM Booking;

-- 18. INSERT BOOKING SEATS
INSERT INTO Booking_Seats (booking_id, seat_id)
VALUES
(1,1),(1,2),
(2,3),(2,4),
(3,5),(3,6),
(4,7),(4,8),
(5,9),(5,10);

SELECT * FROM Booking_Seats;

-- 19. INSERT PAYMENT DATA
INSERT INTO Payment (booking_id, amount, payment_date, payment_method, payment_status)
VALUES
(1,500,NOW(),'UPI','PAID'),
(2,600,NOW(),'CARD','PAID'),
(3,440,NOW(),'WALLET','PENDING'),
(4,700,NOW(),'NET_BANKING','PAID'),
(5,560,NOW(),'UPI','PENDING');

SELECT * FROM Payment;

-- 20. ADD MORE CUSTOMERS
INSERT INTO Customer (customer_name, phone, email, city)
VALUES
('Anjali','9876500006','anjali@gmail.com','Madhapur'),
('Vikram','9876500007','vikram@gmail.com','Kondapur'),
('Divya','9876500008','divya@gmail.com','Gachibowli');

-- 21. ADD MORE MOVIES
INSERT INTO Movie (movie_name, genre, language, duration_minutes, release_date)
VALUES
('RRR','Action','Telugu',187,'2022-03-25'),
('Sita Ramam','Romance','Telugu',163,'2022-08-05'),
('The Dark Knight','Action','English',152,'2008-07-18');

-- 22. ADD MORE CINEMAS
INSERT INTO Cinema (cinema_name, city, address)
VALUES
('Prasads Multiplex','Hyderabad','Necklace Road'),
('Miraj Cinemas','Hyderabad','Balanagar');

-- 23. VERIFY ALL RECORDS
SELECT * FROM Customer;
SELECT * FROM Movie;
SELECT * FROM Cinema;
SELECT * FROM Screen;
SELECT * FROM Seat;
SELECT * FROM `Show`;
SELECT * FROM Booking;
SELECT * FROM Booking_Seats;
SELECT * FROM Payment;


-- 24. VERIFY RECORD COUNTS
SELECT 'Customer' AS Table_Name, COUNT(*) AS Total FROM Customer
UNION ALL
SELECT 'Movie', COUNT(*) FROM Movie
UNION ALL
SELECT 'Cinema', COUNT(*) FROM Cinema
UNION ALL
SELECT 'Screen', COUNT(*) FROM Screen
UNION ALL
SELECT 'Seat', COUNT(*) FROM Seat
UNION ALL
SELECT 'Show', COUNT(*) FROM `Show`
UNION ALL
SELECT 'Booking', COUNT(*) FROM Booking
UNION ALL
SELECT 'Booking_Seats', COUNT(*) FROM Booking_Seats
UNION ALL
SELECT 'Payment', COUNT(*) FROM Payment;

-- 25. DISPLAY ALL MOVIES
SELECT * FROM Movie;

-- 26. DISPLAY TELUGU MOVIES
SELECT * FROM Movie
WHERE language = 'Telugu';

-- 27. DISPLAY ACTION MOVIES
SELECT * FROM Movie
WHERE genre = 'Action';

-- 28. DISPLAY MOVIES BY DURATION
SELECT * FROM Movie
WHERE duration_minutes > 170;

-- 29. DISPLAY MOVIES IN ASCENDING ORDER
SELECT * FROM Movie
ORDER BY movie_name ASC;

-- 30. DISPLAY DISTINCT MOVIE GENRES
SELECT DISTINCT genre FROM Movie;

-- 31. TOTAL NUMBER OF MOVIES
SELECT COUNT(*) AS Total_Movies FROM Movie;

-- 32. AVERAGE MOVIE DURATION
SELECT AVG(duration_minutes) AS Average_Duration FROM Movie;

-- 33. LONGEST MOVIE
SELECT MAX(duration_minutes) AS Longest_Duration FROM Movie;

-- 34. SHORTEST MOVIE
SELECT MIN(duration_minutes) AS Shortest_Duration FROM Movie;

-- 35. NUMBER OF MOVIES IN EACH GENRE
SELECT genre, COUNT(*) AS Total_Movies
FROM Movie
GROUP BY genre;

-- 36. NUMBER OF CINEMAS IN EACH CITY
SELECT city, COUNT(*) AS Total_Cinemas
FROM Cinema
GROUP BY city;

-- 37. COUNT MOVIES BY LANGUAGE
SELECT language, COUNT(*) AS Total_Movies
FROM Movie
GROUP BY language;

-- 38. AVERAGE DURATION BY GENRE
SELECT genre, AVG(duration_minutes) AS Average_Duration
FROM Movie
GROUP BY genre;

-- 39. GENRES HAVING MORE THAN ONE MOVIE
SELECT genre, COUNT(*) AS Total_Movies
FROM Movie
GROUP BY genre
HAVING COUNT(*) > 1;

-- 40. CINEMAS WITH MORE THAN ONE SCREEN
SELECT cinema_id, COUNT(*) AS Total_Screens
FROM Screen
GROUP BY cinema_id
HAVING COUNT(*) > 1;

-- 41. CITIES HAVING MORE THAN ONE CINEMA
SELECT city, COUNT(*) AS Total_Cinemas
FROM Cinema
GROUP BY city
HAVING COUNT(*) > 1;

-- 42. MOVIES WITH THEIR SHOW DETAILS
SELECT m.movie_name, s.show_date, s.show_time, s.ticket_price
FROM Movie m
INNER JOIN `Show` s ON m.movie_id = s.movie_id;

-- 43. CINEMAS WITH THEIR SCREENS
SELECT c.cinema_name, c.city, sc.screen_name, sc.screen_type
FROM Cinema c
INNER JOIN Screen sc ON c.cinema_id = sc.cinema_id;

-- 44. SCREENS WITH THEIR SEAT DETAILS
SELECT sc.screen_name, se.seat_number, se.seat_type
FROM Screen sc
INNER JOIN Seat se ON sc.screen_id = se.screen_id;

-- 45. CUSTOMER BOOKING DETAILS
SELECT c.customer_name, b.booking_id, b.total_amount, b.booking_status
FROM Customer c
INNER JOIN Booking b ON c.customer_id = b.customer_id;

-- 46. BOOKING WITH PAYMENT DETAILS
SELECT b.booking_id, b.total_amount, p.payment_method, p.payment_status
FROM Booking b
INNER JOIN Payment p ON b.booking_id = p.booking_id;

-- 47. COMPLETE MOVIE SHOW DETAILS
SELECT m.movie_name, c.cinema_name, sc.screen_name,
s.show_date, s.show_time, s.ticket_price
FROM `Show` s
INNER JOIN Movie m ON s.movie_id = m.movie_id
INNER JOIN Screen sc ON s.screen_id = sc.screen_id
INNER JOIN Cinema c ON sc.cinema_id = c.cinema_id;

-- 48. ALL CUSTOMERS AND THEIR BOOKINGS
SELECT c.customer_name, b.booking_id, b.total_amount
FROM Customer c
LEFT JOIN Booking b ON c.customer_id = b.customer_id;

-- 49. ALL MOVIES AND THEIR SHOWS
SELECT m.movie_name, s.show_id, s.show_date
FROM Movie m
LEFT JOIN `Show` s ON m.movie_id = s.movie_id;

-- 50. ALL SCREENS AND THEIR SEATS
SELECT sc.screen_name, se.seat_number
FROM Screen sc
LEFT JOIN Seat se ON sc.screen_id = se.screen_id;

-- 51. CUSTOMERS WHO HAVE NOT BOOKED
SELECT c.customer_id, c.customer_name
FROM Customer c
LEFT JOIN Booking b ON c.customer_id = b.customer_id
WHERE b.booking_id IS NULL;

-- 52. MOVIES WITH ABOVE-AVERAGE DURATION
SELECT movie_name, duration_minutes
FROM Movie
WHERE duration_minutes > (
    SELECT AVG(duration_minutes) FROM Movie
);

-- 53. CUSTOMERS WHO MADE BOOKINGS ABOVE AVERAGE AMOUNT
SELECT DISTINCT c.customer_name, b.total_amount
FROM Customer c
INNER JOIN Booking b ON c.customer_id = b.customer_id
WHERE b.total_amount > (
    SELECT AVG(total_amount) FROM Booking
);

-- 54. MOVIES RELEASED AFTER A SPECIFIC YEAR
SELECT movie_name, release_date
FROM Movie
WHERE YEAR(release_date) > 2024;

-- 55. MOVIES WITH DURATION BETWEEN 120 AND 180 MINUTES
SELECT movie_name, duration_minutes
FROM Movie
WHERE duration_minutes BETWEEN 120 AND 180;

-- 56. MOVIES WITH SPECIFIC GENRES
SELECT movie_name, genre
FROM Movie
WHERE genre IN ('Action', 'Comedy', 'Drama');

-- 57. CUSTOMERS WHOSE NAMES START WITH 'A'
SELECT customer_id, customer_name
FROM Customer
WHERE customer_name LIKE 'A%';

-- 58. BOOKINGS WITH THEIR STATUS DESCRIPTION
SELECT booking_id, total_amount,
CASE
    WHEN booking_status = 'CONFIRMED' THEN 'Booking Confirmed'
    WHEN booking_status = 'PENDING' THEN 'Awaiting Confirmation'
    WHEN booking_status = 'CANCELLED' THEN 'Booking Cancelled'
    ELSE 'Other Status'
END AS Status_Description
FROM Booking;

-- 59. PAYMENTS WITH THEIR STATUS DESCRIPTION
SELECT payment_id, amount,
CASE
    WHEN payment_status = 'PAID' THEN 'Payment Successful'
    WHEN payment_status = 'PENDING' THEN 'Payment Pending'
    WHEN payment_status = 'FAILED' THEN 'Payment Failed'
    ELSE 'Other Status'
END AS Payment_Description
FROM Payment;

-- 60. CUSTOMER BOOKING AND MOVIE DETAILS
SELECT c.customer_name, m.movie_name, b.booking_id, b.total_amount
FROM Customer c
INNER JOIN Booking b ON c.customer_id = b.customer_id
INNER JOIN `Show` s ON b.show_id = s.show_id
INNER JOIN Movie m ON s.movie_id = m.movie_id;

-- 61. MOVIE SHOWS WITH CINEMA DETAILS
SELECT m.movie_name, c.cinema_name, c.city, s.show_date, s.show_time
FROM Movie m
INNER JOIN `Show` s ON m.movie_id = s.movie_id
INNER JOIN Screen sc ON s.screen_id = sc.screen_id
INNER JOIN Cinema c ON sc.cinema_id = c.cinema_id;

-- 62. BOOKING DETAILS WITH SEAT NUMBERS
SELECT b.booking_id, c.customer_name, se.seat_number
FROM Booking b
INNER JOIN Customer c ON b.customer_id = c.customer_id
INNER JOIN Booking_Seats bs ON b.booking_id = bs.booking_id
INNER JOIN Seat se ON bs.seat_id = se.seat_id;

-- 63. PAYMENT DETAILS WITH CUSTOMER NAMES
SELECT c.customer_name, b.booking_id, p.amount, p.payment_method, p.payment_status
FROM Customer c
INNER JOIN Booking b ON c.customer_id = b.customer_id
INNER JOIN Payment p ON b.booking_id = p.booking_id;

-- 64. TOTAL SEATS IN EACH CINEMA
SELECT c.cinema_name, COUNT(se.seat_id) AS Total_Seats
FROM Cinema c
INNER JOIN Screen sc ON c.cinema_id = sc.cinema_id
INNER JOIN Seat se ON sc.screen_id = se.screen_id
GROUP BY c.cinema_id, c.cinema_name;

-- 65. TOTAL REVENUE BY CINEMA
SELECT c.cinema_name, SUM(b.total_amount) AS Total_Revenue
FROM Cinema c
INNER JOIN Screen sc ON c.cinema_id = sc.cinema_id
INNER JOIN `Show` s ON sc.screen_id = s.screen_id
INNER JOIN Booking b ON s.show_id = b.show_id
WHERE b.booking_status = 'CONFIRMED'
GROUP BY c.cinema_id, c.cinema_name;

-- 66. CUSTOMERS WHO HAVE MADE AT LEAST ONE BOOKING
SELECT customer_id, customer_name
FROM Customer c
WHERE EXISTS (
    SELECT 1
    FROM Booking b
    WHERE b.customer_id = c.customer_id
);

-- 67. MOVIES THAT HAVE NO SHOWS
SELECT movie_id, movie_name
FROM Movie m
WHERE NOT EXISTS (
    SELECT 1
    FROM `Show` s
    WHERE s.movie_id = m.movie_id
);

-- 68. MOST EXPENSIVE MOVIE SHOW
SELECT m.movie_name, s.show_date, s.show_time, s.ticket_price
FROM Movie m
INNER JOIN `Show` s ON m.movie_id = s.movie_id
WHERE s.ticket_price = (
    SELECT MAX(ticket_price) FROM `Show`
);

-- 69. HIGHEST BOOKING AMOUNT
SELECT c.customer_name, b.booking_id, b.total_amount
FROM Customer c
INNER JOIN Booking b ON c.customer_id = b.customer_id
WHERE b.total_amount = (
    SELECT MAX(total_amount) FROM Booking
);

-- 70. TOTAL BOOKINGS BY EACH CUSTOMER
SELECT c.customer_name, COUNT(b.booking_id) AS Total_Bookings
FROM Customer c
LEFT JOIN Booking b ON c.customer_id = b.customer_id
GROUP BY c.customer_id, c.customer_name;

-- 71. ADD CHECK CONSTRAINT TO MOVIE DURATION
ALTER TABLE Movie
ADD CONSTRAINT chk_movie_duration CHECK (duration_minutes BETWEEN 60 AND 300);

-- 72. ADD CHECK CONSTRAINT TO BOOKING AMOUNT
ALTER TABLE Booking
ADD CONSTRAINT chk_booking_amount CHECK (total_amount > 0);

-- 73. MODIFY CINEMA ADDRESS COLUMN
ALTER TABLE Cinema
MODIFY address VARCHAR(300) NOT NULL;

-- 74. ADD DEFAULT VALUE TO CUSTOMER CITY
ALTER TABLE Customer
ALTER city SET DEFAULT 'Hyderabad';

-- 75. VIEW UPDATED TABLE STRUCTURES
DESCRIBE Movie;
DESCRIBE Booking;
DESCRIBE Cinema;
DESCRIBE Customer;

-- 76. RENAME CUSTOMER CITY COLUMN
ALTER TABLE Customer
RENAME COLUMN city TO customer_city;

-- 77. ADD A NEW COLUMN TO MOVIE
ALTER TABLE Movie
ADD COLUMN certification VARCHAR(10);

-- 78. DROP THE CERTIFICATION COLUMN
ALTER TABLE Movie
DROP COLUMN certification;

-- 79. VIEW CUSTOMER TABLE STRUCTURE
DESCRIBE Customer;

-- 80. VIEW MOVIE TABLE STRUCTURE
DESCRIBE Movie;

-- 81. CREATE VIEW FOR MOVIE DETAILS
CREATE VIEW Movie_Details AS
SELECT movie_id, movie_name, genre, language, duration_minutes
FROM Movie;

-- 82. DISPLAY MOVIE DETAILS VIEW
SELECT * FROM Movie_Details;

-- 83. CREATE VIEW FOR CUSTOMER BOOKINGS
CREATE VIEW Customer_Bookings AS
SELECT c.customer_name, b.booking_id, b.total_amount, b.booking_status
FROM Customer c
INNER JOIN Booking b ON c.customer_id = b.customer_id;

-- 84. DISPLAY CUSTOMER BOOKINGS VIEW
SELECT * FROM Customer_Bookings;

-- 85. CREATE VIEW FOR PAYMENT DETAILS
CREATE VIEW Payment_Details AS
SELECT b.booking_id, c.customer_name, p.amount, p.payment_method, p.payment_status
FROM Payment p
INNER JOIN Booking b ON p.booking_id = b.booking_id
INNER JOIN Customer c ON b.customer_id = c.customer_id;

-- 86. DISPLAY PAYMENT DETAILS VIEW
SELECT * FROM Payment_Details;

-- 87. CREATE VIEW FOR CINEMA AND SCREEN DETAILS
CREATE VIEW Cinema_Screen_Details AS
SELECT c.cinema_name, c.city, sc.screen_name, sc.screen_type
FROM Cinema c
INNER JOIN Screen sc ON c.cinema_id = sc.cinema_id;

-- 88. DISPLAY CINEMA AND SCREEN DETAILS
SELECT * FROM Cinema_Screen_Details;

-- 89. CREATE VIEW FOR MOVIE SHOW DETAILS
CREATE VIEW Movie_Show_Details AS
SELECT m.movie_name, c.cinema_name, sc.screen_name,
s.show_date, s.show_time, s.ticket_price
FROM `Show` s
INNER JOIN Movie m ON s.movie_id = m.movie_id
INNER JOIN Screen sc ON s.screen_id = sc.screen_id
INNER JOIN Cinema c ON sc.cinema_id = c.cinema_id;

-- 90. DISPLAY MOVIE SHOW DETAILS VIEW
SELECT * FROM Movie_Show_Details;

-- 91. PROCEDURE TO DISPLAY ALL MOVIES
DELIMITER //
CREATE PROCEDURE GetAllMovies()
BEGIN
    SELECT * FROM Movie;
END //

-- 92. PROCEDURE TO DISPLAY ALL CUSTOMERS
CREATE PROCEDURE GetAllCustomers()
BEGIN
    SELECT * FROM Customer;
END //

-- 93. PROCEDURE TO DISPLAY CUSTOMER BOOKINGS
CREATE PROCEDURE GetCustomerBookings(IN p_customer_id INT)
BEGIN
    SELECT c.customer_name, b.booking_id, b.total_amount, b.booking_status
    FROM Customer c
    INNER JOIN Booking b ON c.customer_id = b.customer_id
    WHERE c.customer_id = p_customer_id;
END //

-- 94. PROCEDURE TO DISPLAY MOVIE SHOWS
CREATE PROCEDURE GetMovieShows(IN p_movie_id INT)
BEGIN
    SELECT m.movie_name, s.show_date, s.show_time, s.ticket_price
    FROM Movie m
    INNER JOIN `Show` s ON m.movie_id = s.movie_id
    WHERE m.movie_id = p_movie_id;
END //

-- 95. CREATE PROCEDURE TO DISPLAY PAYMENT DETAILS
DELIMITER //

CREATE PROCEDURE GetPaymentDetails(IN p_booking_id INT)
BEGIN
    SELECT *
    FROM Payment
    WHERE booking_id = p_booking_id;
END //

DELIMITER ;

CALL GetPaymentDetails(1);

SELECT * FROM Booking
WHERE customer_id = 1;

SELECT * FROM Customer
WHERE customer_id = 1;

SELECT customer_id, booking_id, total_amount, booking_status
FROM Booking;

SELECT show_id, movie_id, screen_id, show_date
FROM `Show`;

SELECT customer_id, customer_name
FROM Customer;

SELECT customer_id, customer_name FROM Customer;
SELECT show_id, movie_id FROM `Show`;


-- 96. CREATE TRIGGER TO PREVENT NEGATIVE PAYMENT AMOUNT
DELIMITER //
CREATE TRIGGER Check_Payment_Amount
BEFORE INSERT ON Payment
FOR EACH ROW
BEGIN
    IF NEW.amount < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Payment amount cannot be negative';
    END IF;
END //
DELIMITER ;

-- 97. PREVENT NEGATIVE TICKET PRICES
DELIMITER //
CREATE TRIGGER Check_Ticket_Price
BEFORE INSERT ON `Show`
FOR EACH ROW
BEGIN
    IF NEW.ticket_price <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Ticket price must be greater than zero';
    END IF;
END //

-- 98. PREVENT INVALID BOOKING AMOUNTS
CREATE TRIGGER Check_Booking_Amount
BEFORE INSERT ON Booking
FOR EACH ROW
BEGIN
    IF NEW.total_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Booking amount must be greater than zero';
    END IF;
END //

-- 99. SET PAYMENT DATE AUTOMATICALLY
CREATE TRIGGER Set_Payment_Date
BEFORE INSERT ON Payment
FOR EACH ROW
BEGIN
    IF NEW.payment_date IS NULL THEN
        SET NEW.payment_date = CURRENT_TIMESTAMP;
    END IF;
END //

-- 100. UPDATE BOOKING STATUS AFTER PAYMENT
CREATE TRIGGER Update_Booking_Status
AFTER UPDATE ON Payment
FOR EACH ROW
BEGIN
    IF NEW.payment_status = 'PAID' THEN
        UPDATE Booking
        SET booking_status = 'CONFIRMED'
        WHERE booking_id = NEW.booking_id;
    END IF;
END //
DELIMITER ;

-- VERIFY TRIGGERS
SHOW TRIGGERS;

-- 101. CREATE INDEX ON CUSTOMER NAME
CREATE INDEX idx_customer_name ON Customer(customer_name);

-- 102. CREATE INDEX ON MOVIE NAME
CREATE INDEX idx_movie_name ON Movie(movie_name);

-- 103. CREATE INDEX ON CINEMA CITY
CREATE INDEX idx_cinema_city ON Cinema(city);

-- 104. CREATE INDEX ON BOOKING STATUS
CREATE INDEX idx_booking_status ON Booking(booking_status);

-- 105. CREATE INDEX ON SHOW DATE
CREATE INDEX idx_show_date ON `Show`(show_date);

-- VERIFY INDEXES
SHOW INDEX FROM Customer;
SHOW INDEX FROM Movie;
SHOW INDEX FROM Cinema;
SHOW INDEX FROM Booking;
SHOW INDEX FROM `Show`;

-- 106. START TRANSACTION
START TRANSACTION;

-- 107. INSERT A NEW CUSTOMER
INSERT INTO Customer (customer_name, phone, email, customer_city)
VALUES ('Test Customer', '9876500010', 'testcustomer@gmail.com', 'Hyderabad');

-- 108. SAVE TRANSACTION
SAVEPOINT customer_savepoint;

-- 109. VERIFY INSERTED CUSTOMER
SELECT * FROM Customer
WHERE email = 'testcustomer@gmail.com';

-- 110. ROLLBACK TRANSACTION
ROLLBACK;

-- VERIFY ROLLBACK
SELECT * FROM Customer
WHERE email = 'testcustomer@gmail.com';

-- 111. COMMIT TRANSACTION
START TRANSACTION;
UPDATE Customer
SET customer_city = 'Hyderabad'
WHERE customer_id = 1;
COMMIT;

-- 112. ROLLBACK UPDATE
START TRANSACTION;
UPDATE Customer
SET customer_city = 'Test City'
WHERE customer_id = 2;
ROLLBACK;

-- 113. DELETE CUSTOMER USING TRANSACTION
START TRANSACTION;
DELETE FROM Customer
WHERE customer_id = 8;
ROLLBACK;

-- 114. UPDATE PAYMENT STATUS
START TRANSACTION;
UPDATE Payment
SET payment_status = 'PAID'
WHERE booking_id = 1;
COMMIT;

-- 115. VERIFY TRANSACTION RESULTS
SELECT customer_id, customer_name, customer_city FROM Customer;
SELECT booking_id, payment_status FROM Payment;

-- 116. TRANSFER BOOKING AMOUNT EXAMPLE
START TRANSACTION;
UPDATE Booking
SET total_amount = total_amount + 100
WHERE booking_id = 1;
COMMIT;

-- 117. ROLLBACK BOOKING UPDATE
START TRANSACTION;
UPDATE Booking
SET booking_status = 'CANCELLED'
WHERE booking_id = 2;
ROLLBACK;

-- 118. UPDATE CUSTOMER DETAILS
START TRANSACTION;
UPDATE Customer
SET phone = '9876500099'
WHERE customer_id = 1;
ROLLBACK;

-- 119. UPDATE PAYMENT METHOD
START TRANSACTION;
UPDATE Payment
SET payment_method = 'CARD'
WHERE booking_id = 1;
ROLLBACK;

-- 120. VERIFY TRANSACTION RESULTS
SELECT * FROM Booking;
SELECT * FROM Customer;
SELECT * FROM Payment;

-- 121. CONVERT CUSTOMER NAMES TO UPPERCASE
SELECT customer_id, UPPER(customer_name) AS Customer_Name
FROM Customer;

-- 122. DISPLAY CUSTOMER NAME LENGTH
SELECT customer_name, LENGTH(customer_name) AS Name_Length
FROM Customer;

-- 123. DISPLAY CURRENT DATE AND TIME
SELECT NOW() AS Current_Date_Time;

-- 124. DISPLAY MOVIE RELEASE YEAR
SELECT movie_name, YEAR(release_date) AS Release_Year
FROM Movie;

-- 125. DISPLAY SHOW DATE FORMATTED
SELECT show_id, DATE_FORMAT(show_date, '%d-%m-%Y') AS Formatted_Date
FROM `Show`;

-- 126. CONVERT MOVIE NAMES TO UPPERCASE
SELECT movie_name, UPPER(movie_name) AS Uppercase_Name
FROM Movie;

-- 127. CONVERT MOVIE NAMES TO LOWERCASE
SELECT movie_name, LOWER(movie_name) AS Lowercase_Name
FROM Movie;

-- 128. EXTRACT FIRST THREE CHARACTERS
SELECT movie_name, LEFT(movie_name, 3) AS Short_Name
FROM Movie;

-- 129. EXTRACT LAST THREE CHARACTERS
SELECT movie_name, RIGHT(movie_name, 3) AS Ending
FROM Movie;

-- 130. REMOVE EXTRA SPACES FROM CUSTOMER NAMES
SELECT TRIM(customer_name) AS Clean_Name
FROM Customer;

-- 131. DISPLAY CURRENT DATE
SELECT CURDATE() AS Current_Date;

-- 132. DISPLAY CURRENT TIME
SELECT CURTIME() AS Current_Time;

-- 133. CALCULATE DAYS SINCE MOVIE RELEASE
SELECT movie_name, DATEDIFF(CURDATE(), release_date) AS Days_Since_Release
FROM Movie;

-- 134. DISPLAY SHOW MONTH
SELECT show_id, MONTHNAME(show_date) AS Show_Month
FROM `Show`;

-- 135. DISPLAY SHOW DAY
SELECT show_id, DAYNAME(show_date) AS Show_Day
FROM `Show`;

-- 136. ROUND AVERAGE MOVIE DURATION
SELECT ROUND(AVG(duration_minutes), 2) AS Average_Duration
FROM Movie;

-- 137. CEILING OF AVERAGE TICKET PRICE
SELECT CEIL(AVG(ticket_price)) AS Average_Ticket_Price
FROM `Show`;

-- 138. FLOOR OF AVERAGE TICKET PRICE
SELECT FLOOR(AVG(ticket_price)) AS Average_Ticket_Price
FROM `Show`;

-- 139. ABSOLUTE DIFFERENCE BETWEEN TICKET PRICES
SELECT show_id, ABS(ticket_price - 250) AS Price_Difference
FROM `Show`;

-- 140. SQUARE ROOT OF TOTAL MOVIES
SELECT SQRT(COUNT(*)) AS Square_Root_Total_Movies
FROM Movie;

-- 141. COUNT TOTAL CUSTOMERS
SELECT COUNT(*) AS Total_Customers FROM Customer;

-- 142. COUNT TOTAL BOOKINGS
SELECT COUNT(*) AS Total_Bookings FROM Booking;

-- 143. CALCULATE TOTAL PAYMENT AMOUNT
SELECT SUM(amount) AS Total_Payments FROM Payment;

-- 144. FIND HIGHEST TICKET PRICE
SELECT MAX(ticket_price) AS Highest_Ticket_Price FROM `Show`;

-- 145. FIND LOWEST TICKET PRICE
SELECT MIN(ticket_price) AS Lowest_Ticket_Price FROM `Show`;

-- 146. FIND CUSTOMERS WITH LONG NAMES
SELECT customer_name
FROM Customer
WHERE LENGTH(customer_name) > 5;

-- 147. FIND MOVIES WITH RECENT RELEASES
SELECT movie_name, release_date
FROM Movie
WHERE release_date >= '2022-01-01';

-- 148. DISPLAY SHOWS WITH PREMIUM TICKET PRICES
SELECT show_id, ticket_price
FROM `Show`
WHERE ticket_price >= 300;

-- 149. DISPLAY CUSTOMERS REGISTERED IN 2026
SELECT customer_name, registered_date
FROM Customer
WHERE YEAR(registered_date) = 2026;

-- 150. DISPLAY BOOKINGS WITH AMOUNT ABOVE 500
SELECT booking_id, total_amount
FROM Booking
WHERE total_amount > 500;


-- 151. DISPLAY ALL CUSTOMER DETAILS
SELECT * FROM Customer;

-- 152. DISPLAY ALL MOVIE DETAILS
SELECT * FROM Movie;

-- 153. DISPLAY ALL CINEMA DETAILS
SELECT * FROM Cinema;

-- 154. DISPLAY ALL SCREEN DETAILS
SELECT * FROM Screen;

-- 155. DISPLAY ALL SEAT DETAILS
SELECT * FROM Seat;

-- 156. DISPLAY ALL SHOW DETAILS
SELECT * FROM `Show`;

-- 157. DISPLAY ALL BOOKING DETAILS
SELECT * FROM Booking;

-- 158. DISPLAY ALL BOOKING SEAT DETAILS
SELECT * FROM Booking_Seats;

-- 159. DISPLAY ALL PAYMENT DETAILS
SELECT * FROM Payment;

-- 160. DISPLAY COMPLETE BOOKING AND PAYMENT DETAILS
SELECT c.customer_name, m.movie_name, b.booking_id,
b.total_amount, b.booking_status, p.payment_method, p.payment_status
FROM Booking b
INNER JOIN Customer c ON b.customer_id = c.customer_id
INNER JOIN `Show` s ON b.show_id = s.show_id
INNER JOIN Movie m ON s.movie_id = m.movie_id
LEFT JOIN Payment p ON b.booking_id = p.booking_id;

-- 161. DISPLAY CONFIRMED BOOKINGS
SELECT * FROM Booking
WHERE booking_status = 'CONFIRMED';

-- 162. DISPLAY PENDING BOOKINGS
SELECT * FROM Booking
WHERE booking_status = 'PENDING';

-- 163. DISPLAY CANCELLED BOOKINGS
SELECT * FROM Booking
WHERE booking_status = 'CANCELLED';

-- 164. DISPLAY BOOKINGS IN DESCENDING ORDER
SELECT * FROM Booking
ORDER BY booking_date DESC;

-- 165. DISPLAY BOOKINGS ABOVE 500
SELECT * FROM Booking
WHERE total_amount > 500;

-- 166. COUNT BOOKINGS BY STATUS
SELECT booking_status, COUNT(*) AS Total_Bookings
FROM Booking
GROUP BY booking_status;

-- 167. TOTAL BOOKING AMOUNT BY CUSTOMER
SELECT c.customer_name, SUM(b.total_amount) AS Total_Amount
FROM Customer c
INNER JOIN Booking b ON c.customer_id = b.customer_id
GROUP BY c.customer_id, c.customer_name;

-- 168. DISPLAY CUSTOMERS WITH MULTIPLE BOOKINGS
SELECT c.customer_name, COUNT(b.booking_id) AS Total_Bookings
FROM Customer c
INNER JOIN Booking b ON c.customer_id = b.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(b.booking_id) > 1;

-- 169. DISPLAY LATEST BOOKING
SELECT * FROM Booking
ORDER BY booking_date DESC
LIMIT 1;

-- 170. DISPLAY HIGHEST BOOKING AMOUNT
SELECT * FROM Booking
ORDER BY total_amount DESC
LIMIT 1;

-- 171. DISPLAY ALL SUCCESSFUL PAYMENTS
SELECT * FROM Payment
WHERE payment_status = 'PAID';

-- 172. DISPLAY PENDING PAYMENTS
SELECT * FROM Payment
WHERE payment_status = 'PENDING';

-- 173. DISPLAY FAILED PAYMENTS
SELECT * FROM Payment
WHERE payment_status = 'FAILED';

-- 174. DISPLAY PAYMENTS BY METHOD
SELECT payment_method, COUNT(*) AS Total_Payments
FROM Payment
GROUP BY payment_method;

-- 175. CALCULATE TOTAL PAID AMOUNT
SELECT SUM(amount) AS Total_Paid
FROM Payment
WHERE payment_status = 'PAID';

-- 176. FIND AVERAGE PAYMENT AMOUNT
SELECT AVG(amount) AS Average_Payment
FROM Payment;

-- 177. DISPLAY LATEST PAYMENT
SELECT * FROM Payment
ORDER BY payment_date DESC
LIMIT 1;

-- 178. DISPLAY HIGHEST PAYMENT
SELECT * FROM Payment
ORDER BY amount DESC
LIMIT 1;

-- 179. DISPLAY BOOKINGS WITHOUT PAYMENT
SELECT b.booking_id, b.total_amount
FROM Booking b
LEFT JOIN Payment p ON b.booking_id = p.booking_id
WHERE p.payment_id IS NULL;

-- 180. DISPLAY PAYMENT AND CUSTOMER DETAILS
SELECT p.payment_id, c.customer_name, p.amount,
p.payment_method, p.payment_status
FROM Payment p
INNER JOIN Booking b ON p.booking_id = b.booking_id
INNER JOIN Customer c ON b.customer_id = c.customer_id;