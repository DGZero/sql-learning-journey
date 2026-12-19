-- Problem: Confirmation Rate
-- Platform: LeetCode #1934
-- Link: https://leetcode.com/problems/confirmation-rate/
-- Concept: LEFT JOIN + AVG(CASE WHEN) + ROUND
-- What I learned: AVG of a 1/0 flag is the rate. LEFT JOIN keeps users with no requests;
--                 their action is NULL, and ELSE 0 turns them into a 0.00 rate.
-- Dialect: PostgreSQL

SELECT signups.user_id,
       ROUND(AVG(CASE
                   WHEN confirmations.action = 'confirmed' THEN 1 ELSE 0
                 END)::numeric, 2) AS confirmation_rate
FROM signups
LEFT JOIN confirmations
       ON signups.user_id = confirmations.user_id
GROUP BY signups.user_id
ORDER BY confirmation_rate ASC;
