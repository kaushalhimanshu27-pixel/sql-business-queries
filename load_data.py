import pandas as pd
import sqlite3

# Read the CSV (semicolon-separated) and build the database table
df = pd.read_csv("student-mat.csv", sep=";")
con = sqlite3.connect("students.db")
df.to_sql("student", con, if_exists="replace", index=False)
con.close()

print("Loaded", len(df), "rows into students.db")