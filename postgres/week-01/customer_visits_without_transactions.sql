-- Problem: Customer Who Visited but Did Not Make Any Transactions
-- Platform: LeetCode #1581
-- Link: https://leetcode.com/problems/customer-who-visited-but-did-not-make-any-transactions/
-- Concept: LEFT JOIN + IS NULL (anti-join) + GROUP BY
-- What I learned: Find rows with no match using LEFT JOIN ... WHERE right.id IS NULL, then count per group.
-- Dialect: PostgreSQL

SELECT visits.customer_id, COUNT(visits.visit_id) AS count_no_trans
FROM visits
LEFT JOIN transactions
  ON visits.visit_id = transactions.visit_id
WHERE transactions.transaction_id IS NULL
GROUP BY visits.customer_id;
