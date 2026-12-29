# Movie Ticket Booking System

**A MySQL-based database project for managing movies, cinemas, screens, shows, seats, bookings, and payments.**

Movie Ticket Booking System is a relational database project developed using MySQL 8.x. It demonstrates how a movie-ticket booking platform can organize and manage customer information, movie details, cinema locations, screens, seats, show schedules, bookings, and payment records through a structured database.

The project focuses on database design and SQL operations, including table relationships, constraints, joins, subqueries, views, stored procedures, triggers, indexes, and transaction management.

## Project Overview

A movie-ticket booking system requires a well-structured database to maintain relationships between customers, movies, cinemas, screens, seats, shows, bookings, and payments.

This project demonstrates how SQL can be used to:

- Store and manage customer information
- Maintain movie and cinema details
- Organize screens and seats within cinemas
- Manage movie show schedules and ticket prices
- Record customer bookings and selected seats
- Maintain payment details and payment statuses
- Retrieve meaningful information using SQL queries

## Project Demo

Watch the complete demonstration of the Movie Ticket Booking System:

[▶ Watch Movie Ticket Booking System – Demo Video](https://drive.google.com/file/d/1Ida329C-nEpdXmdIc3rQj5zSK3xCcBzz/view?usp=drive_link)

The demo covers the database structure, table creation, sample data, SQL queries, joins, views, stored procedures, triggers, and practical database operations.

## Project Presentation

View the project presentation for an overview of the system, its objectives, database design, table relationships, and SQL concepts:

[📊 View Movie Ticket Booking System – Project PPT](https://docs.google.com/presentation/d/1csvsp3B4dkM2jmgyvbzuxumZw35LToPW/edit?usp=drive_link)

## Project Documentation

Explore the detailed project documentation covering the database design, table descriptions, relationships, SQL concepts, and implementation:

[📄 View Movie Ticket Booking System – Project Documentation](https://docs.google.com/document/d/17ZaZ5Ay23ow3n5jyiBh4rQSmyenFTp7f/edit?usp=drive_link)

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
- Associate bookings with multiple seats using a bridge table

### Payment Management

- Store payment amounts, dates, methods, and statuses
- Associate payment records with bookings
- Use triggers for payment validation and booking-status updates

## Technologies Used

| Category | Technologies |
|---|---|
| Database Management System | MySQL 8.x |
| Query Language | SQL |
| Database Concepts | Relational Database Design, Primary Keys, Foreign Keys |
| Development Tool | MySQL Workbench |
| Version Control | Git, GitHub |
| Documentation | Google Docs |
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
| `Show` |
