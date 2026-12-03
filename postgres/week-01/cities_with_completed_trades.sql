-- Problem: Cities With Completed Trades
-- Platform: DataLemur (Robinhood)
-- Link: https://datalemur.com/questions/completed-trades
-- Concept: JOIN + WHERE + GROUP BY + ORDER BY/LIMIT
-- What I learned: Top-N: filter, aggregate, sort by the aggregate and LIMIT.
-- Dialect: PostgreSQL

SELECT users.city, COUNT(trades.order_id) AS total_orders
FROM trades
INNER JOIN users
  ON users.user_id = trades.user_id
WHERE trades.status = 'Completed'
GROUP BY users.city
ORDER BY total_orders DESC
LIMIT 3;
