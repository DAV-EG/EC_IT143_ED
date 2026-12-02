
USE [ EC_IT143_DA]
GO

WITH LastNameCheck AS
(
    SELECT
        CustomerID,

        CASE
            WHEN CHARINDEX(' ', ContactName) = 0 THEN ''
            ELSE RIGHT(
                ContactName,
                CHARINDEX(' ', REVERSE(ContactName) + ' ') - 1
            )
        END AS ExpectedLastName,

        dbo.ufn_GetLastName(ContactName) AS ActualLastName

    FROM dbo.t_w3_schools_customers
)
SELECT *
FROM LastNameCheck
WHERE ISNULL(ExpectedLastName, '') <>
      ISNULL(ActualLastName, '');
GO