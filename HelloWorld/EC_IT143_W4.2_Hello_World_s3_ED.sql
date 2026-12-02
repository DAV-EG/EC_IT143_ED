
/*
Assignment: IT143 Week 4.2
Database: EC_IT143_DA
Author: Eguabor David
Script: 3
Purpose: Count the Hello World records.
*/

USE EC_IT143_DA;
GO

SELECT
    COUNT(*) AS HelloWorldRecordCount
FROM dbo.t_hello_world;
GO
