"""
Generates a realistic synthetic Student Performance dataset for analytics purposes.
No real student data is used — all records are randomly generated.
"""
import pandas as pd
import numpy as np
from faker import Faker
import random

fake = Faker()
Faker.seed(7)
random.seed(7)
np.random.seed(7)

N_STUDENTS = 900

GRADES = ["Grade 9", "Grade 10", "Grade 11", "Grade 12"]
SECTIONS = ["A", "B", "C"]
SUBJECTS = ["Mathematics", "Science", "English", "Social Studies", "Computer Science"]
GENDERS = ["Male", "Female"]
PARENT_EDUCATION = ["High School", "Bachelor's", "Master's", "PhD", "Other"]
EXTRACURRICULAR = ["Yes", "No"]


def generate_students(n):
    rows = []
    for i in range(1, n + 1):
        grade = random.choice(GRADES)
        section = random.choice(SECTIONS)
        gender = random.choice(GENDERS)

        # Attendance correlates loosely with performance (built in on purpose)
        attendance_pct = float(np.clip(np.random.normal(85, 10), 40, 100))

        extracurricular = random.choices(EXTRACURRICULAR, weights=[0.55, 0.45])[0]
        study_hours_per_week = float(np.clip(np.random.normal(10, 4), 1, 30))

        rows.append({
            "student_id": f"S{i:05d}",
            "name": fake.name(),
            "gender": gender,
            "grade": grade,
            "section": section,
            "age": {"Grade 9": 14, "Grade 10": 15, "Grade 11": 16, "Grade 12": 17}[grade] + random.choice([-1, 0, 0, 1]),
            "parent_education": random.choice(PARENT_EDUCATION),
            "extracurricular_activities": extracurricular,
            "study_hours_per_week": round(study_hours_per_week, 1),
            "attendance_percentage": round(attendance_pct, 1),
        })
    return pd.DataFrame(rows)


def generate_scores(students_df):
    rows = []
    for _, student in students_df.iterrows():
        base_ability = np.random.normal(70, 12)
        attendance_effect = (student["attendance_percentage"] - 85) * 0.25
        study_effect = (student["study_hours_per_week"] - 10) * 0.8
        extracurricular_effect = 1.5 if student["extracurricular_activities"] == "Yes" else 0

        for subject in SUBJECTS:
            subject_variation = np.random.normal(0, 6)
            score = base_ability + attendance_effect + study_effect + extracurricular_effect + subject_variation
            score = float(np.clip(score, 18, 100))
            rows.append({
                "student_id": student["student_id"],
                "subject": subject,
                "exam_score": round(score, 1),
                "term": random.choice(["Term 1", "Term 2"]),
            })
    return pd.DataFrame(rows)


def introduce_data_quality_issues(students_df, scores_df):
    students_df = students_df.copy()
    scores_df = scores_df.copy()

    # Missing parent_education for some students
    mask = np.random.rand(len(students_df)) < 0.04
    students_df.loc[mask, "parent_education"] = None

    # Missing attendance for a few students
    mask = np.random.rand(len(students_df)) < 0.02
    students_df.loc[mask, "attendance_percentage"] = np.nan

    # Inconsistent gender casing for a handful of rows
    mask = np.random.rand(len(students_df)) < 0.015
    students_df.loc[mask, "gender"] = students_df.loc[mask, "gender"].str.upper()

    # Duplicate a few student rows (simulate double entry)
    dup_rows = students_df.sample(n=6, random_state=2)
    students_df = pd.concat([students_df, dup_rows], ignore_index=True)

    # A few missing exam scores (e.g., absent during exam)
    mask = np.random.rand(len(scores_df)) < 0.015
    scores_df.loc[mask, "exam_score"] = np.nan

    return students_df, scores_df


if __name__ == "__main__":
    students_df = generate_students(N_STUDENTS)
    scores_df = generate_scores(students_df)
    students_df, scores_df = introduce_data_quality_issues(students_df, scores_df)

    students_df.to_csv("/home/claude/student-performance-analytics/data/students_raw.csv", index=False)
    scores_df.to_csv("/home/claude/student-performance-analytics/data/exam_scores_raw.csv", index=False)

    print(f"Generated {len(students_df)} student rows -> students_raw.csv")
    print(f"Generated {len(scores_df)} exam score rows -> exam_scores_raw.csv")
    print(students_df.head())
    print(scores_df.head())
