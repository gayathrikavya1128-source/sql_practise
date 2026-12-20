CREATE DATABASE IF NOT EXISTS SQL_Practice;
USE SQL_Practice;

CREATE TABLE MovieBookings (
    BookingID INT PRIMARY KEY,
    MovieName VARCHAR(50),
    Genre VARCHAR(30),
    Tickets INT,
    TicketPrice INT,
    PaymentMode VARCHAR(20),
    Status VARCHAR(20),
    Rating DECIMAL(2,1)
);

INSERT INTO MovieBookings VALUES
(401, 'Leo', 'Action', 4, 250, 'UPI', 'Confirmed', 4.5),
(402, 'Jailer', 'Action', 2, 300, 'Card', 'Confirmed', 4.7),
(403, 'Good Night', 'Comedy', 3, 180, 'Cash', 'Cancelled', NULL),
(404, 'Vikram', 'Action', 5, 280, 'UPI', 'Confirmed', 4.9),
(405, 'Love Today', 'Romance', 2, 200, 'UPI', 'Pending', NULL),
(406, 'Doctor', 'Comedy', 6, 220, 'Card', 'Confirmed', 4.3),
(407, 'Master', 'Action', 1, 250, 'Cash', 'Confirmed', 4.1),
(408, 'Dada', 'Romance', 4, 190, 'Card', 'Pending', NULL),
(409, 'Don', 'Comedy', 3, 210, 'UPI', 'Confirmed', 4.2),
(410, 'Kaithi', 'Thriller', 5, 260, 'UPI', 'Confirmed', 4.8);

SELECT *
FROM MovieBookings
WHERE Genre IN ('Action', 'Thriller')
AND Status = 'Confirmed'
AND Tickets BETWEEN 2 AND 5
AND TicketPrice > 200
AND PaymentMode <> 'Cash';

SELECT
    MovieName,
    Tickets,
    TicketPrice,
    Tickets * TicketPrice AS Total_Amount
FROM MovieBookings
WHERE Status = 'Confirmed'
ORDER BY Total_Amount DESC
LIMIT 3;

SELECT
    SUM(Tickets) AS Total_Tickets_Sold,
    SUM(Tickets * TicketPrice) AS Total_Revenue,
    AVG(TicketPrice) AS Average_Ticket_Price,
    MIN(TicketPrice) AS Minimum_Ticket_Price,
    MAX(TicketPrice) AS Maximum_Ticket_Price
FROM MovieBookings
WHERE Status = 'Confirmed'
AND PaymentMode IN ('UPI', 'Card');

SELECT *
FROM MovieBookings
WHERE (MovieName LIKE '%a%' OR LENGTH(MovieName) = 3)
AND Rating IS NOT NULL
AND Genre <> 'Romance'
ORDER BY Rating DESC;

SELECT *
FROM MovieBookings
WHERE Status = 'Confirmed'
AND Tickets >= 4
AND PaymentMode = 'UPI'
AND Rating > 4.5;
SET SQL_SAFE_UPDATES = 0;
UPDATE MovieBookings
SET TicketPrice = TicketPrice * 0.80
WHERE BookingID IN (404, 410)
AND Status = 'Confirmed'
AND Tickets >= 4
AND PaymentMode = 'UPI'
AND Rating > 4.5;
SELECT BookingID, MovieName, TicketPrice
FROM MovieBookings
WHERE BookingID IN (404, 410);

INSERT INTO MovieBookings
VALUES (411, 'Amaran', 'Action', 3, 280, 'UPI', 'Pending', NULL);
SELECT
    BookingID,
    MovieName,
    Tickets,
    TicketPrice,
    Tickets * TicketPrice AS Total_Amount
FROM MovieBookings
WHERE Status = 'Pending'
AND Tickets * TicketPrice > 500;