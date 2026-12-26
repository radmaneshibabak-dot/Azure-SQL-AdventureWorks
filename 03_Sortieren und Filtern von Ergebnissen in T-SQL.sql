/*
====================================================
Projekt:      Datenanalyse mit Microsoft Azure SQL
Fallstudie:   AdventureWorks
Autor:        Babak Radmaneshi
Datum:        24.12.2026
Modul 03:     Sortieren und Filtern von Ergebnissen
Datenbank:    AdventureWorks
Sprache:      Transact-SQL (T-SQL)
====================================================
*/

-- Herausforderung 1: Daten für Transportberichte

-- Aufgabe 1.1: Kundenstandorte ermitteln
-- Zielsetzung: Eindeutige Kombinationen aus Stadt
-- und Bundesland bzw. Provinz abrufen und
-- alphabetisch nach Stadt sortieren.


-- Aufgabe 1.2: Die schwersten Produkte ermitteln
-- Zielsetzung: Die schwersten 10 Prozent
-- aller Produkte identifizieren.


-- Herausforderung 2: Produktdaten abrufen

-- Aufgabe 2.1: Produktdetails nach Produktmodell
-- Zielsetzung: Namen, Farben und Größen der
-- Produkte mit der Produktmodell-ID 1 abrufen.


-- Aufgabe 2.2: Produkte nach Farbe und Größe filtern


-- Aufgabe 2.3: Produkte nach Produktnummer filtern


-- Aufgabe 2.4: Produkte nach einem bestimmten
-- Produktnummernmuster filtern.
SELECT DISTINCT City, StateProvince
FROM SalesLT.Address
Order BY City ASC;
 SELECT TOP (10) PERCENT WITH TIES Name
 FROM SalesLT.Product
 ORDER BY Weight DESC;
 SELECT Name, Color, Size
 FROM SalesLT.Product
 WHERE ProductModelID = 1;
 SELECT ProductNumber, Name
 FROM SalesLT.Product
 WHERE Color IN ('Black','Red','White') AND Size IN ('S','M');
 SELECT ProductNumber, Name, ListPrice
 FROM SalesLT.Product
 WHERE ProductNumber LIKE 'BK-%';
 SELECT ProductNumber, Name, ListPrice
 FROM SalesLT.Product
 WHERE ProductNumber LIKE 'BK-[^R]%-[0-9][0-9]';
