use AdventureWorksDW2025;


-- Kui tabel on olemas, kustutame selle, et alustada puhtalt lehelt
IF OBJECT_ID('tblEmployee') IS NOT NULL
    DROP TABLE tblEmployee;
GO

CREATE TABLE tblEmployee
(
    Id        int PRIMARY KEY,
    FirstName nvarchar(50),
    LastName  nvarchar(50),
    Salary    int,
    Gender    nvarchar(10),
    City      nvarchar(50)
);
GO

-- Id väärtused on meelega segamini (vaja klastreeritud indeksi teemas)
INSERT INTO tblEmployee VALUES (3, 'John',  'Menco',  4500, 'Male',   'New York');
INSERT INTO tblEmployee VALUES (1, 'Sam',   'Grant',  2500, 'Male',   'London');
INSERT INTO tblEmployee VALUES (4, 'Sara',  'Lacy',   5500, 'Female', 'Tokyo');
INSERT INTO tblEmployee VALUES (5, 'Todd',  'Wilson', 3100, 'Male',   'Toronto');
INSERT INTO tblEmployee VALUES (2, 'Pam',   'Hart',   6500, 'Female', 'Sydney');
INSERT INTO tblEmployee VALUES (6, 'Mary',  'Lambeth', 8000, 'Female', 'Tallinn');
INSERT INTO tblEmployee VALUES (7, 'Ben',   'Hoskins', 7000, 'Male',  'Tartu');
GO

SELECT * FROM tblEmployee;

SET STATISTICS TIME ON;

SELECT * FROM tblEmployee
WHERE Salary > 5000 AND Salary < 7000;

CREATE INDEX IX_tblEmployee_Salary
ON tblEmployee (Salary ASC);

EXECUTE sp_helpindex tblEmployee;

DROP INDEX tblEmployee.IX_tblEmployee_Salary;
-- teine kirjaviis:
-- DROP INDEX IX_tblEmployee_City_GUI ON tblEmployee;

begin transaction;

save transaction Seven_Employee;

SET NOCOUNT ON;
DECLARE @i int = 100;
WHILE @i < 1000
BEGIN
    INSERT INTO tblEmployee
    VALUES (@i, 'Nimi' + CAST(@i AS nvarchar(10)), 'Perenimi',
            1000 + (@i * 37) % 9000, 'Male', 'Linn');
    SET @i = @i + 1;
END;

SELECT * FROM tblEmployee
WHERE Salary > 5000 AND Salary < 5010;

rollback transaction Seven_Employee;

--Uus õpik
SET STATISTICS TIME ON

USE AdventureWorksDW2025;
GO

SELECT COUNT(*) AS Ridu FROM dbo.DimEmployee;
SELECT COUNT(*) AS Ridu FROM dbo.ProspectiveBuyer;

SELECT TOP 10 EmployeeKey, FirstName, LastName, Gender, BaseRate, DepartmentName
FROM dbo.DimEmployee;

SELECT EmployeeKey, FirstName, LastName, BaseRate
FROM dbo.DimEmployee
WHERE BaseRate > 20 AND BaseRate < 40;


SELECT EmployeeKey, FirstName, LastName, BaseRate
FROM dbo.DimEmployee
WHERE BaseRate > 20 AND BaseRate < 40;


CREATE INDEX IX_DimEmployee_BaseRate
ON dbo.DimEmployee (BaseRate ASC);

EXECUTE sp_helpindex 'dbo.DimEmployee';

DROP INDEX IX_DimEmployee_DepartmentName_GUI ON dbo.DimEmployee;

EXECUTE sp_helpindex 'dbo.DimEmployee';


-- 1) ilma indeksita
SELECT SalesOrderNumber, SalesAmount
FROM dbo.FactInternetSales
WHERE SalesAmount BETWEEN 1000 AND 1001;

-- 2) loo indeks
CREATE INDEX IX_FactInternetSales_SalesAmount
ON dbo.FactInternetSales (SalesAmount);

-- 3) sama päring uuesti
SELECT SalesOrderNumber, SalesAmount
FROM dbo.FactInternetSales
WHERE SalesAmount BETWEEN 1000 AND 1001;

EXECUTE sp_helpindex 'dbo.DimEmployee';

SELECT TOP 20 EmployeeKey, FirstName, LastName
FROM dbo.DimEmployee;

CREATE CLUSTERED INDEX IX_DimEmployee_LastName
ON dbo.DimEmployee (LastName);

DROP INDEX PK_DimEmployee_EmployeeKey ON dbo.DimEmployee;

-- 1) vaata primaarvõtme nime
EXECUTE sp_helpindex 'dbo.ProspectiveBuyer';

-- 2) eemalda primaarvõti (asenda nimi sp_helpindex tulemusega)
ALTER TABLE dbo.ProspectiveBuyer
DROP CONSTRAINT PK_ProspectiveBuyer_ProspectiveBuyerKey;

-- 3) loo klastreeritud ühendindeks
CREATE CLUSTERED INDEX IX_ProspectiveBuyer_Gender_YearlyIncome
ON dbo.ProspectiveBuyer (Gender DESC, YearlyIncome ASC);

SELECT TOP 20 ProspectiveBuyerKey, FirstName, Gender, YearlyIncome
FROM dbo.ProspectiveBuyer;

-- 4) taasta algne olukord
DROP INDEX IX_ProspectiveBuyer_Gender_YearlyIncome ON dbo.ProspectiveBuyer;

ALTER TABLE dbo.ProspectiveBuyer
ADD CONSTRAINT PK_ProspectiveBuyer_ProspectiveBuyerKey
PRIMARY KEY CLUSTERED (ProspectiveBuyerKey);

CREATE NONCLUSTERED INDEX IX_DimEmployee_FirstName
ON dbo.DimEmployee (FirstName);

EXECUTE sp_helpindex 'dbo.DimEmployee';

EXECUTE sp_helpindex 'dbo.ProspectiveBuyer';

BEGIN TRANSACTION;
SET IDENTITY_INSERT dbo.ProspectiveBuyer ON;

INSERT INTO dbo.ProspectiveBuyer (ProspectiveBuyerKey, FirstName, LastName)
VALUES (1, 'Mike', 'Sandoz');

SET IDENTITY_INSERT dbo.ProspectiveBuyer OFF;
ROLLBACK TRANSACTION;



ALTER TABLE dbo.ProspectiveBuyer
DROP CONSTRAINT PK_ProspectiveBuyer_ProspectiveBuyerKey;

BEGIN TRANSACTION;
SET IDENTITY_INSERT dbo.ProspectiveBuyer ON;

INSERT INTO dbo.ProspectiveBuyer (ProspectiveBuyerKey, FirstName, LastName)
VALUES (1, 'Mike', 'Sandoz');

SELECT ProspectiveBuyerKey, FirstName, LastName
FROM dbo.ProspectiveBuyer
WHERE ProspectiveBuyerKey = 1;

SET IDENTITY_INSERT dbo.ProspectiveBuyer OFF;
ROLLBACK TRANSACTION;

-- taasta primaarvõti
ALTER TABLE dbo.ProspectiveBuyer
ADD CONSTRAINT PK_ProspectiveBuyer_ProspectiveBuyerKey
PRIMARY KEY CLUSTERED (ProspectiveBuyerKey);

-- 1) leia korduvad e-posti aadressid
SELECT EmailAddress, COUNT(*) AS Kordi
FROM dbo.DimEmployee
GROUP BY EmailAddress
HAVING COUNT(*) > 1;

-- 2) proovi luua unikaalne indeks
CREATE UNIQUE NONCLUSTERED INDEX UIX_DimEmployee_EmailAddress
ON dbo.DimEmployee (EmailAddress);

ALTER TABLE dbo.ProspectiveBuyer
ADD CONSTRAINT UQ_ProspectiveBuyer_ProspectAlternateKey
UNIQUE NONCLUSTERED (ProspectAlternateKey);

EXECUTE sp_helpconstraint 'dbo.ProspectiveBuyer';
EXECUTE sp_helpindex 'dbo.ProspectiveBuyer';


ALTER TABLE dbo.ProspectiveBuyer
DROP CONSTRAINT UQ_ProspectiveBuyer_ProspectAlternateKey;

CREATE UNIQUE INDEX IX_ProspectiveBuyer_ProspectAlternateKey
ON dbo.ProspectiveBuyer (ProspectAlternateKey)
WITH (IGNORE_DUP_KEY = ON);

BEGIN TRANSACTION;

INSERT INTO dbo.ProspectiveBuyer (ProspectAlternateKey, FirstName, LastName)
SELECT 'EE-001', 'Ann', 'Kask'
UNION ALL
SELECT TOP 1 ProspectAlternateKey, 'Mart', 'Tamm' FROM dbo.ProspectiveBuyer
UNION ALL
SELECT 'EE-003', 'Liis', 'Saar';

SELECT ProspectAlternateKey, FirstName, LastName
FROM dbo.ProspectiveBuyer
WHERE LastName IN ('Kask', 'Tamm', 'Saar');

ROLLBACK TRANSACTION;

DROP INDEX IX_ProspectiveBuyer_ProspectAlternateKey ON dbo.ProspectiveBuyer;





IF NOT EXISTS (SELECT 1 FROM sys.indexes
               WHERE name = 'IX_DimEmployee_BaseRate')
    CREATE NONCLUSTERED INDEX IX_DimEmployee_BaseRate
    ON dbo.DimEmployee (BaseRate ASC);

EXECUTE sp_helpindex 'dbo.DimEmployee';




SELECT EmployeeKey, BaseRate
FROM dbo.DimEmployee
WHERE BaseRate > 40 AND BaseRate < 80;





BEGIN TRANSACTION;

UPDATE dbo.DimEmployee
SET BaseRate = BaseRate * 1.1
WHERE BaseRate > 100;

DELETE FROM dbo.ProspectiveBuyer
WHERE ProspectiveBuyerKey = 1;

ROLLBACK TRANSACTION;




SELECT EmployeeKey, BaseRate FROM dbo.DimEmployee ORDER BY BaseRate;
SELECT EmployeeKey, BaseRate FROM dbo.DimEmployee ORDER BY BaseRate DESC;


SELECT BaseRate, COUNT(BaseRate) AS Total
FROM dbo.DimEmployee
GROUP BY BaseRate;





SELECT BaseRate FROM dbo.DimEmployee WHERE BaseRate > 40;
SELECT BaseRate, FirstName FROM dbo.DimEmployee WHERE BaseRate > 40;

DROP INDEX IF EXISTS IX_DimEmployee_BaseRate ON dbo.DimEmployee;
DROP INDEX IF EXISTS IX_DimEmployee_FirstName ON dbo.DimEmployee;
DROP INDEX IF EXISTS UIX_DimEmployee_EmailAddress ON dbo.DimEmployee;
DROP INDEX IF EXISTS IX_FactInternetSales_SalesAmount ON dbo.FactInternetSales;