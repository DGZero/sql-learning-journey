-- Problem: Histogram of Tweets
-- Platform: DataLemur (Twitter)
-- Link: https://datalemur.com/questions/sql-histogram-tweets
-- Concept: CTE + two-level GROUP BY + date range
-- What I learned: Filter a year on a timestamp with >= start AND < next start; aggregate twice with a CTE.
-- Dialect: PostgreSQL

WITH tweets_per_user AS (
  SELECT user_id, COUNT(tweet_id) AS tweet_bucket
  FROM tweets
  WHERE tweet_date >= '2022-01-01' AND tweet_date < '2023-01-01'
  GROUP BY user_id
)
SELECT tweets_per_user.tweet_bucket, COUNT(user_id) AS users_num
FROM tweets_per_user
GROUP BY tweets_per_user.tweet_bucket;
