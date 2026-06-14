"""Builds audit_practice.db (SQLite) from the CSVs in data/."""
import sqlite3
import csv

conn = sqlite3.connect("audit_practice.db")
cur = conn.cursor()

cur.execute("DROP TABLE IF EXISTS employees")
cur.execute("DROP TABLE IF EXISTS departments")

cur.execute("""CREATE TABLE employees (
    employee_id INTEGER,
    first_name TEXT,
    last_name TEXT,
    email TEXT,
    department TEXT,
    hire_date TEXT,
    salary REAL
)""")

cur.execute("""CREATE TABLE departments (
    department_name TEXT,
    manager TEXT
)""")

with open("data/employees.csv") as f:
    for row in csv.DictReader(f):
        cur.execute("INSERT INTO employees VALUES (?,?,?,?,?,?,?)", (
            int(row["employee_id"]), row["first_name"], row["last_name"],
            row["email"] or None, row["department"] or None,
            row["hire_date"] or None,
            float(row["salary"]) if row["salary"] else None,
        ))

with open("data/departments.csv") as f:
    for row in csv.DictReader(f):
        cur.execute("INSERT INTO departments VALUES (?,?)",
                    (row["department_name"], row["manager"]))

conn.commit()
conn.close()
print("audit_practice.db created.")
