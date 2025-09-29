-- SQLite Joins Playground
-- Tool: DB Browser for SQLite (or sqlite3 CLI)
-- Purpose: Demonstrate INNER, LEFT, RIGHT (simulated), FULL (simulated) joins

-- Safe re-run: drop existing tables
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Customers;

-- Schema (no foreign keys so we can demonstrate orphan rows)
CREATE TABLE Customers (
  CustomerID INTEGER PRIMARY KEY,
  Name       TEXT
);

CREATE TABLE Orders (
  OrderID    INTEGER PRIMARY KEY,
  CustomerID INTEGER, -- nullable, no FK: allows orders without a customer
  Product    TEXT
);

-- Sample data
INSERT INTO Customers (CustomerID, Name) VALUES
  (1, 'Alice'),
  (2, 'Bob'),
  (3, 'Charlie');

INSERT INTO Orders (OrderID, CustomerID, Product) VALUES
  (101, 1,   'Book'),
  (102, 2,   'Pen'),
  (103, NULL,'Sticker'),  -- order without a customer
  (104, 999, 'Pencil');   -- order for non-existent customer (orphan)

-- Tip: Run each SELECT below to observe differences between join types.

-- 1) INNER JOIN: only rows present in both tables (matching CustomerID)
SELECT c.CustomerID, c.Name, o.OrderID, o.Product
FROM Customers c
INNER JOIN Orders o ON o.CustomerID = c.CustomerID
ORDER BY c.CustomerID, o.OrderID;

-- 2) LEFT JOIN: all customers, with orders where they exist
SELECT c.CustomerID, c.Name, o.OrderID, o.Product
FROM Customers c
LEFT JOIN Orders o ON o.CustomerID = c.CustomerID
ORDER BY c.CustomerID, o.OrderID;

-- 3) RIGHT JOIN (SIMULATED): SQLite lacks RIGHT JOIN; swap tables in a LEFT JOIN
SELECT c.CustomerID, c.Name, o.OrderID, o.Product
FROM Orders o
LEFT JOIN Customers c ON c.CustomerID = o.CustomerID
ORDER BY o.OrderID;

-- 4) FULL OUTER JOIN (SIMULATED): not supported in SQLite
-- Option A: UNION of the two LEFT JOINs; UNION removes duplicates of matched rows
SELECT COALESCE(c.CustomerID, o.CustomerID) AS CustomerID, c.Name, o.OrderID, o.Product
FROM Customers c
LEFT JOIN Orders o ON o.CustomerID = c.CustomerID
UNION
SELECT COALESCE(c.CustomerID, o.CustomerID) AS CustomerID, c.Name, o.OrderID, o.Product
FROM Orders o
LEFT JOIN Customers c ON c.CustomerID = o.CustomerID
ORDER BY 1, 3; -- by CustomerID, OrderID
