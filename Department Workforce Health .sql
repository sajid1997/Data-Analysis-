/* Department Workforce Health
Returns headcount, active employees, inactive employees, and inactive percentage.
Only Status = 'Inactive' is counted as inactive; NULL/other statuses are not
silently classified as inactive. */

SELECT
    Department,
    COUNT(*) AS TotalEmployees,
    SUM(CASE WHEN Status = 'Active' THEN 1 ELSE 0 END) AS ActiveEmployees,
    SUM(CASE WHEN Status = 'Inactive' THEN 1 ELSE 0 END) AS InactiveEmployees,
    CAST(
        100.0 * SUM(CASE WHEN Status = 'Inactive' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5, 2)
    ) AS InactivePercentage
FROM Mulazim
GROUP BY Department
ORDER BY Department;
