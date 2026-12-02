-- Run as USER1

-- View 1: Ticket Details
CREATE OR REPLACE VIEW V_Tickets_DETAILS AS
SELECT
    T.TicketID,
    C.Name AS Customer_Name,
    M.Title AS Movie_Title,
    M.Genre,
    T.ShowDate,
    T.Price,
    T.Status
FROM Tickets T
JOIN Customers C
    ON T.CustomerID = C.CustomerID
JOIN Movies M
    ON T.MovieID = M.MovieID;

-- View 2: Tickets Summary by Genre
CREATE OR REPLACE VIEW V_Tickets_SUMMARY AS
SELECT
    M.Genre,
    COUNT(T.TicketID) AS Tickets_Count,
    NVL(SUM(T.Price), 0) AS Total_Price
FROM Movies M
JOIN Tickets T
    ON M.MovieID = T.MovieID
GROUP BY M.Genre;

-- Check Views
SELECT view_name
FROM user_views
WHERE view_name IN (
    'V_TICKETS_DETAILS',
    'V_TICKETS_SUMMARY'
);

-- Display Details
SELECT * FROM V_Tickets_DETAILS;

-- Display Summary
SELECT * FROM V_Tickets_SUMMARY;