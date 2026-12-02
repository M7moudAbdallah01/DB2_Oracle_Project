-- Run as USER1

CREATE OR REPLACE TRIGGER trg_tickets_log
AFTER INSERT OR UPDATE ON Tickets
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        INSERT INTO Tickets_LOG
            (LogID, TicketID, ActionType)
        VALUES
            (seq_tickets_log.NEXTVAL, :NEW.TicketID, 'INSERT');

    ELSIF UPDATING THEN
        INSERT INTO Tickets_LOG
            (LogID, TicketID, ActionType)
        VALUES
            (seq_tickets_log.NEXTVAL, :NEW.TicketID, 'UPDATE');
    END IF;
END;
/

