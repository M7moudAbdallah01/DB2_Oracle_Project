
CREATE OR REPLACE FUNCTION fn_avg_price_by_genre(
    p_genre IN VARCHAR2
)
RETURN NUMBER
IS
    v_avg_price NUMBER;
BEGIN
    SELECT NVL(ROUND(AVG(t.price), 2), 0)
    INTO v_avg_price
    FROM tickets t
    JOIN movies m
        ON t.movieid = m.movieid
    WHERE UPPER(m.genre) = UPPER(p_genre)
      AND UPPER(t.status) <> 'CANCELLED';

    RETURN v_avg_price;
END;
/

CREATE OR REPLACE FUNCTION fn_customer_spending(
    p_customer_id IN NUMBER
)
RETURN NUMBER
IS
    v_total_spending NUMBER;
BEGIN
    SELECT NVL(SUM(price), 0)
    INTO v_total_spending
    FROM tickets
    WHERE customerid = p_customer_id
      AND UPPER(status) <> 'CANCELLED';

    RETURN v_total_spending;
END;
/

CREATE OR REPLACE FUNCTION fn_most_watched_movie
RETURN VARCHAR2
IS
    v_movie_title VARCHAR2(200);
BEGIN
    SELECT title
    INTO v_movie_title
    FROM (
        SELECT m.title, COUNT(t.ticketid) AS ticket_count
        FROM movies m
        JOIN tickets t
            ON m.movieid = t.movieid
        WHERE UPPER(t.status) <> 'CANCELLED'
        GROUP BY m.movieid, m.title
        ORDER BY ticket_count DESC, m.movieid ASC
    )
    WHERE ROWNUM = 1;

    RETURN v_movie_title;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN NULL;
END;
/
