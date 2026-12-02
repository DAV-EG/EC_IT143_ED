/*
Step 2 - Begin creating an answer

SQL Server provides SUSER_NAME() to return the
current server login name.

I can use an AFTER UPDATE trigger to store that
name in the LastModifiedBy column.
*/