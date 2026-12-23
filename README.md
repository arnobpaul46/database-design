# B8A3 – EventHive

## Project Overview

EventHive is an event management and ticket booking database assignment using PostgreSQL.

This assignment focuses on writing SQL queries to retrieve booking information, identify events without booking history, find available tech events, and generate ticket sales and revenue reports.

## Database

PostgreSQL

## Tables

The database uses three tables:

- **users:** Stores user and organizer information.
- **events:** Stores event details.
- **bookings:** Stores ticket booking information.

## SQL Queries

### Query 1: Booking History
Retrieves booking details, attendee names, event information, ticket quantities, total prices, and booking statuses using INNER JOIN.

### Query 2: Events with No Booking History
Finds events that have never received any bookings using NOT EXISTS.

### Query 3: Available Tech Events
Finds tech events with available seats that start on or after the specified date and time.

### Query 4: Ticket Sales and Revenue
Calculates confirmed bookings, total tickets sold, and revenue using COUNT(), SUM(), GROUP BY, and HAVING.

## How to Run

1. Create a PostgreSQL database.
2. Execute the SQL queries from `queries.sql`.
3. View the results in your PostgreSQL client.

## Assignment Information

- **Assignment:** B8A3
- **Project Name:** EventHive
- **Database:** PostgreSQL