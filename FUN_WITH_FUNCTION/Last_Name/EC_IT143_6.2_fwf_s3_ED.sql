
USE [ EC_IT143_DA]
GO

SELECT
    CustomerID,
    ContactName,
    CASE
        WHEN CHARINDEX(' ', ContactName) = 0 THEN ''
        ELSE RIGHT(
            ContactName,
            CHARINDEX(' ', REVERSE(ContactName) + ' ') - 1
        )
    END AS LastName
FROM dbo.t_w3_schools_customers;
GO