# Movie Ticket Booking System

**A MySQL-based database project for managing movies, cinemas, screens, shows, seats, bookings, and payments.**

The Movie Ticket Booking System is a relational database project developed using MySQL 8.x. It demonstrates how a movie-ticket booking platform can organize and manage customer information, movie details, cinema locations, screens, seats, show schedules, bookings, and payment records through a structured database.

The project focuses on database design and SQL operations, including table relationships, constraints, joins, subqueries, views, stored procedures, triggers, indexes, and transaction management.

## Project Overview

A movie-ticket booking system requires a well-structured database to maintain relationships between customers, movies, cinemas, screens, seats, shows, bookings, and payments.

This project provides a database structure to:

- Store and manage customer information
- Maintain movie and cinema details
- Organize screens and seats within cinemas
- Store movie show schedules and ticket prices
- Record customer bookings and selected seats
- Maintain payment details and payment status
- Retrieve useful information through SQL queries and database objects

##Project Resources

🎥 Project Demo
▶ Watch Movie Ticket Booking System – Demo

A walkthrough of the project demonstrating the database structure, SQL operations, table relationships, and practical queries.
📊 Project Presentation
View Movie Ticket Booking System – PPT

Provides an overview of the project, its objectives, database design, tables, relationships, and SQL concepts implemented.
📄 Project Documentation
View Movie Ticket Booking System – Documentation

Contains detailed project information, including business requirements, database structure, table descriptions, relationships, and SQL implementation.

## Features

### Customer Management
- Store customer names, email addresses, phone numbers, and cities
- Maintain customer registration dates
- Retrieve customer details and booking history

### Movie Management
- Store movie names, genres, languages, durations, and release dates
- Retrieve movie information using filtering and sorting queries

### Cinema, Screen & Seat Management
- Maintain cinema names, cities, and addresses
- Associate multiple screens with a cinema
- Store seat numbers and seat types for each screen

### Show Management
- Associate movies with screens
- Store show dates, show times, and ticket prices
- Retrieve show details based on movies and screens

### Booking Management
- Record customer bookings for scheduled shows
- Store booking dates, total amounts, and booking statuses
- Use a bridge table to associate bookings with multiple seats

### Payment Management
- Store payment amounts, dates, methods, and statuses
- Associate payment records with bookings
- Use triggers for payment-related validation and booking-status updates

## Technologies Used

| Category | Technologies |
|---|---|
| Database Management System | MySQL 8.x |
| Query Language | SQL |
| Database Concepts | Relational Database Design, Primary Keys, Foreign Keys |
| Development Tools | MySQL Workbench |
| Documentation | GitHub, Google Docs |
| Presentation | Google Slides |

## Database Structure

The project contains **9 relational tables**:

| Table | Description |
|---|---|
| `Customer` | Stores customer details |
| `Movie` | Stores movie information |
| `Cinema` | Stores cinema details and locations |
| `Screen` | Stores screens associated with cinemas |
| `Seat` | Stores seats associated with screens |
| `Show` | Stores movie show schedules and ticket prices |
| `Booking` | Stores customer booking details |
| `Booking_Seats` | Connects bookings with the seats selected for them |
| `Payment` | Stores payment information for bookings |

### Table Relationships

- One customer can have many bookings.
- One cinema can have many screens.
- One screen can have many seats and many shows.
- One movie can have many shows.
- One show can have many bookings.
- One booking can contain multiple seats through `Booking_Seats`.
- One booking can have one associated payment record.

`Booking_Seats` acts as a bridge table between `Booking` and `Seat`, allowing a booking to include multiple seats.

## SQL Concepts Demonstrated

The project covers the following SQL concepts:

### Database & Table Operations
- `CREATE DATABASE`
- `USE`
- `CREATE TABLE`
- `ALTER TABLE`
- `DROP TABLE`

### Constraints
- `PRIMARY KEY`
- `FOREIGN KEY`
- `NOT NULL`
- `UNIQUE`
- `DEFAULT`
- `CHECK`

### Data Manipulation
- `INSERT`
- `UPDATE`
- `DELETE`

### Data Retrieval
- `SELECT`
- `WHERE`
- `DISTINCT`
- `ORDER BY`
- `LIMIT`

### Aggregate Functions
- `COUNT()`
- `SUM()`
- `AVG()`
- `MIN()`
- `MAX()`

### Advanced Queries
- `GROUP BY`
- `HAVING`
- `INNER JOIN`
- `LEFT JOIN`
- Subqueries
- `EXISTS`
- `NOT EXISTS`
- `CASE`

### Database Objects
- Views
- Stored Procedures
- Triggers
- Indexes

### Transaction Management
- `START TRANSACTION`
- `SAVEPOINT`
- `COMMIT`
- `ROLLBACK`

### SQL Functions
- String functions
- Date functions
- Mathematical functions

## Views

The project includes the following views to simplify retrieval of related information:

| View | Description |
|---|---|
| `Movie_Details` | Displays movie-related details |
| `Customer_Bookings` | Displays customer booking information |
| `Payment_Details` | Displays booking and payment information |
| `Cinema_Screen_Details` | Displays cinema and screen information |
| `Movie_Show_Details` | Displays movie and show information |

## Stored Procedures

The following stored procedures are included:

| Procedure | Description |
|---|---|
| `GetAllMovies()` | Retrieves all movie records |
| `GetAllCustomers()` | Retrieves all customer records |
| `GetCustomerBookings(IN p_customer_id INT)` | Retrieves bookings for a specified customer |
| `GetMovieShows(IN p_movie_id INT)` | Retrieves shows for a specified movie |
| `GetPaymentDetails(IN p_booking_id INT)` | Retrieves payment details for a specified booking |

## Triggers

The project uses triggers to apply validation and automate selected database operations.

| Trigger | Purpose |
|---|---|
| `Check_Payment_Amount` | Prevents negative payment amounts during insertion |
| `Check_Ticket_Price` | Prevents non-positive ticket prices during insertion |
| `Check_Booking_Amount` | Prevents non-positive booking amounts during insertion |
| `Set_Payment_Date` | Sets the payment date when it is `NULL` |
| `Update_Booking_Status` | Updates the booking status to `CONFIRMED` when the payment status becomes `PAID` |

## Indexes

The following indexes are created to support searches on selected columns:

- `idx_customer_name`
- `idx_movie_name`
- `idx_cinema_city`
- `idx_booking_status`
- `idx_show_date`

## Getting Started

### Prerequisites

- MySQL 8.x
- MySQL Workbench (recommended)
- Git (optional, for cloning the repository)

### Running the Project

1. Clone the repository:

   ```bash
   git clone <your-repository-url>
   ```

2. Open MySQL Workbench and connect to your MySQL server.

3. Create the database if it does not already exist:

   ```sql
   CREATE DATABASE movie_ticket_booking;
   ```

4. Select the database:

   ```sql
   USE movie_ticket_booking;
   ```

5. Open the project SQL script in MySQL Workbench.

6. Execute the script sequentially, following the order of the sections.

7. Verify the tables and records:

   ```sql
   SHOW TABLES;

   SELECT * FROM Customer;
   SELECT * FROM Movie;
   SELECT * FROM Cinema;
   SELECT * FROM `Show`;
   ```

**Note:** Run the script in the intended order on a fresh database. Some sections create database objects with fixed names, so rerunning the complete script may produce "already exists" errors. The script also alters the `Customer` table, so execute its sections sequentially.

## Learning Outcomes

Through this project, I gained practical experience in:

- Designing a relational database based on project requirements
- Identifying entities and defining table relationships
- Implementing primary keys, foreign keys, and constraints
- Writing SQL queries to retrieve and manipulate data
- Using joins, aggregate functions, and subqueries
- Creating views and stored procedures
- Implementing triggers for validation and automated updates
- Creating indexes and working with transactions
- Organizing a database project into structured SQL sections

## Future Enhancements

- Develop a frontend application for customer interaction
- Add application-level authentication and user roles
- Implement real-time seat availability management
- Integrate a payment gateway in an application layer
- Build reporting dashboards for booking and revenue analysis

## Limitations

- This project focuses on the MySQL database layer; it does not include a connected frontend application.
- Payment records are stored in the database; no live payment gateway is integrated.
- Seat selection and booking operations are represented through relational records and SQL operations, not a live booking interface.

## Contributing

Suggestions and improvements are welcome.

1. Fork the repository.
2. Create a feature branch.
3. Make your changes.
4. Commit with a descriptive message.
5. Submit a pull request.

## Author

**Madhu Lakshmi Subhadra Villa**

GitHub: [worksby-madhu](https://github.com/worksby-madhu)

---

*Movie Ticket Booking System — Practising relational database design and SQL through a real-world use case.*
