-- Check 2: Missing Values (Severity: High)
-- Pulls every row missing a critical/required field.

SELECT employee_id, first_name, last_name, email, department, hire_date, salary
FROM employees
WHERE email IS NULL
   OR department IS NULL
   OR hire_date IS NULL
   OR salary IS NULL;
