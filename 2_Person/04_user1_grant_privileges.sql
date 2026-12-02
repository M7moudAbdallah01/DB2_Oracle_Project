-- Run as USER1 after creating the tables and sequences.
-- These are object privileges needed by USER2.

GRANT INSERT, UPDATE, SELECT ON Tickets TO USER2;
GRANT UPDATE, SELECT ON Movies TO USER2;
GRANT SELECT ON Customers TO USER2;
GRANT SELECT ON seq_tickets TO USER2;

-- CREATE SESSION is a system privilege and belongs in the DBA/account setup part.
-- Do not run the CREATE SESSION grant here unless USER1 was explicitly given
-- that system privilege WITH ADMIN OPTION.
