-- Check 4: Orphaned Records (Severity: Medium)
-- LEFT JOIN anti-pattern: employees assigned to a department that
-- does not exist in the departments reference table.

SELECT e.employee_id, e.first_name, e.last_name, e.department
FROM employees e
LEFT JOIN departments d
    ON e.department = d.department_name
WHERE d.department_name IS NULL;
