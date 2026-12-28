/* Email Domain Breakdown
 Extract the part after @ and count employees per valid email domain.
 Rows without @ are excluded as invalid email formats. */

SELECT
    SUBSTRING(Email, CHARINDEX('@', Email) + 1, LEN(Email)) AS EmailDomain,
    COUNT(*) AS EmployeeCount
FROM Mulazim
WHERE Email IS NOT NULL
  AND CHARINDEX('@', Email) > 1
  AND CHARINDEX('@', Email) < LEN(Email)
GROUP BY
    SUBSTRING(Email, CHARINDEX('@', Email) + 1, LEN(Email))
ORDER BY EmployeeCount DESC, EmailDomain;
