
USE [ EC_IT143_DA];
GO

SELECT
    CustomerID,
    ContactName,

    LEFT(
        ContactName,
        CHARINDEX(' ', ContactName + ' ') - 1
    ) AS AdHocFirstName,

    dbo.ufn_GetFirstName(ContactName) AS FunctionFirstName

FROM dbo.t_w3_schools_customers;
GO