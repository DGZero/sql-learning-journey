-- Problem: Queries Quality and Percentage
-- Platform: LeetCode #1211
-- Link: https://leetcode.com/problems/queries-quality-and-percentage/
-- Concept: AVG + CASE WHEN + numeric casting
-- What I learned: Integer division truncates in PostgreSQL: cast before dividing. AVG of a 1/0 flag is a proportion.
-- Dialect: PostgreSQL

SELECT query_name,
       ROUND(AVG(rating::numeric / position), 2) AS quality,
       ROUND(AVG(CASE WHEN rating < 3 THEN 1 ELSE 0 END) * 100, 2) AS poor_query_percentage
FROM queries
GROUP BY query_name;
