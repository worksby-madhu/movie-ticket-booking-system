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

