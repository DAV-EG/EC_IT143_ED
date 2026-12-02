
/*
Assignment: IT143 Week 4.2
Database: EC_IT143_DA
Author: Eguabor David
Script: 6
Purpose: Refresh the Hello World count table.
*/

USE EC_IT143_DA;
GO

TRUNCATE TABLE dbo.tblHelloWorldRecordCount;
GO

INSERT INTO dbo.tblHelloWorldRecordCount
(
    HelloWorldRecordCount
)
SELECT
    HelloWorldRecordCount
FROM dbo.vw_HelloWorldRecordCount;
GO

SELECT *
FROM dbo.tblHelloWorldRecordCount;
GO
