-- 1. List the product id, product name, unit price and category name of all products. Order by category name and within that, by product name.
SELECT p.ProductID,
       p.ProductName,
       p.UnitPrice,
       c.CategoryName
FROM Products AS p
JOIN Categories AS c ON p.CategoryID = c.CategoryID
ORDER BY c.CategoryName ASC, p.ProductName ASC;

-- 2. List the product id, product name, unit price and supplier name of all products that cost more than $75. Order by product name.
SELECT p.ProductID,
       p.ProductName,
       p.UnitPrice,
       s.CompanyName AS SupplierName
FROM Products AS p
JOIN Suppliers AS s ON p.SupplierID = s.SupplierID
WHERE p.UnitPrice > 75
ORDER BY p.ProductName ASC;

-- 3. List the product id, product name, unit price, category name, and supplier name of every product. Order by product name.
SELECT p.ProductID,
       p.ProductName,
       p.UnitPrice,
       c.CategoryName,
       s.CompanyName AS SupplierName
FROM Products AS p
JOIN Categories AS c ON p.CategoryID = c.CategoryID
JOIN Suppliers AS s ON p.SupplierID = s.SupplierID
ORDER BY p.ProductName ASC;

-- 4. What is the product name(s) and categories of the most expensive products?
SELECT p.ProductName,
       c.CategoryName,
       p.UnitPrice
FROM Products AS p
JOIN Categories AS c ON p.CategoryID = c.CategoryID
WHERE p.UnitPrice = (
    SELECT MAX(UnitPrice)
    FROM Products
);

-- 5. List the order id, ship name, ship address, and shipping company name of every order that shipped to Germany.
SELECT o.OrderID,
       o.ShipName,
       o.ShipAddress,
       s.CompanyName AS ShipperName
FROM Orders AS o
JOIN Shippers AS s ON o.ShipVia = s.ShipperID
WHERE o.ShipCountry = 'Germany';

-- 6. List the order id, order date, ship name, ship address of all orders that ordered "Sasquatch Ale".
SELECT DISTINCT o.OrderID,
       o.OrderDate,
       o.ShipName,
       o.ShipAddress
FROM Orders AS o
JOIN `Order Details` AS od ON o.OrderID = od.OrderID
JOIN Products AS p ON od.ProductID = p.ProductID
WHERE p.ProductName = 'Sasquatch Ale';
