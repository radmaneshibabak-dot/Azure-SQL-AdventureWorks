/*
====================================================
Projekt:      Datenanalyse mit Microsoft Azure SQL
Fallstudie:   AdventureWorks
Autor:        Babak Radmaneshi
Datum:        23.12.2026
Modul 02:     Tabellenverknüpfungen (JOIN)
Datenbank:    AdventureWorks
Sprache:      Transact-SQL (T-SQL)
====================================================
*/

-- Aufgabe 1:
-- Zielsetzung:

 SELECT c.CompanyName,
        oh.PurchaseOrderNumber,
        oh.SubTotal + oh.TaxAmt + oh.Freight As TotalDue
 FROM SalesLT.Customer AS c
 JOIN SalesLT.SalesOrderHeader AS oh
     ON oh.CustomerID = c.CustomerID;
  SELECT c.CompanyName,
        a.AddressLine1,
        ISNULL(a.AddressLine2, '') AS AddressLine2,
        a.City,
        a.StateProvince,
        a.PostalCode,
        a.CountryRegion,
        oh.PurchaseOrderNumber,
        oh.SubTotal + oh.TaxAmt + oh.Freight As TotalDue
 FROM SalesLT.Customer AS c
 JOIN SalesLT.SalesOrderHeader AS oh
     ON oh.CustomerID = c.CustomerID
 JOIN SalesLT.CustomerAddress AS ca
     ON c.CustomerID = ca.CustomerID
 JOIN SalesLT.Address AS a
     ON ca.AddressID = a.AddressID
 WHERE ca.AddressType = 'Main Office';
  SELECT c.CompanyName, c.FirstName, c.LastName,
        oh.PurchaseOrderNumber,
        oh.SubTotal + oh.TaxAmt + oh.Freight As TotalDue
 FROM SalesLT.Customer AS c
 LEFT JOIN SalesLT.SalesOrderHeader AS oh
     ON c.CustomerID = oh.CustomerID
 ORDER BY oh.PurchaseOrderNumber DESC;
  SELECT c.CompanyName, c.FirstName, c.LastName, c.Phone
 FROM SalesLT.Customer AS c
 LEFT JOIN SalesLT.CustomerAddress AS ca
     ON c.CustomerID = ca.CustomerID
 WHERE ca.AddressID IS NULL;
  SELECT pcat.Name AS ParentCategory, cat.Name AS SubCategory, prd.Name AS ProductName
 FROM SalesLT.ProductCategory pcat
 JOIN SalesLT.ProductCategory AS cat
     ON pcat.ProductCategoryID = cat.ParentProductCategoryID
 JOIN SalesLT.Product AS prd
     ON prd.ProductCategoryID = cat.ProductCategoryID
 ORDER BY ParentCategory, SubCategory, ProductName;
