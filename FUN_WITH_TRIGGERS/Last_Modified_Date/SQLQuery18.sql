
USE [ EC_IT143_DA]
GO

-- Add a column to store the last modified date.
IF COL_LENGTH('dbo.t_w3_schools_customers', 'LastModified') IS NULL
BEGIN
    ALTER TABLE dbo.t_w3_schools_customers
    ADD LastModified DATETIME2 NULL;
END;
GO

-- Add a column to store who last modified the record.
IF COL_LENGTH('dbo.t_w3_schools_customers', 'LastModifiedBy') IS NULL
BEGIN
    ALTER TABLE dbo.t_w3_schools_customers
    ADD LastModifiedBy NVARCHAR(128) NULL;
END;
GO

-- Check the table.
SELECT TOP 5 *
FROM dbo.t_w3_schools_customers;
GO