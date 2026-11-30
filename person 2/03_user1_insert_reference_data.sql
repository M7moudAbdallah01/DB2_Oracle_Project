-- Run as USER1: insert the reference Movies and Customers data.

INSERT INTO Movies (MovieID, Title, Genre, TicketPrice, ShowCapacity)
VALUES (seq_movies.NEXTVAL, 'Interstellar', 'Sci-Fi', 150, 3);

INSERT INTO Movies (MovieID, Title, Genre, TicketPrice, ShowCapacity)
VALUES (seq_movies.NEXTVAL, 'Inception', 'Sci-Fi', 120, 2);

INSERT INTO Movies (MovieID, Title, Genre, TicketPrice, ShowCapacity)
VALUES (seq_movies.NEXTVAL, 'Titanic', 'Romance', 100, 5);

INSERT INTO Movies (MovieID, Title, Genre, TicketPrice, ShowCapacity)
VALUES (seq_movies.NEXTVAL, 'Joker', 'Drama', 130, 4);

INSERT INTO Movies (MovieID, Title, Genre, TicketPrice, ShowCapacity)
VALUES (seq_movies.NEXTVAL, 'Avatar', 'Action', 160, 5);

INSERT INTO Customers (CustomerID, Name, Phone)
VALUES (seq_customers.NEXTVAL, 'Ahmed Mohamed', '01011111111');

INSERT INTO Customers (CustomerID, Name, Phone)
VALUES (seq_customers.NEXTVAL, 'Mohamed Ali', '01022222222');

INSERT INTO Customers (CustomerID, Name, Phone)
VALUES (seq_customers.NEXTVAL, 'Omar Hassan', '01033333333');

INSERT INTO Customers (CustomerID, Name, Phone)
VALUES (seq_customers.NEXTVAL, 'Ali Mahmoud', '01044444444');

INSERT INTO Customers (CustomerID, Name, Phone)
VALUES (seq_customers.NEXTVAL, 'Youssef Samir', '01055555555');

COMMIT;
