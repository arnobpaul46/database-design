-- B8A3 - EventHive
-- Database: PostgreSQL
-- Tables used: users, events, bookings


-- Query 1: Booking History
-- Return the booking ID, attendee’s name, event ID, event title, ticket quantity, original booking total, and status for every booking. Include cancelled bookings and order by booking ID from lowest to highest.
-- Include cancelled bookings.
-- Order by booking ID from lowest to highest.
-- Use INNER JOIN across all three tables.
--
-- ****Required columns:
-- booking_id, attendee_name, event_id, event_title,
-- tickets_booked, total_price, status

SELECT
    b.id AS booking_id,
    u.name AS attendee_name,
    e.id AS event_id,
    e.title AS event_title,
    b.tickets_booked,
    b.total_price,
    b.status
FROM bookings AS b
INNER JOIN users AS u
    ON b.attendee_id = u.id
INNER JOIN events AS e
    ON b.event_id = e.id
ORDER BY b.id ASC;


-- Query 2: Events with No Booking History
-- Find events that have never received a booking.
-- An event with only cancelled bookings still has booking history.
--Return the event ID, title, and category in ascending event ID order.
-- Use NOT EXISTS..

-- ****Required columns:
-- event_id, title, category

SELECT
    e.id AS event_id,
    e.title,
    e.category
FROM events AS e
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings AS b
    WHERE b.event_id = e.id
)
ORDER BY e.id ASC;


-- Query 3: Available Tech Events
-- Find events in the tech category that have at least one available seat and start on or after 1 February 2027 at 09:00 in Dhaka (2027-02-01 09:00:00+06).
--Use this fixed cutoff even if you run the query on another day.
--Return the event ID, title, available seats, and price. Sort by start time, then event ID, both ascending.
-- Use WHERE, AND, and ORDER BY.
-- ****Required columns:
-- event_id, title, available_seats, price

SELECT
    e.id AS event_id,
    e.title,
    e.available_seats,
    e.price
FROM events AS e
WHERE e.category = 'tech'
    AND e.available_seats >= 1
    AND e.date >= TIMESTAMPTZ '2027-02-01 09:00:00+06'
ORDER BY e.date ASC, e.id ASC;


-- Query 4: Ticket Sales and Revenue
-- Report only events with more than two confirmed bookings.
--For each qualifying event, show its ID, title, number of confirmed bookings, total tickets sold, and revenue from confirmed bookings.
--Keep events with the same title separate. 
--Show the highest revenue first.If two events have the same revenue, show the smaller event ID first.
-- Use WHERE, GROUP BY, HAVING, COUNT, and SUM.
--****Required columns:
-- event_id, title, confirmed_bookings, tickets_sold, revenue

SELECT
    e.id AS event_id,
    e.title,
    COUNT(b.id) AS confirmed_bookings,
    SUM(b.tickets_booked) AS tickets_sold,
    SUM(b.total_price) AS revenue
FROM events AS e
INNER JOIN bookings AS b
    ON e.id = b.event_id
WHERE b.status = 'confirmed'
GROUP BY e.id, e.title
HAVING COUNT(b.id) > 2
ORDER BY revenue DESC, e.id ASC;

