-- ================================================================
-- Assignment: Database Design and Normalization
-- ================================================================
-- Learning Objectives:
-- 1. Understand good database design and normalization.
-- 2. Apply 1NF, 2NF, and 3NF principles to optimize data storage.
-- ================================================================


-- ================================================================
-- QUESTION 1: Achieving 1NF (First Normal Form)
-- ================================================================
-- Task: Transform ProductDetail so that each row represents a single product.
-- The original table had repeating groups in the 'Products' column.

-- Drop table if exists (to avoid conflicts when re-running)
DROP TABLE IF EXISTS ProductDetail;

-- Create the ProductDetail table in 1NF
CREATE TABLE ProductDetail (
    OrderID INT,
    CustomerName VARCHAR(100),
    Products VARCHAR(50)
);

-- Insert data ensuring each product is stored in a separate row
INSERT INTO ProductDetail (OrderID, CustomerName, Products)
VALUES
(101, 'John Doe', 'Laptop'),
(101, 'John Doe', 'Mouse'),
(102, 'Jane Smith', 'Tablet'),
(102, 'Jane Smith', 'Keyboard'),
(102, 'Jane Smith', 'Mouse'),
(103, 'Emily Clark', 'Phone');

-- ================================================================
-- The table is now in First Normal Form (1NF)
-- ================================================================


-- ================================================================
-- QUESTION 2: Achieving 2NF (Second Normal Form)
-- ================================================================
-- Task: Remove partial dependencies from OrderDetails.
-- 'CustomerName' depends only on OrderID, not on the full composite key.
-- Solution: Split into two tables (Orders and OrderProducts).

-- Drop tables if they exist
DROP TABLE IF EXISTS OrderProducts;
DROP TABLE IF EXISTS Orders;

-- 1. Create Orders table to store OrderID and CustomerName
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);

-- Insert data into Orders
INSERT INTO Orders (OrderID, CustomerName)
VALUES
(101, 'John Doe'),
(102, 'Jane Smith'),
(103, 'Emily Clark');

-- 2. Create OrderProducts table for product details
CREATE TABLE OrderProducts (
    OrderID INT,
    Product VARCHAR(50),
    Quantity INT,
    PRIMARY KEY (OrderID, Product),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- Insert data into OrderProducts
INSERT INTO OrderProducts (OrderID, Product, Quantity)
VALUES
(101, 'Laptop', 2),
(101, 'Mouse', 1),
(102, 'Tablet', 3),
(102, 'Keyboard', 1),
(102, 'Mouse', 2),
(103, 'Phone', 1);

-- ================================================================
-- The database is now in Second Normal Form (2NF)
-- ================================================================
