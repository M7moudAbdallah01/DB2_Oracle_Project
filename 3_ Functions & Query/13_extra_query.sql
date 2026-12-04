SELECT m.movieid,
       m.title,
       TO_CHAR(t.showdate, 'YYYY-MM-DD HH24:MI') AS show_time,
       m.showcapacity AS capacity,
       COUNT(t.ticketid) AS seats_taken,
       m.showcapacity - COUNT(t.ticketid) AS seats_remaining,
       SUM(t.price) AS revenue
FROM movies m
JOIN tickets t
    ON m.movieid = t.movieid
WHERE UPPER(t.status) <> 'CANCELLED'
GROUP BY m.movieid,
         m.title,
         m.showcapacity,
         t.showdate
ORDER BY m.movieid, t.showdate;
