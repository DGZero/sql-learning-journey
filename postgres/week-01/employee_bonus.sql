-- Problem: Employee Bonus
-- Platform: LeetCode #577
-- Link: https://leetcode.com/problems/employee-bonus/
-- Concept: LEFT JOIN + NULL handling
-- What I learned: NULL < 1000 is not true, so missing values need an explicit IS NULL check.
-- Dialect: PostgreSQL

SELECT employee.name, bonus.bonus
FROM employee
LEFT JOIN bonus
  ON employee.empid = bonus.empid
WHERE bonus.bonus IS NULL OR bonus.bonus < 1000;
