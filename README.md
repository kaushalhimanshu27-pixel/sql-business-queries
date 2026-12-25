# Student Performance: SQL Business Queries

Three SQL queries that summarise a student survey dataset, run in SQLite. This repo uses the same data as [python-survey-analysis](https://github.com/kaushalhimanshu27-pixel/python-survey-analysis).

## Data

- Source: [UCI Machine Learning Repository, Student Performance dataset](https://archive.ics.uci.edu/dataset/320/student+performance)
- Citation: Cortez, P. (2008). Student Performance [Dataset]. UCI Machine Learning Repository. https://doi.org/10.24432/C5TG7T
- License: CC BY 4.0 (Creative Commons Attribution 4.0 International)
- The CSV and the database file are not included. Download `student-mat.csv` from the source.

## Queries

The queries are in `queries.sql`.

1. **Average final grade by past failures.** Students with more past failures have lower final grades: 11.25 with none, falling to 5.69 with three.
2. **Average final grade by study time.** Grades rise from 10.05 at the lowest study time to 11.40 at the third level, then level off at 11.26 for the highest.
3. **Pass rate by sex.** A grade of 10 or above counts as a pass. The pass rate is 63.9% for female students and 70.6% for male students.

## Running the Queries

```bash
pip install pandas
python load_data.py
```

`load_data.py` reads the CSV and creates `students.db`, with the data in a table called `student`. Then run each query in `queries.sql` against that table, for example with DB Browser for SQLite or `pd.read_sql_query` in Python.

These results are associations from one survey, not causes. The pass rate uses a grade of 10 as the cutoff, which is a common convention but not the only one.
