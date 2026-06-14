-- Check 1: Duplicate Records (Severity: Critical)
-- Groups rows by email (which should be unique per employee) and
-- flags any email appearing more than once.

SELECT email, COUNT(*) AS record_count
FROM employees
GROUP BY email
HAVING COUNT(*) > 1;

-- Follow-up: view the full duplicate rows for investigation
SELECT *
FROM employees
WHERE email IN (
    SELECT email
    FROM employees
    GROUP BY email
    HAVING COUNT(*) > 1
)
ORDER BY email, employee_id;
