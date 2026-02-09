CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName NVARCHAR(100),
    City NVARCHAR(50),
    Email NVARCHAR(100)
);
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName NVARCHAR(100),
    Category NVARCHAR(50),
    Price DECIMAL(10, 2)
);
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
CREATE TABLE OrderDetails (
    DetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);



INSERT INTO Customers (CustomerID, CustomerName, City, Email) VALUES
(1, 'Ahmed Ali', 'Cairo', 'ahmed@email.com'),
(2, 'Sarah John', 'Alexandria', 'sarah@email.com'),
(3, 'Michael Sam', 'Giza', 'michael@email.com'),
(4, 'Layla Hassan', 'Cairo', 'layla@email.com'),
(5, 'Omar Yassin', 'Mansoura', 'omar@email.com'),
(6, 'Mona Zaki', 'Tanta', 'mona@email.com'),
(7, 'Khaled Walid', 'Cairo', 'khaled@email.com'),
(8, 'Heba Allah', 'Alexandria', 'heba@email.com'),
(9, 'Yasser Jalal', 'Suez', 'yasser@email.com'),
(10, 'Reem Mostafa', 'Cairo', 'reem@email.com');


INSERT INTO Products (ProductID, ProductName, Category, Price) VALUES
(101, 'iPhone 15', 'Electronics', 45000),
(102, 'Samsung TV', 'Electronics', 12000),
(103, 'T-Shirt', 'Clothing', 500),
(104, 'Sneakers', 'Clothing', 1200),
(105, 'Coffee Maker', 'Home Appliances', 3500),
(106, 'Blender', 'Home Appliances', 1500),
(107, 'Laptop Dell', 'Electronics', 25000),
(108, 'Dining Table', 'Furniture', 8000);

INSERT INTO Orders (OrderID, CustomerID, OrderDate) VALUES
(501, 1, '2025-01-01'),
(502, 2, '2025-01-05'),
(503, 3, '2025-01-10'),
(504, 4, '2025-01-12'),
(505, 1, '2025-01-15'),
(506, 6, '2025-01-20'),
(507, 7, '2025-01-22'),
(508, 8, '2025-01-25'),
(509, 2, '2025-01-28'),
(510, 10, '2025-01-30');

INSERT INTO OrderDetails (DetailID, OrderID, ProductID, Quantity) VALUES
(1, 501, 101, 1),
(2, 501, 103, 2),
(3, 502, 102, 1),
(4, 503, 105, 1),
(5, 504, 108, 1),
(6, 505, 107, 1),
(7, 506, 104, 3),
(8, 507, 101, 1),
(9, 508, 106, 2),
(10, 509, 103, 5),
(11, 510, 102, 1);


SELECT TOP 3 p.ProductName, SUM(od.Quantity) AS Total_Qty
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY Total_Qty DESC;

SELECT p.Category, SUM(od.Quantity * p.Price) AS Category_Revenue
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY p.Category;

SELECT TOP 3 c.CustomerName, SUM(od.Quantity * p.Price) AS Total_Spent
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY c.CustomerName
ORDER BY Total_Spent DESC;

SELECT p.Category, SUM(od.Quantity * p.Price) AS Category_Revenue
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY p.Category;

SELECT c.City, COUNT(o.OrderID) AS Number_of_Orders
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.City;

SELECT o.OrderID, p.ProductName, od.Quantity, (od.Quantity * p.Price) AS SubTotal
FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
WHERE o.OrderID = 501;

SELECT ProductName, Price
FROM Products
WHERE Price > (SELECT AVG(Price) FROM Products);


SELECT COUNT(DISTINCT CustomerID) AS Active_Customers
FROM Orders;

SELECT SUM(od.Quantity * p.Price) AS January_Sales
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID
JOIN Orders o ON od.OrderID = o.OrderID
WHERE o.OrderDate BETWEEN '2025-01-01' AND '2025-01-31';


SELECT Category, COUNT(ProductID) AS Number_Of_Products
FROM Products
GROUP BY Category;






