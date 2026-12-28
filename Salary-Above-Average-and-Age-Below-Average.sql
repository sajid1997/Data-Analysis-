/* Employees whose salary is above their department average
and whose age is below their department average.
Expected table: Mulazim(EmployeeName, Department, Salary, Age). */

;WITH DepartmentMetrics AS
(
    SELECT
        Department,
        AVG(CAST(Salary AS DECIMAL(18, 2))) AS AverageSalary,
        AVG(CAST(Age AS DECIMAL(18, 2))) AS AverageAge
    FROM Mulazim
    GROUP BY Department
)
SELECT
    M.EmployeeName,
    M.Department,
    M.Salary,
    M.Age,
    D.AverageSalary,
    D.AverageAge
FROM Mulazim AS M
INNER JOIN DepartmentMetrics AS D
    ON D.Department = M.Department
WHERE M.Salary > D.AverageSalary
  AND M.Age < D.AverageAge
ORDER BY M.Department, M.Salary DESC;
