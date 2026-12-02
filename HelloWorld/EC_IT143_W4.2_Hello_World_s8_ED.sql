
/*
Assignment: IT143 Week 4.2
Database: EC_IT143_DA
Author: Eguabor David
Script: 8
Purpose: Execute the Hello World loading procedure.
*/

USE EC_IT143_DA;
GO

EXEC dbo.usp_LoadHelloWorldRecordCount;
GO

SELECT *
FROM dbo.tblHelloWorldRecordCount;
GO
