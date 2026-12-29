/*
Projekt:      Datenanalyse mit Microsoft Azure SQL
Fallstudie:   AdventureWorks
Autor:        Babak Radmaneshi
Datum:        25.12.2026
Modul 05:   Verwenden von integrierten Funktionen und GROUP BY in Transact-SQL
Datenbank:    AdventureWorks
Sprache:      Transact-SQL (T-SQL)
Grundlage:    Übungen aus dem Microsoft-Kurs DP-080
*/

-- Bestell-ID und Frachtkosten je Bestellung, auf zwei Stellen gerundet.
SELECT SalesOrderId, 
ROUND(Freight,2) AS FreightCost
FROM SalesLT.SalesOrderHeader;

-- Ergänzt um die Versandart in Kleinbuchstaben.
SELECT SalesOrderId, 
ROUND(Freight,2) AS FreightCost,
LOWER(ShipMethod) AS ShippingMethod
FROM SalesLT.SalesOrderHeader;

-- Ergänzt um Versandjahr, Monatsname und Tag.
SELECT SalesOrderId, 
ROUND(Freight,2) AS FreightCost,
LOWER(ShipMethod) AS ShippingMethod,
YEAR(ShipDate) AS ShipYear,
DATENAME(mm, ShipDate) AS ShipMonth,
DAY(ShipDate) AS ShipDay
FROM SalesLT.SalesOrderHeader;

-- Verkaufsmenge je Produkt, absteigend sortiert.
SELECT p.Name,SUM(o.OrderQty) AS TotalSales
FROM SalesLT.SalesOrderDetail AS o
JOIN SalesLT.Product AS p
    ON o.ProductID = p.ProductID
GROUP BY p.Name
ORDER BY TotalSales DESC;

-- Nur Produkte mit einem Listenpreis über 1000.
SELECT p.Name,SUM(o.OrderQty) AS TotalSales
FROM SalesLT.SalesOrderDetail AS o
JOIN SalesLT.Product AS p
    ON o.ProductID = p.ProductID
WHERE p.ListPrice>1000
GROUP BY p.Name
ORDER BY TotalSales DESC;

-- Davon nur Produkte, von denen mehr als 20 Stück verkauft wurden.
SELECT p.Name,SUM(o.OrderQty) AS TotalSales
FROM SalesLT.SalesOrderDetail AS o
JOIN SalesLT.Product AS p
    ON o.ProductID = p.ProductID
WHERE p.ListPrice > 1000
GROUP BY p.Name
HAVING SUM(o.OrderQty) > 20
ORDER BY TotalSales DESC;
