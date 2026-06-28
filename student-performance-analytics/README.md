# Student Performance Analytics Dashboard

Analytics project exploring student academic performance across subjects, attendance, and
study habits to identify trends and flag at-risk students — built with SQL for data querying
and Python for cleaning, exploratory data analysis (EDA), and visualization.

## Overview

This project analyzes student academic records to answer key questions:
- How does attendance correlate with exam performance?
- Which subjects have the highest/lowest average scores?
- Do study hours and extracurricular participation relate to performance?
- Which students are at risk academically (average score below 50) and may need intervention?
- How does performance vary across grades, sections, and parent education levels?

**Note:** This project uses a synthetically generated dataset (900+ students, 4,500+ exam
score entries) built to realistically resemble academic performance data, including
intentional data-quality issues (missing values, duplicate records, inconsistent text casing)
that are identified and cleaned as part of the analysis. No real student data is used.

## Tech Stack

- **SQL** (PostgreSQL syntax) — schema design, data cleaning queries, analytical queries
- **Python** — pandas, NumPy, matplotlib, seaborn (data cleaning + EDA + visualization)
- **Power BI / Excel** — dashboard layer (built on top of the cleaned dataset; see Notes)

## Folder Structure

```
student-performance-analytics/
├── data/
│   ├── generate_data.py            # Script that generates the synthetic dataset
│   ├── students_raw.csv            # Raw (uncleaned) student dataset
│   ├── exam_scores_raw.csv         # Raw (uncleaned) exam scores dataset
│   ├── students_clean.csv          # Cleaned student dataset (output of the notebook)
│   └── exam_scores_clean.csv       # Cleaned scores dataset (output of the notebook)
├── sql/
│   ├── 01_schema.sql               # Table schema + indexes (students + exam_scores)
│   ├── 02_data_cleaning.sql        # Queries to detect/fix duplicates, nulls, inconsistencies
│   └── 03_analysis_queries.sql     # 12 analytical queries (performance, correlation, at-risk)
├── notebooks/
│   └── student_performance_analysis.ipynb  # Full EDA notebook with charts
├── images/                         # Exported chart images (also embedded in the notebook)
└── README.md
```

## Key Steps

1. **Data Cleaning** — removed duplicate student records, standardized inconsistent gender
   casing, imputed missing attendance using grade-level averages, and filled missing parent
   education values rather than dropping rows. Rows with missing exam scores were excluded
   from score-based analysis (treated as absences).
2. **Exploratory Analysis** — examined score distributions, subject-wise performance,
   attendance-performance correlation, study-hours-performance relationship, and
   extracurricular participation effects.
3. **Visualization** — built charts for average score by subject/grade, score distribution,
   attendance bracket vs performance, study hours vs score (scatter + trend line), and
   extracurricular participation comparison.

## Key Insights

- There is a **positive correlation between attendance and exam performance** — students
  attending 95%+ of classes outperform those below 70% attendance.
- **Study hours per week show a positive relationship with scores**, with diminishing returns
  at higher hour counts.
- A clear group of **at-risk students (average score below 50)** can be identified early using
  this dataset for targeted intervention.
- **Extracurricular participation** is associated with a modest positive difference in average
  scores.
- Performance is **fairly consistent across grade levels**, suggesting balanced curriculum
  difficulty.

## How to Run

```bash
# 1. Generate the synthetic dataset
cd data
python generate_data.py

# 2. Run the analysis notebook
cd ../notebooks
jupyter notebook student_performance_analysis.ipynb

# 3. (Optional) Load into PostgreSQL for SQL-based analysis
psql -d your_database -f ../sql/01_schema.sql
psql -d your_database -f ../sql/02_data_cleaning.sql
psql -d your_database -f ../sql/03_analysis_queries.sql
```

## Dashboard Layer

The cleaned datasets (`data/students_clean.csv`, `data/exam_scores_clean.csv`) are structured
for direct import into Power BI or Excel to build an interactive dashboard with filters by
grade, section, subject, and term.

## Disclaimer

All data in this project is synthetically generated for educational and portfolio purposes.
It does not represent any real school, student, or individual.
