
USE [ EC_IT143_DA]
GO

-- Update a test record.
UPDATE dbo.t_w3_schools_customers
SET CompanyName = CompanyName
WHERE CustomerID = 1;
GO

-- Check the date and server user.
SELECT
    CustomerID,
    CompanyName,
    LastModified,
    LastModifiedBy
FROM dbo.t_w3_schools_customers
WHERE CustomerID = 1;
GO

-- Show the current server login.
SELECT SUSER_NAME() AS CurrentServerUser;
GOv