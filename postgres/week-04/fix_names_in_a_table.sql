-- Problem: Fix Names in a Table
-- Platform: LeetCode #1667
-- Link: https://leetcode.com/problems/fix-names-in-a-table/
-- Concept: String functions (UPPER, LOWER, LEFT, SUBSTRING, CONCAT)
-- What I learned: Split the name into first letter + rest, fix each part, join them back.
--                 SUBSTRING(name, 2) already goes to the end, no length needed.
-- Dialect: MySQL (submitted on LeetCode). PostgreSQL equivalent: UPPER(LEFT(name, 1)) || LOWER(SUBSTRING(name, 2))

SELECT user_id,
       CONCAT(UPPER(LEFT(name, 1)), LOWER(SUBSTRING(name, 2, LENGTH(name) - 1))) AS name
FROM users
ORDER BY user_id;
