-- =========================================================
-- Student Performance Analytics Dashboard
-- Data Cleaning Queries
-- =========================================================

-- 1. Identify duplicate student records
SELECT student_id, COUNT(*) AS occurrences
FROM students
GROUP BY student_id
HAVING COUNT(*) > 1;

-- 2. Remove duplicate rows, keeping one instance per student_id (PostgreSQL, ctid-based)
DELETE FROM students a
USING students b
WHERE a.ctid < b.ctid
  AND a.student_id = b.student_id;


-- 3. Standardize inconsistent gender casing
UPDATE students
SET gender = INITCAP(LOWER(gender))
WHERE gender IS NOT NULL;


-- 4. Identify students with missing critical fields
SELECT *
FROM students
WHERE parent_education IS NULL
   OR attendance_percentage IS NULL;


-- 5. Fill missing parent_education with 'Not Specified' instead of dropping rows
UPDATE students
SET parent_education = 'Not Specified'
WHERE parent_education IS NULL;


-- 6. Fill missing attendance_percentage with the grade-level average
UPDATE students s
SET attendance_percentage = sub.avg_attendance
FROM (
    SELECT grade, ROUND(AVG(attendance_percentage), 1) AS avg_attendance
    FROM students
    WHERE attendance_percentage IS NOT NULL
    GROUP BY grade
) sub
WHERE s.grade = sub.grade
  AND s.attendance_percentage IS NULL;


-- 7. Identify exam scores that are missing (e.g., student absent)
SELECT *
FROM exam_scores
WHERE exam_score IS NULL;


-- 8. Flag impossible scores for review (outside 0-100)
SELECT *
FROM exam_scores
WHERE exam_score < 0 OR exam_score > 100;
