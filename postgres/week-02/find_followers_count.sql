-- Problem: Find Followers Count
-- Platform: LeetCode #1729
-- Link: https://leetcode.com/problems/find-followers-count/
-- Concept: GROUP BY + COUNT
-- What I learned: Simple aggregation per key, ordered as the problem asks.
-- Dialect: PostgreSQL

SELECT user_id, COUNT(follower_id) AS followers_count
FROM followers
GROUP BY user_id
ORDER BY user_id;
