-- Run as USER1: create the project tables.

CREATE TABLE Movies (
    MovieID NUMBER,
    Title VARCHAR2(100) NOT NULL,
    Genre VARCHAR2(50) NOT NULL,
    TicketPrice NUMBER(8,2) NOT NULL,
    ShowCapacity NUMBER NOT NULL,

    CONSTRAINT pk_movies PRIMARY KEY (MovieID),
    CONSTRAINT chk_movie_price CHECK (TicketPrice > 0),
    CONSTRAINT chk_movie_capacity CHECK (ShowCapacity > 0)
);

CREATE TABLE Customers (
    CustomerID NUMBER,
    Name VARCHAR2(100) NOT NULL,
    Phone VARCHAR2(20),

    CONSTRAINT pk_customers PRIMARY KEY (CustomerID),
    CONSTRAINT uq_customer_phone UNIQUE (Phone)
);

CREATE TABLE Tickets (
    TicketID NUMBER,
    MovieID NUMBER NOT NULL,
    CustomerID NUMBER NOT NULL,
    ShowDate DATE NOT NULL,
    Price NUMBER(8,2) NOT NULL,
    Status VARCHAR2(20) DEFAULT 'VALID' NOT NULL,

    CONSTRAINT pk_tickets PRIMARY KEY (TicketID),
    CONSTRAINT fk_ticket_movie
        FOREIGN KEY (MovieID) REFERENCES Movies(MovieID),
    CONSTRAINT fk_ticket_customer
        FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    CONSTRAINT chk_ticket_price CHECK (Price > 0),
    CONSTRAINT chk_ticket_status
        CHECK (Status IN ('VALID', 'USED', 'CANCELLED'))
);

CREATE TABLE Tickets_LOG (
    LogID NUMBER,
    TicketID NUMBER NOT NULL,
    ActionType VARCHAR2(20) NOT NULL,
    ActionTime TIMESTAMP DEFAULT SYSTIMESTAMP NOT NULL,

    CONSTRAINT pk_tickets_log PRIMARY KEY (LogID),
    CONSTRAINT chk_log_action CHECK (ActionType IN ('INSERT', 'UPDATE'))
);




