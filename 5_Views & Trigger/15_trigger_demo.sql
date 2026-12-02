-- Test INSERT

-- Run as USER2.
INSERT INTO USER1.Tickets
    (TicketID, CustomerID, MovieID, ShowDate, Price, Status)
VALUES
    (USER1.seq_tickets.NEXTVAL, 1, 1, SYSDATE, 100, 'VALID');

COMMIT;

-- Test UPDATE
UPDATE USER1.Tickets
SET Status = 'CANCELLED'
WHERE TicketID = (
    SELECT MAX(TicketID) FROM USER1.Tickets
);

COMMIT;


-- Run as USER1.
SELECT * FROM Tickets_LOG ORDER BY LogID;
