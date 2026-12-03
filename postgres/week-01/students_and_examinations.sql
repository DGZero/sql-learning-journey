-- Problem: Students and Examinations
-- Platform: LeetCode #1280
-- Link: https://leetcode.com/problems/students-and-examinations/
-- Concept: CTE + CROSS JOIN + LEFT JOIN on two keys
-- What I learned: Build the full grid first (CROSS JOIN), then LEFT JOIN and COUNT a right-table column so missing combinations show 0.
-- Dialect: PostgreSQL

WITH grades AS (
  SELECT students.student_id, students.student_name, subjects.subject_name
  FROM students
  CROSS JOIN subjects
)
SELECT grades.student_id, grades.student_name, grades.subject_name,
       COUNT(examinations.student_id) AS attended_exams
FROM grades
LEFT JOIN examinations
  ON grades.student_id = examinations.student_id
  AND grades.subject_name = examinations.subject_name
GROUP BY grades.student_id, grades.student_name, grades.subject_name
ORDER BY grades.student_id, grades.subject_name;
