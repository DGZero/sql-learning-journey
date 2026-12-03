-- Problem: Laptop vs. Mobile Viewership
-- Platform: DataLemur (New York Times)
-- Link: https://datalemur.com/questions/laptop-mobile-viewership
-- Concept: Conditional aggregation (CASE WHEN)
-- What I learned: COUNT(CASE WHEN ... THEN 1 END) counts only matching rows, because COUNT ignores NULL.
-- Dialect: PostgreSQL

SELECT COUNT(CASE WHEN device_type = 'laptop' THEN 1 END) AS laptop_views,
       COUNT(CASE WHEN device_type IN ('tablet', 'phone') THEN 1 END) AS mobile_views
FROM viewership;
