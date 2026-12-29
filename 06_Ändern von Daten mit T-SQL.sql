/*
Projekt:      Datenanalyse mit Microsoft Azure SQL
Fallstudie:   AdventureWorks
Autor:        Babak Radmaneshi
Datum:        25.12.2026
Modul 06:   Ändern von Daten mit T-SQL
Datenbank:    AdventureWorks
Sprache:      Transact-SQL (T-SQL)
Grundlage:    Übungen aus dem Microsoft-Kurs DP-080
*/

-- ÄNDERT DATEN: Neues Produkt 'LED Lights' einfügen.
INSERT INTO SalesLT.Product (Name, ProductNumber, StandardCost, ListPrice, ProductCategoryID, SellStartDate)
VALUES
('LED Lights', 'LT-L123', 2.56, 12.99, 37, GETDATE());

-- Die neu erzeugte Produkt-ID anzeigen.
SELECT SCOPE_IDENTITY();

-- Die eingefügte Produktzeile prüfen.
SELECT * FROM SalesLT.Product
WHERE ProductID = SCOPE_IDENTITY();

-- ÄNDERT DATEN: Neue Kategorie 'Bells and Horns' unter 'Accessories' anlegen.
INSERT INTO SalesLT.ProductCategory (ParentProductCategoryID, Name)
VALUES
(4, 'Bells and Horns');

-- ÄNDERT DATEN: Zwei Produkte in die neue Kategorie einfügen.
INSERT INTO SalesLT.Product (Name, ProductNumber, StandardCost, ListPrice, ProductCategoryID, SellStartDate)
VALUES
('Bicycle Bell', 'BB-RING', 2.47, 4.99, IDENT_CURRENT('SalesLT.ProductCategory'), GETDATE()),
('Bicycle Horn', 'BH-PARP', 1.29, 3.75, IDENT_CURRENT('SalesLT.ProductCategory'), GETDATE());

-- Einfügungen prüfen: Kategorie und Produkte zusammen anzeigen.
SELECT c.Name As Category, p.Name AS Product
FROM SalesLT.Product AS p
JOIN SalesLT.ProductCategory as c
    ON p.ProductCategoryID = c.ProductCategoryID
WHERE p.ProductCategoryID = IDENT_CURRENT('SalesLT.ProductCategory');

-- ÄNDERT DATEN: Preise in 'Bells and Horns' um 10 Prozent erhöhen.
UPDATE SalesLT.Product
SET ListPrice = ListPrice * 1.1
WHERE ProductCategoryID =
    (SELECT ProductCategoryID
     FROM SalesLT.ProductCategory
     WHERE Name = 'Bells and Horns');

-- ÄNDERT DATEN: Alle anderen Produkte der Kategorie Lights (ID 37) als eingestellt markieren.
UPDATE SalesLT.Product
SET DiscontinuedDate = GETDATE()
WHERE ProductCategoryID = 37
AND ProductNumber <> 'LT-L123';

-- LÖSCHT DATEN: Zuerst die Produkte der Kategorie löschen (wegen des Fremdschlüssels).
DELETE FROM SalesLT.Product
WHERE ProductCategoryID =
    (SELECT ProductCategoryID
     FROM SalesLT.ProductCategory
     WHERE Name = 'Bells and Horns');

-- LÖSCHT DATEN: Danach die Kategorie selbst löschen.
DELETE FROM SalesLT.ProductCategory
WHERE ProductCategoryID =
    (SELECT ProductCategoryID
     FROM SalesLT.ProductCategory
     WHERE Name = 'Bells and Horns');
