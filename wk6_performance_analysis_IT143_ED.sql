
/*
============================================================
Assignment: 6.3 Performance Analysis
Database: AdventureWorks2022
Student: [Your Name]
Purpose: Analyze query performance using execution plans
         and missing-index recommendations.

This script contains two examples using different tables.
For each example:
1. Run the original query.
2. Review the Actual Execution Plan.
3. Identify the missing-index recommendation.
4. Create the recommended nonclustered index.
5. Run the original query again and compare the plan.

============================================================
*/

USE AdventureWorks2022;
GO


/*
============================================================
QUESTION 1: HOW CAN AN INDEX IMPROVE A QUERY USING CITY?
TABLE: Person.Address
COLUMN: City
============================================================
*/

-- STEP 1: Original query before creating the index.

SELECT
    AddressID,
    AddressLine1,
    City,
    StateProvinceID,
    PostalCode
FROM Person.Address AS pa
WHERE pa.City = 'Bothell';
GO


-- STEP 2: Missing index recommendation from SQL Server.
-- Recommended index: IX_Address_City_Recommended
-- Key column: City

CREATE NONCLUSTERED INDEX [IX_Address_City_Recommended]
ON [Person].[Address] ([City]);
GO


-- STEP 3: Run the original query again after creating the index.
-- Review the Actual Execution Plan and compare the results.

SELECT
    AddressID,
    AddressLine1,
    City,
    StateProvinceID,
    PostalCode
FROM Person.Address AS pa
WHERE pa.City = 'Bothell';
GO



/*
============================================================
QUESTION 2: HOW CAN AN INDEX IMPROVE A QUERY USING TERRITORYID?
TABLE: Sales.SalesOrderHeader
COLUMN: TerritoryID
============================================================
*/

-- STEP 1: Original query before creating the index.

SELECT
    SalesOrderID,
    OrderDate,
    CustomerID,
    TerritoryID,
    TotalDue
FROM Sales.SalesOrderHeader AS soh
WHERE soh.TerritoryID = 5;
GO


-- STEP 2: Missing index recommendation from SQL Server.
-- Recommended index: IX_SalesOrderHeader_TerritoryID_Recommended
-- Key column: TerritoryID
-- Included columns: OrderDate, CustomerID, TotalDue
-- Estimated query-cost improvement: 97.2119%

CREATE NONCLUSTERED INDEX
[IX_SalesOrderHeader_TerritoryID_Recommended]
ON [Sales].[SalesOrderHeader] ([TerritoryID])
INCLUDE ([OrderDate], [CustomerID], [TotalDue]);
GO


-- STEP 3: Run the original query again after creating the index.
-- Review the Actual Execution Plan and compare the results.

SELECT
    SalesOrderID,
    OrderDate,
    CustomerID,
    TerritoryID,
    TotalDue
FROM Sales.SalesOrderHeader AS soh
WHERE soh.TerritoryID = 5;
GO


/*
============================================================
CONCLUSION

This script demonstrates performance analysis using two
different AdventureWorks2022 tables.

The first example uses the City column in Person.Address.
The second example uses the TerritoryID column in
Sales.SalesOrderHeader.

Nonclustered indexes were created using the missing-index
recommendations provided by SQL Server.

The queries can be reviewed before and after indexing
to compare execution plans and estimated subtree costs.

============================================================
END OF ASSIGNMENT 6.3
============================================================
*/
