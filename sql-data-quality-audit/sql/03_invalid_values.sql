-- Check 3: Invalid Values (Severity: Medium-High)
-- Catches logically impossible data: zero/negative salaries
-- and hire dates in the future.

SELECT employee_id, first_name, last_name, hire_date, salary
FROM employees
WHERE salary <= 0
   OR hire_date > DATE('now');
