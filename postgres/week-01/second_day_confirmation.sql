-- Problem: Second Day Confirmation
-- Platform: DataLemur (TikTok)
-- Link: https://datalemur.com/questions/second-day-confirmation
-- Concept: INNER JOIN + date arithmetic
-- What I learned: Comparing timestamps with INTERVAL: exact match vs ::date (any time of the day).
-- Dialect: PostgreSQL

SELECT emails.user_id
FROM emails
INNER JOIN texts
  ON emails.email_id = texts.email_id
WHERE texts.action_date = emails.signup_date + INTERVAL '1 day';
