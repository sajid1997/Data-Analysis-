/* Department Hiring Trend
 Return departments that hired more than 3 employees in the last 12 months.
 Future-dated hires are excluded. */

SELECT
    Department,
    COUNT(*) AS TotalEmployeesHired
FROM Mulazim
WHERE HireDate >= DATEADD(MONTH, -12, GETDATE())
  AND HireDate <= GETDATE()
GROUP BY Department
HAVING COUNT(*) > 3
ORDER BY TotalEmployeesHired DESC, Department;
