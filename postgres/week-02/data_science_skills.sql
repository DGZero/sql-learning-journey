-- Problem: Data Science Skills
-- Platform: DataLemur (LinkedIn)
-- Link: https://datalemur.com/questions/matching-skills
-- Concept: WHERE IN + GROUP BY + HAVING
-- What I learned: Each row holds one skill, so "has all skills" means counting matching rows per candidate.
-- Dialect: PostgreSQL

SELECT candidate_id
FROM candidates
WHERE skill IN ('Python', 'Tableau', 'PostgreSQL')
GROUP BY candidate_id
HAVING COUNT(candidate_id) >= 3
ORDER BY candidate_id;
