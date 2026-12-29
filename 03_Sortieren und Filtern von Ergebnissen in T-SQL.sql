/*
====================================================
Projekt:      Datenanalyse mit Microsoft Azure SQL
Fallstudie:   AdventureWorks
Autor:        Babak Radmaneshi
Datum:        24.12.2026
Modul 03:     Sortieren und Filtern von Ergebnissen
Datenbank:    AdventureWorks
Sprache:      Transact-SQL (T-SQL)
Grundlage:    Übungen aus dem Microsoft-Kurs DP-080
====================================================
*/

-- Alle Kundenstandorte (Stadt, Bundesland) ohne Duplikate, nach Stadt sortiert.
SELECT DISTINCT City, StateProvince
FROM SalesLT.Address
Order BY City ASC;

-- Die schwersten 10 Prozent der Produkte ermitteln.
SELECT TOP (10) PERCENT WITH TIES Name
FROM SalesLT.Product
ORDER BY Weight DESC;

-- Name, Farbe und Größe der Produkte mit Produktmodell-ID 1.
SELECT Name, Color, Size
FROM SalesLT.Product
WHERE ProductModelID = 1;

-- Produkte in Schwarz, Rot oder Weiß in den Größen S oder M.
SELECT ProductNumber, Name
FROM SalesLT.Product
WHERE Color IN ('Black','Red','White') AND Size IN ('S','M');

-- Produkte, deren Produktnummer mit 'BK-' beginnt.
SELECT ProductNumber, Name, ListPrice
FROM SalesLT.Product
WHERE ProductNumber LIKE 'BK-%';

-- Produktnummern: 'BK-', danach kein 'R', am Ende '-' und zwei Ziffern.
SELECT ProductNumber, Name, ListPrice
FROM SalesLT.Product
WHERE ProductNumber LIKE 'BK-[^R]%-[0-9][0-9]';
