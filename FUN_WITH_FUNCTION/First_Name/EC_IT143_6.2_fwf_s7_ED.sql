
USE [ EC_IT143_DA]
GO

-- This query should return zero rows if the function works.

WITH FirstNameCheck AS
(
    SELECT
        CustomerID,
        LEFT(
            ContactName,
            CHARINDEX(' ', ContactName + ' ') - 1
        ) AS ExpectedFirstName,
        dbo.ufn_GetFirstName(ContactName) AS ActualFirstName
    FROM dbo.t_w3_schools_customers
)
SELECT *
FROM FirstNameCheck
WHERE ISNULL(ExpectedFirstName, '') <>
      ISNULL(ActualFirstName, '');
GO