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