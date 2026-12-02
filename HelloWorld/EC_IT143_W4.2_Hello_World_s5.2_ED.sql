
/*
Assignment: IT143 Week 4.2
Database: EC_IT143_DA
Author: Eguabor David
Script: 5.2
Purpose: Add an identity primary key to the table.
*/

USE EC_IT143_DA;
GO

ALTER TABLE dbo.tblHelloWorldRecordCount
ADD HelloWorldCountID INT IDENTITY(1,1) NOT NULL;
GO

ALTER TABLE dbo.tblHelloWorldRecordCount
ADD CONSTRAINT PK_tblHelloWorldRecordCount
PRIMARY KEY (HelloWorldCountID);
GO
