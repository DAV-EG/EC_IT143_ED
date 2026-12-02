
USE [ EC_IT143_DA]
GO

-- Update a test record.
-- This sets CompanyName to its current value but
-- still performs an UPDATE to test the trigger.

UPDATE dbo.t_w3_schools_customers
SET CompanyName = CompanyName
WHERE CustomerID = 1;
GO

-- Check the last modified date.
SELECT
    CustomerID,
    CompanyName,
    LastModified
FROM dbo.t_w3_schools_customers
WHERE CustomerID = 1;
GO