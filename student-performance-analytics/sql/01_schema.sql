-- =========================================================
-- Student Performance Analytics Dashboard
-- Database Schema
-- =========================================================
-- Compatible with PostgreSQL / MySQL (minor type tweaks may be needed for MySQL)

DROP TABLE IF EXISTS exam_scores;
DROP TABLE IF EXISTS students;

CREATE TABLE students (
    student_id                  VARCHAR(10)     PRIMARY KEY,
    name                        VARCHAR(100)    NOT NULL,
    gender                      VARCHAR(10),
    grade                       VARCHAR(10)     NOT NULL,
    section                     VARCHAR(5),
    age                         INT,
    parent_education            VARCHAR(30),
    extracurricular_activities  VARCHAR(5),
    study_hours_per_week        DECIMAL(5, 1),
    attendance_percentage       DECIMAL(5, 1)
);

CREATE TABLE exam_scores (
    score_id        SERIAL PRIMARY KEY,
    student_id      VARCHAR(10) NOT NULL REFERENCES students(student_id),
    subject         VARCHAR(50) NOT NULL,
    exam_score      DECIMAL(5, 1),
    term            VARCHAR(10)
);

-- Helpful indexes for analytical queries
CREATE INDEX idx_students_grade ON students (grade);
CREATE INDEX idx_scores_student_id ON exam_scores (student_id);
CREATE INDEX idx_scores_subject ON exam_scores (subject);

-- Load data (PostgreSQL example — adjust path as needed):
-- COPY students FROM '/path/to/students_clean.csv' DELIMITER ',' CSV HEADER;
-- COPY exam_scores FROM '/path/to/exam_scores_clean.csv' DELIMITER ',' CSV HEADER;
