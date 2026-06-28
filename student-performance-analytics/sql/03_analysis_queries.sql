-- =========================================================
-- Student Performance Analytics Dashboard
-- Analysis Queries
-- =========================================================

-- 1. Overall average exam score and attendance across all students
SELECT
    ROUND(AVG(e.exam_score), 2)          AS avg_exam_score,
    ROUND(AVG(s.attendance_percentage), 2) AS avg_attendance
FROM students s
JOIN exam_scores e ON s.student_id = e.student_id;


-- 2. Average score by subject
SELECT
    subject,
    ROUND(AVG(exam_score), 2) AS avg_score,
    ROUND(MIN(exam_score), 2) AS min_score,
    ROUND(MAX(exam_score), 2) AS max_score
FROM exam_scores
WHERE exam_score IS NOT NULL
GROUP BY subject
ORDER BY avg_score DESC;


-- 3. Average score by grade level
SELECT
    s.grade,
    ROUND(AVG(e.exam_score), 2) AS avg_score,
    COUNT(DISTINCT s.student_id) AS total_students
FROM students s
JOIN exam_scores e ON s.student_id = e.student_id
WHERE e.exam_score IS NOT NULL
GROUP BY s.grade
ORDER BY s.grade;


-- 4. Attendance vs performance correlation buckets
SELECT
    CASE
        WHEN s.attendance_percentage < 70 THEN 'Below 70%'
        WHEN s.attendance_percentage BETWEEN 70 AND 84.9 THEN '70-85%'
        WHEN s.attendance_percentage BETWEEN 85 AND 94.9 THEN '85-95%'
        ELSE '95-100%'
    END AS attendance_bracket,
    ROUND(AVG(e.exam_score), 2) AS avg_score,
    COUNT(DISTINCT s.student_id) AS total_students
FROM students s
JOIN exam_scores e ON s.student_id = e.student_id
WHERE e.exam_score IS NOT NULL AND s.attendance_percentage IS NOT NULL
GROUP BY attendance_bracket
ORDER BY MIN(s.attendance_percentage);


-- 5. Top 10 performing students by average score across all subjects
SELECT
    s.student_id,
    s.name,
    s.grade,
    ROUND(AVG(e.exam_score), 2) AS avg_score
FROM students s
JOIN exam_scores e ON s.student_id = e.student_id
WHERE e.exam_score IS NOT NULL
GROUP BY s.student_id, s.name, s.grade
ORDER BY avg_score DESC
LIMIT 10;


-- 6. At-risk students: average score below 50 (candidates for academic intervention)
SELECT
    s.student_id,
    s.name,
    s.grade,
    s.section,
    ROUND(AVG(e.exam_score), 2) AS avg_score,
    s.attendance_percentage
FROM students s
JOIN exam_scores e ON s.student_id = e.student_id
WHERE e.exam_score IS NOT NULL
GROUP BY s.student_id, s.name, s.grade, s.section, s.attendance_percentage
HAVING AVG(e.exam_score) < 50
ORDER BY avg_score ASC;


-- 7. Effect of extracurricular activity participation on average score
SELECT
    s.extracurricular_activities,
    ROUND(AVG(e.exam_score), 2) AS avg_score,
    COUNT(DISTINCT s.student_id) AS total_students
FROM students s
JOIN exam_scores e ON s.student_id = e.student_id
WHERE e.exam_score IS NOT NULL
GROUP BY s.extracurricular_activities;


-- 8. Study hours vs performance correlation buckets
SELECT
    CASE
        WHEN s.study_hours_per_week < 5 THEN 'Under 5 hrs/week'
        WHEN s.study_hours_per_week BETWEEN 5 AND 9.9 THEN '5-10 hrs/week'
        WHEN s.study_hours_per_week BETWEEN 10 AND 14.9 THEN '10-15 hrs/week'
        ELSE '15+ hrs/week'
    END AS study_hours_bracket,
    ROUND(AVG(e.exam_score), 2) AS avg_score,
    COUNT(DISTINCT s.student_id) AS total_students
FROM students s
JOIN exam_scores e ON s.student_id = e.student_id
WHERE e.exam_score IS NOT NULL
GROUP BY study_hours_bracket
ORDER BY MIN(s.study_hours_per_week);


-- 9. Gender-wise average performance by subject
SELECT
    s.gender,
    e.subject,
    ROUND(AVG(e.exam_score), 2) AS avg_score
FROM students s
JOIN exam_scores e ON s.student_id = e.student_id
WHERE e.exam_score IS NOT NULL AND s.gender IN ('Male', 'Female')
GROUP BY s.gender, e.subject
ORDER BY e.subject, s.gender;


-- 10. Parent education level vs average student performance
SELECT
    s.parent_education,
    ROUND(AVG(e.exam_score), 2) AS avg_score,
    COUNT(DISTINCT s.student_id) AS total_students
FROM students s
JOIN exam_scores e ON s.student_id = e.student_id
WHERE e.exam_score IS NOT NULL
GROUP BY s.parent_education
ORDER BY avg_score DESC;


-- 11. Section-wise comparison within each grade
SELECT
    s.grade,
    s.section,
    ROUND(AVG(e.exam_score), 2) AS avg_score,
    COUNT(DISTINCT s.student_id) AS total_students
FROM students s
JOIN exam_scores e ON s.student_id = e.student_id
WHERE e.exam_score IS NOT NULL
GROUP BY s.grade, s.section
ORDER BY s.grade, s.section;


-- 12. Term-over-term performance change (Term 1 vs Term 2) by subject
SELECT
    subject,
    term,
    ROUND(AVG(exam_score), 2) AS avg_score
FROM exam_scores
WHERE exam_score IS NOT NULL
GROUP BY subject, term
ORDER BY subject, term;
