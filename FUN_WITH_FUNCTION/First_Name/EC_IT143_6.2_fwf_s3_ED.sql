
USE [ EC_IT143_DA];
GO

-- Extract the first name from ContactName.

SELECT
    CustomerID,
    ContactName,
    LEFT(
        ContactName,
        CHARINDEX(' ', ContactName + ' ') - 1
    ) AS FirstName
FROM dbo.t_w3_schools_customers;
GO
