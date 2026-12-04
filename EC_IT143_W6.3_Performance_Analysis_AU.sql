USE AdventureWorks2022; -- Change to AdventureWorks2019 if using the 2019 version
GO

/*****************************************************************************************************************
NAME:    EC_IT143_W6.3_Performance_Analysis_AU.sql
PURPOSE: Demonstrate Execution Plans, Missing Index Recommendations, and Index Creation across two tables
AUTHOR:  Aniekan Umana (AU)
DATE:    12/04/2026
******************************************************************************************************************/

-- ===============================================================================================================
-- TABLE 1: Sales.SalesOrderHeader (Filtering on unindexed character column: PurchaseOrderNumber)
-- ===============================================================================================================

-- Step 1: Run query with Actual Execution Plan enabled (Ctrl + M) to trigger a Missing Index Recommendation
SELECT 
    SalesOrderID,
    OrderDate,
    CustomerID,
    PurchaseOrderNumber,
    TotalDue
FROM Sales.SalesOrderHeader
WHERE PurchaseOrderNumber = 'PO522145787';
GO

-- Step 2: Create the nonclustered index recommended by the Execution Plan
-- (Drop first if re-running for demonstration)
DROP INDEX IF EXISTS IX_SalesOrderHeader_PurchaseOrderNumber ON Sales.SalesOrderHeader;
GO

CREATE NONCLUSTERED INDEX IX_SalesOrderHeader_PurchaseOrderNumber
ON Sales.SalesOrderHeader (PurchaseOrderNumber)
INCLUDE (OrderDate, CustomerID, TotalDue);
GO

-- Step 3: Re-run the exact same query and compare Estimated Subtree Cost (before vs. after)
SELECT 
    SalesOrderID,
    OrderDate,
    CustomerID,
    PurchaseOrderNumber,
    TotalDue
FROM Sales.SalesOrderHeader
WHERE PurchaseOrderNumber = 'PO522145787';
GO


-- ===============================================================================================================
-- TABLE 2: Person.Address (Filtering on unindexed character column: City)
-- ===============================================================================================================

-- Step 1: Run query with Actual Execution Plan enabled (Ctrl + M) to trigger a Missing Index Recommendation
SELECT 
    AddressID,
    AddressLine1,
    City,
    StateProvinceID,
    PostalCode
FROM Person.Address
WHERE City = 'Bothell';
GO

-- Step 2: Create the nonclustered index recommended by the Execution Plan
DROP INDEX IF EXISTS IX_Address_City ON Person.Address;
GO

CREATE NONCLUSTERED INDEX IX_Address_City
ON Person.Address (City)
INCLUDE (AddressLine1, StateProvinceID, PostalCode);
GO

-- Step 3: Re-run the exact same query and verify Index Seek + reduced Estimated Subtree Cost
SELECT 
    AddressID,
    AddressLine1,
    City,
    StateProvinceID,
    PostalCode
FROM Person.Address
WHERE City = 'Bothell';
GO
