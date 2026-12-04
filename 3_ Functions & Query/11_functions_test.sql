SELECT fn_avg_price_by_genre('Action') AS avg_action,
       fn_avg_price_by_genre('Sci-Fi') AS avg_scifi,
       fn_avg_price_by_genre('Horror') AS avg_horror,
       fn_avg_price_by_genre('Comedy') AS avg_comedy_all_cancelled,
       fn_avg_price_by_genre('Western') AS avg_unknown_genre
FROM dual;


SELECT fn_customer_spending(1) AS spend_c1,
       fn_customer_spending(2) AS spend_c2,
       fn_customer_spending(4) AS spend_c4_cancelled_only,
       fn_customer_spending(6) AS spend_c6_no_tickets
FROM dual;


SELECT fn_most_watched_movie AS most_watched
FROM dual;
