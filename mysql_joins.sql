-- MySQL Joins Playground
-- Tool: MySQL Workbench or mysql CLI
-- Purpose: Demonstrate INNER, LEFT, RIGHT, FULL (simulated) joins

-- Optional: choose or create a sandbox schema
-- CREATE DATABASE IF NOT EXISTS join_demo;
-- USE join_demo;

DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Customers;

CREATE TABLE Customers (
  CustomerID INT PRIMARY KEY,
  Name       VARCHAR(100)
);

CREATE TABLE Orders (
  OrderID    INT PRIMARY KEY,
  CustomerID INT NULL,   -- allow NULL for orphan example
  Product    VARCHAR(100)
  -- Intentionally no FK to allow orphan rows
);

INSERT INTO Customers (CustomerID, Name) VALUES
  (1, 'Alice'),
  (2, 'Bob'),
  (3, 'Charlie');

INSERT INTO Orders (OrderID, CustomerID, Product) VALUES
  (101, 1,   'Book'),
  (102, 2,   'Pen'),
  (103, NULL,'Sticker'),  -- order without a customer
  (104, 999, 'Pencil');   -- order for non-existent customer (orphan)

-- 1) INNER JOIN
SELECT c.CustomerID, c.Name, o.OrderID, o.Product
FROM Customers c
INNER JOIN Orders o ON o.CustomerID = c.CustomerID
ORDER BY c.CustomerID, o.OrderID;

-- 2) LEFT JOIN
SELECT c.CustomerID, c.Name, o.OrderID, o.Product
FROM Customers c
LEFT JOIN Orders o ON o.CustomerID = c.CustomerID
ORDER BY c.CustomerID, o.OrderID;

-- 3) RIGHT JOIN (supported in MySQL)
SELECT c.CustomerID, c.Name, o.OrderID, o.Product
FROM Customers c
RIGHT JOIN Orders o ON o.CustomerID = c.CustomerID
ORDER BY o.OrderID;

-- 4) FULL OUTER JOIN (SIMULATED): MySQL lacks FULL OUTER JOIN
-- Use UNION of LEFT and RIGHT joins. Use UNION to de-duplicate matched rows.
SELECT c.CustomerID, c.Name, o.OrderID, o.Product
FROM Customers c
LEFT JOIN Orders o ON o.CustomerID = c.CustomerID
UNION
SELECT c.CustomerID, c.Name, o.OrderID, o.Product
FROM Customers c
RIGHT JOIN Orders o ON o.CustomerID = c.CustomerID
ORDER BY CustomerID, OrderID;
