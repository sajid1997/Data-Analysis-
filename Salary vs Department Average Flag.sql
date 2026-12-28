/* Salary vs Department Average Flag
 Compare each employee's salary with their department average. */

;WITH DepartmentAverage AS
(
    SELECT Department, AVG(CAST(Salary AS DECIMAL(18, 2))) AS DeptAvgSalary
    FROM Mulazim
    GROUP BY Department
)
SELECT
    M.EmployeeName,
    M.Department,
    M.Salary,
    A.DeptAvgSalary,
    CASE
        WHEN M.Salary > A.DeptAvgSalary THEN 'Above Dept Avg'
        WHEN M.Salary < A.DeptAvgSalary THEN 'Below Dept Avg'
        ELSE 'Equal Dept Avg'
    END AS SalaryFlag
FROM Mulazim AS M
INNER JOIN DepartmentAverage AS A
    ON A.Department = M.Department
ORDER BY M.Department, M.EmployeeName;
