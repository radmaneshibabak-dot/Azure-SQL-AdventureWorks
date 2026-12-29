/*
====================================================
Projekt:      Datenanalyse mit Microsoft Azure SQL
Fallstudie:   AdventureWorks
Autor:        Babak Radmaneshi
Datum:        22.12.2026
Modul 01:     SELECT-Grundlagen
Datenbank:    AdventureWorks
Sprache:      Transact-SQL (T-SQL)
Grundlage:    Übungen aus dem Microsoft-Kurs DP-080
====================================================
*/

-- Alle Spalten aller Kunden anzeigen.
SELECT * FROM SalesLT.Customer;

-- Vollständige Namen aller Kundenkontakte auflisten (Anrede, Vorname, zweiter Vorname, Nachname, Namenszusatz).
SELECT Title, FirstName, MiddleName, LastName, Suffix
FROM SalesLT.Customer;

-- Anrufliste erstellen: Vertriebsmitarbeiter, Anrede des Kunden (CustomerName) und Telefonnummer.
SELECT Salesperson, ISNULL(Title,'') + ' ' + LastName AS CustomerName, Phone
FROM SalesLT.Customer;

-- Kundenfirmen im Format 'Kunden-ID: Firmenname' auflisten.
SELECT CAST(CustomerID AS varchar) + ': ' + CompanyName AS CustomerCompany
FROM SalesLT.Customer;

-- Bestellrevisionen anzeigen: 'Bestellnummer (Revision)' und Bestelldatum im Format jjjj.mm.tt.
SELECT PurchaseOrderNumber + ' (' + STR(RevisionNumber, 1) + ')' AS OrderRevision,
   CONVERT(nvarchar(30), OrderDate, 102) AS OrderDate
FROM SalesLT.SalesOrderHeader;

-- Kundennamen in einer Spalte ausgeben, mit zweitem Vornamen, falls vorhanden.
SELECT FirstName + ' ' + ISNULL(MiddleName + ' ', '') + LastName AS CustomerName
FROM SalesLT.Customer;

-- ACHTUNG, ÄNDERT DATEN: Zu Übungszwecken einige E-Mail-Adressen leeren,
-- damit die folgende Abfrage fehlende Werte hat.
UPDATE SalesLT.Customer
 SET EmailAddress = NULL
 WHERE CustomerID % 7 = 1;

-- Bevorzugten Kontaktweg ermitteln: E-Mail, sonst Telefonnummer.
SELECT CustomerID,COALESCE (EmailAddress, Phone) AS PrimaryContact
FROM SalesLT.Customer;

-- ACHTUNG, ÄNDERT DATEN: Zu Übungszwecken bei einigen Bestellungen das Versanddatum leeren.
UPDATE SalesLT.SalesOrderHeader
 SET ShipDate = NULL
 WHERE SalesOrderID > 71899;

-- Versandstatus je Bestellung anzeigen: 'Shipped' oder 'Awaiting Shipment'.
SELECT SalesOrderID, OrderDate,
    CASE
        WHEN ShipDate IS NULL THEN 'Awaiting Shipment'
        ELSE 'Shipped'
    END AS ShippingStatus
FROM SalesLT.SalesOrderHeader;
