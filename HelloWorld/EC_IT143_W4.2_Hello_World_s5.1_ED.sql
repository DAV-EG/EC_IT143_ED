
/*
Assignment: IT143 Week 4.2
Database: EC_IT143_DA
Author: Eguabor David
Script: 5.1
Purpose: Create a table from the Hello World view.
*/

USE EC_IT143_DA;
GO

SELECT *
INTO dbo.tblHelloWorldRecordCount
FROM dbo.vw_HelloWorldRecordCount;
GO

SELECT *
FROM dbo.tblHelloWorldRecordCount;
GO
