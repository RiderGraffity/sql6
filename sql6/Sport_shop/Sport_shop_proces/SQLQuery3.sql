CREATE PROCEDURE ShowAllProducts
AS
BEGIN
    SELECT p.*, c.Name AS Category, m.Name AS Manufacturer
    FROM Products p
    JOIN Categories c ON p.CategoryId = c.Id
    JOIN Manufacturers m ON p.ManufacturerId = m.Id;
END
GO

CREATE PROCEDURE ShowProductsByCategory
    @CategoryName NVARCHAR(100)
AS
BEGIN
    SELECT p.*, c.Name AS Category, m.Name AS Manufacturer
    FROM Products p
    JOIN Categories c ON p.CategoryId = c.Id
    JOIN Manufacturers m ON p.ManufacturerId = m.Id
    WHERE c.Name = @CategoryName AND p.Stock > 0;
END
GO

CREATE PROCEDURE ShowTop3OldClients
AS
BEGIN
    SELECT TOP 3 *
    FROM Clients
    ORDER BY RegistrationDate ASC;
END
GO

CREATE PROCEDURE ShowBestSeller
AS
BEGIN
    SELECT TOP 1 s.Id, s.FirstName, s.LastName, SUM(sa.TotalAmount) AS TotalSales
    FROM Sellers s
    JOIN Sales sa ON s.Id = sa.SellerId
    GROUP BY s.Id, s.FirstName, s.LastName
    ORDER BY TotalSales DESC;
END
GO

CREATE PROCEDURE CheckManufacturerProducts
    @ManufacturerName NVARCHAR(100)
AS
BEGIN
    IF EXISTS(
        SELECT 1
        FROM Products p
        JOIN Manufacturers m ON p.ManufacturerId = m.Id
        WHERE m.Name = @ManufacturerName AND p.Stock > 0
    )
        SELECT 'yes' AS Result;
    ELSE
        SELECT 'no' AS Result;
END
GO

CREATE PROCEDURE ShowMostPopularManufacturer
AS
BEGIN
    SELECT TOP 1 m.Id, m.Name, SUM(sa.TotalAmount) AS TotalSales
    FROM Manufacturers m
    JOIN Products p ON m.Id = p.ManufacturerId
    JOIN Sales sa ON p.Id = sa.ProductId
    GROUP BY m.Id, m.Name
    ORDER BY TotalSales DESC;
END
GO

CREATE PROCEDURE DeleteClientsAfter
    @InputDate DATE
AS
BEGIN
    DELETE FROM Clients
    WHERE RegistrationDate > @InputDate;

    SELECT @@ROWCOUNT AS DeletedCount;
END
GO