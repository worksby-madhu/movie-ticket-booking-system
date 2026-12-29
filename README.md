Movie Ticket Booking System
A relational database project built using MySQL 8.x to manage the core data and operations of a movie ticket booking system. The project demonstrates database design, table relationships, SQL queries, constraints, views, stored procedures, triggers, indexes, and transaction handling.
Project Overview
The database stores information about customers, movies, cinemas, screens, seats, shows, bookings, booked seats, and payments. It uses primary keys and foreign keys to define relationships and constraints to maintain data integrity.

This repository contains the SQL implementation and supporting project materials. It is a database project; it does not represent a deployed movie-booking website or application.
Technology
- DBMS: MySQL 8.x
- Language: SQL
- Recommended tool: MySQL Workbench
Database Structure
Database name: movie_ticket_booking

The project contains nine tables:
Table	Purpose
Customer	Stores customer details and registration information.
Movie	Stores movie names, genres, languages, durations, and release dates.
Cinema	Stores cinema details and locations.
Screen	Stores screens associated with cinemas.
Seat	Stores seats associated with screens.
Show	Stores movie show schedules, screens, dates, times, and ticket prices.
Booking	Stores customer bookings and their amounts and statuses.
Booking_Seats	Connects bookings with the seats included in them.
Payment	Stores payment amounts, dates, methods, and statuses for bookings.
Main relationships
- One customer can have multiple bookings.
- One cinema can have multiple screens.
- One screen can have multiple seats and shows.
- One movie can have multiple shows.
- One show can have multiple bookings.
- One booking can contain multiple seats through Booking_Seats.
- Each booking can have one payment record.
SQL Concepts Demonstrated
The script includes examples of:
- Database and table creation
- Primary keys and foreign keys
- NOT NULL, UNIQUE, DEFAULT, and CHECK constraints
- Inserting, updating, and deleting records
- Filtering, sorting, and limiting query results
- Aggregate functions: COUNT, SUM, AVG, MIN, and MAX
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- Subqueries, EXISTS, and NOT EXISTS
- Conditional expressions using CASE
- Altering table structures
- Views
- Stored procedures
- Triggers
- Indexes
- Transactions, savepoints, commits, and rollbacks
- String, date, and mathematical functions
Views
The script creates the following views:
1. Movie_Details
2. Customer_Bookings
3. Payment_Details
4. Cinema_Screen_Details
5. Movie_Show_Details
Stored Procedures
- GetAllMovies()
- GetAllCustomers()
- GetCustomerBookings(IN p_customer_id INT)
- GetMovieShows(IN p_movie_id INT)
- GetPaymentDetails(IN p_booking_id INT)
Triggers
Trigger	Purpose
Check_Payment_Amount	Rejects a negative payment amount on insert.
Check_Ticket_Price	Rejects a ticket price that is zero or less on insert.
Check_Booking_Amount	Rejects a booking amount that is zero or less on insert.
Set_Payment_Date	Sets the payment date when it is not supplied.
Update_Booking_Status	Sets the related booking status to CONFIRMED when a payment is updated to PAID.
Indexes
The script creates indexes on:
- Customer(customer_name)
- Movie(movie_name)
- Cinema(city)
- Booking(booking_status)
- Show(show_date)
How to Run
1. Install and open MySQL Workbench, or another MySQL 8.x client.
2. Create the database if it does not already exist:
   CREATE DATABASE movie_ticket_booking;
3. Select the database:
   USE movie_ticket_booking;
4. Open the project's .sql script.
5. Execute the script in order, from the table creation section through the final queries.
6. Review the output of the SELECT statements to verify the inserted records and query results.
Important: Run the script against a fresh database. It creates tables, views, procedures, triggers, and indexes with fixed names, so running it again in a database where these objects already exist may produce “already exists” errors. The script also changes the Customer.city column name to customer_city; execute the sections in their intended order.
Supporting Project Materials
- Project Presentation
- Project Documentation
- Supporting Project File
Learning Outcomes
This project provided practical experience in designing a relational database, defining relationships between tables, writing SQL queries for different requirements, and using database objects such as views, procedures, triggers, and indexes. It also demonstrates transaction handling and data-integrity constraints in MySQL.
Author: Madhu Lakshmi Subhadra Villa
