-- Run as USER2.
-- USER1 owns the table and sequence, so use the owner-qualified names.
-- These sample rows assume MovieID and CustomerID are 1 through 5.

INSERT INTO USER1.Tickets
    (TicketID, MovieID, CustomerID, ShowDate, Price, Status)
VALUES
    (USER1.seq_tickets.NEXTVAL, 1, 1,
     TO_DATE('01-12-2026 18:00', 'DD-MM-YYYY HH24:MI'),
     150, 'VALID');

INSERT INTO USER1.Tickets
    (TicketID, MovieID, CustomerID, ShowDate, Price, Status)
VALUES
    (USER1.seq_tickets.NEXTVAL, 1, 2,
     TO_DATE('01-12-2026 18:00', 'DD-MM-YYYY HH24:MI'),
     150, 'USED');

INSERT INTO USER1.Tickets
    (TicketID, MovieID, CustomerID, ShowDate, Price, Status)
VALUES
    (USER1.seq_tickets.NEXTVAL, 2, 3,
     TO_DATE('01-12-2026 21:00', 'DD-MM-YYYY HH24:MI'),
     120, 'VALID');

INSERT INTO USER1.Tickets
    (TicketID, MovieID, CustomerID, ShowDate, Price, Status)
VALUES
    (USER1.seq_tickets.NEXTVAL, 2, 4,
     TO_DATE('01-12-2026 21:00', 'DD-MM-YYYY HH24:MI'),
     120, 'CANCELLED');

INSERT INTO USER1.Tickets
    (TicketID, MovieID, CustomerID, ShowDate, Price, Status)
VALUES
    (USER1.seq_tickets.NEXTVAL, 3, 5,
     TO_DATE('02-12-2026 18:00', 'DD-MM-YYYY HH24:MI'),
     100, 'VALID');

COMMIT;
