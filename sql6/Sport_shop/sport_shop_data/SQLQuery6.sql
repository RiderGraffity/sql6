INSERT INTO Manufacturers (Name) VALUES 
('Nike'), ('Adidas'), ('Puma'), ('Reebok'), ('Asics');
GO

INSERT INTO Categories (Name) VALUES 
('Shoes'), ('Clothing'), ('Accessories');
GO

INSERT INTO Products (Name, CategoryId, ManufacturerId, Price, Stock) VALUES
('Air Max', 1, 1, 120.00, 10),
('Ultraboost', 1, 2, 140.00, 15),
('Running Shorts', 2, 3, 35.00, 20),
('Cap', 3, 4, 25.00, 50),
('Gel-Kayano', 1, 5, 150.00, 5);
GO

INSERT INTO Clients (FirstName, LastName, RegistrationDate) VALUES
('Ivan', 'Petrov', '2020-01-15'),
('Anna', 'Ivanova', '2019-05-20'),
('Sergey', 'Sidorov', '2021-03-10'),
('Olga', 'Smirnova', '2018-11-05'),
('Dmitry', 'Kuznetsov', '2022-07-22');
GO

INSERT INTO Sellers (FirstName, LastName) VALUES
('Alex', 'Novikov'),
('Maria', 'Fedorova');
GO

INSERT INTO Sales (ProductId, ClientId, SellerId, Quantity, SaleDate, TotalAmount) VALUES
(1, 1, 1, 1, '2022-01-05', 120.00),
(2, 2, 1, 2, '2022-02-15', 280.00),
(3, 3, 2, 1, '2022-03-10', 35.00),
(4, 4, 2, 3, '2022-04-22', 75.00),
(5, 5, 1, 1, '2022-05-30', 150.00);
GO