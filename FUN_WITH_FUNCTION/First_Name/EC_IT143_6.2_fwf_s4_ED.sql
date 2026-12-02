
/*
Assignment: 6.2 User Defined Functions and Triggers
Section: Fun with Functions
Step: 4 - Research and test a solution
Author: Eguabor David

Research:
SQL Server LEFT function:
https://learn.microsoft.com/en-us/sql/t-sql/functions/left-transact-sql

SQL Server CHARINDEX function:
https://learn.microsoft.com/en-us/sql/t-sql/functions/charindex-transact-sql

These functions allow me to locate the first space
and return the characters before it.
*/

USE [ EC_IT143_DA];
GO

SELECT
    ContactName,
    CHARINDEX(' ', ContactName + ' ') AS FirstSpace,
    LEFT(ContactName, CHARINDEX(' ', ContactName + ' ') - 1)
        AS FirstName
FROM dbo.t_w3_schools_customers;
GO
