-- Problem: Replace Employee ID With The Unique Identifier
-- Platform: LeetCode #1378
-- Link: https://leetcode.com/problems/replace-employee-id-with-the-unique-identifier/
-- Concept: LEFT JOIN
-- What I learned: LEFT JOIN keeps every row from the left table, with NULL when there is no match.
-- Dialect: PostgreSQL

SELECT employeeuni.unique_id, employees.name
FROM employees
LEFT JOIN employeeuni
  ON employees.id = employeeuni.id;
