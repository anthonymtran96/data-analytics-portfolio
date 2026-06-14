# SQL Data Quality Audit

A repeatable data quality audit process built against a sample employee database, identifying four categories of data quality issues and documenting findings in a severity-tagged report.

## Why This Project

At NEC Corporation of America, I worked in production support investigating discrepancies in financial reporting using MySQL. This project formalizes that kind of work into a documented, repeatable audit process — the type of data governance practice that prevents reporting issues before they reach stakeholders.

## Project Structure

```
sql-data-quality-audit/
├── data/
│   ├── employees.csv        # Sample dataset (25 records, with intentional issues)
│   └── departments.csv      # Department reference table
├── sql/
│   ├── 01_duplicates.sql    # Duplicate record detection
│   ├── 02_null_checks.sql   # Missing value detection
│   ├── 03_invalid_values.sql# Logically invalid data detection
│   └── 04_orphaned_records.sql # Cross-table referential integrity
├── results/
│   └── data_quality_findings.xlsx # Severity-tagged findings report
└── setup_database.py        # Creates SQLite DB from the CSVs
```

## The Audit Checks

| # | Check | Technique | Severity |
|---|-------|-----------|----------|
| 1 | Duplicate records | `GROUP BY` + `HAVING COUNT(*) > 1` | Critical |
| 2 | Missing values | `IS NULL` checks on required fields | High |
| 3 | Invalid values | Logical constraints (negative salary, future hire dates) | Medium–High |
| 4 | Orphaned records | `LEFT JOIN` anti-pattern against reference table | Medium |

## Findings Summary

Running the audit against the sample dataset surfaced **8 issues across 25 records (32% issue rate)**:

- **1 duplicate employee record** (same email appearing twice) — Critical
- **3 records with missing required fields** (hire date, salary, email) — High
- **1 negative salary** — High
- **1 future hire date** — Medium
- **2 employees assigned to departments not in the reference table** — Medium

Full details with recommended fixes are in [`results/data_quality_findings.xlsx`](./results/data_quality_findings.xlsx).

## How to Run

1. Clone this repo
2. Run `python setup_database.py` to build the SQLite database from the CSVs
3. Run each script in `sql/` against `audit_practice.db` (e.g., with [DB Browser for SQLite](https://sqlitebrowser.org/))

## Recommendations (from findings)

- Add unique constraint on `email` to prevent duplicate inserts
- Make `hire_date`, `salary`, and `email` required (NOT NULL) at data entry
- Add CHECK constraints: `salary > 0`, `hire_date <= CURRENT_DATE`
- Enforce foreign key relationship between `employees.department` and `departments.department_name`
