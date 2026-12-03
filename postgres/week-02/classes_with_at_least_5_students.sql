-- Problem: Classes With at Least 5 Students
-- Platform: LeetCode #596
-- Link: https://leetcode.com/problems/classes-with-at-least-5-students/
-- Concept: GROUP BY + HAVING
-- What I learned: WHERE filters rows before grouping; HAVING filters groups after. "At least" means >=.
-- Dialect: PostgreSQL

SELECT class
FROM courses
GROUP BY class
HAVING COUNT(class) >= 5;
