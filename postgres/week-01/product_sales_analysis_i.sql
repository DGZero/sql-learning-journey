-- Problem: Product Sales Analysis I
-- Platform: LeetCode #1068
-- Link: https://leetcode.com/problems/product-sales-analysis-i/
-- Concept: INNER JOIN
-- What I learned: Only use GROUP BY when there is an aggregate; one row per sale needs no grouping.
-- Dialect: PostgreSQL

SELECT product.product_name, sales.year, sales.price
FROM sales
INNER JOIN product
  ON sales.product_id = product.product_id;
