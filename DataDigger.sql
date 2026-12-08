
-- =====================================
-- PROJECT: DATA DIGGER
-- =====================================

CREATE DATABASE IF NOT EXISTS Data_Digger;
USE Data_Digger;

-- DROP EXISTING TABLES

DROP TABLE IF EXISTS orderdetails;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;


-- =====================================
-- 1. CUSTOMERS TABLE
-- =====================================

CREATE TABLE customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(100),
    Address VARCHAR(100)
);

INSERT INTO customers VALUES
(1, 'Alice', 'alice@gmail.com', 'Junagadh'),
(2, 'Jenisha', 'jenisha@gmail.com', 'Rajkot'),
(3, 'Kinjal', 'kinjal@gmail.com', 'Ahmedabad'),
(4, 'Vivek', 'vivek@gmail.com', 'Surat'),
(5, 'Parag', 'parag@gmail.com', 'Vadodara');

-- Retrieve All Customers
SELECT * FROM customers;

-- Update Customer Address
UPDATE customers
SET Address = 'Ahmedabad'
WHERE CustomerID = 1;

-- Display Customer by Name
SELECT * FROM customers
WHERE Name = 'Alice';


-- =====================================
-- 2. ORDERS TABLE
-- =====================================

CREATE TABLE orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),

    FOREIGN KEY (CustomerID)
    REFERENCES customers(CustomerID)
    ON DELETE CASCADE
);

INSERT INTO orders VALUES
(101, 1, '2026-12-01', 1500),
(102, 2, '2026-12-02', 2500),
(103, 3, '2026-11-25', 3000),
(104, 4, '2026-11-20', 1200),
(105, 5, '2026-10-15', 4000);

-- Retrieve All Orders
SELECT * FROM orders;

-- Orders by Specific Customer
SELECT * FROM orders
WHERE CustomerID = 2;

-- Update Order Amount
UPDATE orders
SET TotalAmount = 3500
WHERE OrderID = 102;

-- Retrieve Orders in Last 30 Days
SELECT * FROM orders
WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY
AND OrderDate <= CURDATE();

-- Highest Order Amount
SELECT MAX(TotalAmount) AS Highest_Amount
FROM orders;

-- Lowest Order Amount
SELECT MIN(TotalAmount) AS Lowest_Amount
FROM orders;

-- Average Order Amount
SELECT AVG(TotalAmount) AS Average_Amount
FROM orders;


-- =====================================
-- 3. PRODUCTS TABLE
-- =====================================

CREATE TABLE products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2),
    Stock INT
);

INSERT INTO products VALUES
(201, 'Laptop', 50000, 10),
(202, 'Mouse', 500, 25),
(203, 'Keyboard', 1500, 15),
(204, 'Monitor', 12000, 8),
(205, 'Headphone', 2000, 0);

-- Retrieve All Products
SELECT * FROM products;

-- Products in Descending Price Order
SELECT * FROM products
ORDER BY Price DESC;

-- Update Product Price
UPDATE products
SET Price = 550
WHERE ProductID = 202;

-- Retrieve Products Between 500 and 2000
SELECT * FROM products
WHERE Price BETWEEN 500 AND 2000;

-- Highest Product Price
SELECT MAX(Price) AS Highest_Price
FROM products;

-- Lowest Product Price
SELECT MIN(Price) AS Lowest_Price
FROM products;


-- =====================================
-- 4. ORDERDETAILS TABLE
-- =====================================

CREATE TABLE orderdetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),

    FOREIGN KEY (OrderID)
    REFERENCES orders(OrderID)
    ON DELETE CASCADE,

    FOREIGN KEY (ProductID)
    REFERENCES products(ProductID)
    ON DELETE CASCADE
);

INSERT INTO orderdetails VALUES
(1, 101, 202, 3, 1500),
(2, 102, 203, 1, 1500),
(3, 102, 202, 2, 1000),
(4, 103, 204, 2, 24000),
(5, 104, 205, 1, 2000);

-- Retrieve All Order Details
SELECT * FROM orderdetails;

-- Details for Specific Order
SELECT * FROM orderdetails
WHERE OrderID = 102;

-- Calculate Total Revenue
SELECT SUM(TotalAmount) AS Total_Revenue
FROM orders;

-- Top 3 Most Ordered Products
SELECT
    p.ProductName,
    SUM(od.Quantity) AS Total_Quantity
FROM orderdetails od
JOIN products p
ON od.ProductID = p.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY Total_Quantity DESC
LIMIT 3;

-- Count Product Sales
SELECT
    p.ProductName,
    COUNT(od.OrderDetailID) AS Times_Sold
FROM products p
JOIN orderdetails od
ON p.ProductID = od.ProductID
WHERE p.ProductID = 202
GROUP BY p.ProductID, p.ProductName;


-- =====================================
-- DISPLAY ALL FOUR TABLES
-- =====================================

SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM products;
SELECT * FROM orderdetails;


-- =====================================
-- DELETE OPERATIONS (AT THE END)
-- =====================================

-- Delete Customer
DELETE FROM customers
WHERE CustomerID = 5;

-- Delete Order
DELETE FROM orders
WHERE OrderID = 105;

-- Delete Out of Stock Product
DELETE FROM products
WHERE Stock = 0;


SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM products;
SELECT * FROM orderdetails;
