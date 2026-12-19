-- Problem: Average Post Hiatus (Part 1)
-- Platform: DataLemur (Facebook)
-- Link: https://datalemur.com/questions/sql-average-post-hiatus-1
-- Concept: MIN/MAX of dates + date arithmetic + HAVING
-- What I learned: date - date returns an integer (days); timestamp - timestamp returns an interval.
--                 For a timestamp column, filter a year with >= start AND < next year's start:
--                 BETWEEN '2021-01-01' AND '2021-12-31' misses posts after midnight on Dec 31.
--                 Dates without quotes become arithmetic (2021-01-01 = 2019).
-- Dialect: PostgreSQL

SELECT user_id,
       MAX(post_date::DATE) - MIN(post_date::DATE) AS diferenca_data
FROM posts
WHERE post_date >= '2021-01-01' AND post_date < '2022-01-01'
GROUP BY user_id
HAVING COUNT(user_id) > 1;
