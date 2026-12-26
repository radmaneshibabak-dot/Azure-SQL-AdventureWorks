/*
Projekt:      Datenanalyse mit Microsoft Azure SQL
Fallstudie:   AdventureWorks
Autor:        Babak Radmaneshi
Datum:        25.12.2026
Modul 05:   Verwenden von integrierten Funktionen und GROUP BY in Transact-SQL
Datenbank:    AdventureWorks
Sprache:      Transact-SQL (T-SQL)
*/

SELECT SalesOrderId, 
ROUND(Freight,2) AS FreightCost
FROM SalesLT.SalesOrderHeader;

SELECT SalesOrderId, 
ROUND(Freight,2) AS FreightCost,
LOWER(ShipMethod) AS ShippingMethod
FROM SalesLT.SalesOrderHeader;

SELECT SalesOrderId, 
ROUND(Freight,2) AS FreightCost,
LOWER(ShipMethod) AS ShippingMethod,
YEAR(ShipDate) AS ShipYear,
DATENAME(mm, ShipDate) AS ShipMonth,
DAY(ShipDate) AS ShipDay
FROM SalesLT.SalesOrderHeader;

 SELECT p.Name,SUM(o.OrderQty) AS TotalSales
 FROM SalesLT.SalesOrderDetail AS o
 JOIN SalesLT.Product AS p
     ON o.ProductID = p.ProductID
 GROUP BY p.Name
 ORDER BY TotalSales DESC;

SELECT p.Name,SUM(o.OrderQty) AS TotalSales
 FROM SalesLT.SalesOrderDetail AS o
 JOIN SalesLT.Product AS p
     ON o.ProductID = p.ProductID
WHERE p.ListPrice>1000
 GROUP BY p.Name
 ORDER BY TotalSales DESC;

 SELECT p.Name,SUM(o.OrderQty) AS TotalSales
 FROM SalesLT.SalesOrderDetail AS o
 JOIN SalesLT.Product AS p
     ON o.ProductID = p.ProductID
 WHERE p.ListPrice > 1000
 GROUP BY p.Name
 HAVING SUM(o.OrderQty) > 20
 ORDER BY TotalSales DESC;
