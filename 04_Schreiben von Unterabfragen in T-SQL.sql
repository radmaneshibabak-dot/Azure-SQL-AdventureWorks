/*
Projekt:      Datenanalyse mit Microsoft Azure SQL
Fallstudie:   AdventureWorks
Autor:        Babak Radmaneshi
Datum:        24.12.2026
Modul 04:     Schreiben von Unterabfragen in T-SQL
Datenbank:    AdventureWorks
Sprache:      Transact-SQL (T-SQL)
Grundlage:    Übungen aus dem Microsoft-Kurs DP-080
*/

-- Produkte, deren Listenpreis über dem durchschnittlichen Verkaufspreis aller Produkte liegt.
SELECT ProductId, Name, ListPrice
FROM SalesLT.Product
WHERE ListPrice > 
(SELECT AVG(UnitPrice)
FROM SalesLT.SalesOrderDetail)
ORDER BY ProductID;

-- Produkte mit Listenpreis ab 100, die schon für weniger als 100 verkauft wurden.
SELECT ProductID, Name, ListPrice
FROM SalesLT.Product
WHERE ProductID IN
    (SELECT ProductID
     FROM SalesLT.SalesOrderDetail
     WHERE UnitPrice < 100.00)
AND ListPrice >= 100.00
ORDER BY ProductID;

-- Herstellkosten, Listenpreis und durchschnittlicher Verkaufspreis je Produkt.
SELECT p.ProductID, p.Name, p.StandardCost, p.ListPrice,
    (SELECT AVG(o.UnitPrice)
     FROM SalesLT.SalesOrderDetail AS o
     WHERE p.ProductID = o.ProductID) AS AvgSellingPrice
FROM SalesLT.Product AS p
ORDER BY p.ProductID;

-- Produkte, deren durchschnittlicher Verkaufspreis unter den Herstellkosten liegt.
SELECT p.ProductID, p.Name, p.StandardCost, p.ListPrice,
    (SELECT AVG(o.UnitPrice)
    FROM SalesLT.SalesOrderDetail AS o
    WHERE p.ProductID = o.ProductID) AS AvgSellingPrice
FROM SalesLT.Product AS p
WHERE StandardCost >
    (SELECT AVG(od.UnitPrice)
     FROM SalesLT.SalesOrderDetail AS od
     WHERE p.ProductID = od.ProductID)
ORDER BY p.ProductID;
