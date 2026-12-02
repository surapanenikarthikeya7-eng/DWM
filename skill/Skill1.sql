-- SKILL 1

CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(50),
    City VARCHAR(50),
    Email VARCHAR(100)
);

CREATE TABLE Products (
    Product_ID VARCHAR(10) PRIMARY KEY,
    Product_Name VARCHAR(50),
    Category VARCHAR(50),
    Price NUMERIC(10,2)
);

CREATE TABLE Sales (
    Sale_ID VARCHAR(10) PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Product_ID VARCHAR(10) REFERENCES Products(Product_ID),
    Quantity INT,
    Sale_Date DATE
);

-- OPTION A: Import the CSV files through pgAdmin:
-- Right-click table > Import/Export Data > Import
-- Format: csv | Encoding: UTF8 | Header: ON | Delimiter: ,
-- Import order: Customers, Products, Sales.
--
-- OPTION B: Use these INSERT statements instead of CSV import.

INSERT INTO Customers VALUES
(101, 'Rahul', 'Hyderabad', 'rahul@gmail.com'),
(102, 'Priya', 'Vijayawada', 'priya@gmail.com'),
(103, 'Amit', 'Chennai', 'amit@gmail.com'),
(104, 'Sneha', 'Bangalore', 'sneha@gmail.com'),
(105, 'Kiran', 'Hyderabad', 'kiran@gmail.com');
INSERT INTO Products VALUES
('P01', 'Laptop', 'Electronics', 55000),
('P02', 'Mobile', 'Electronics', 20000),
('P03', 'Keyboard', 'Accessories', 1500),
('P04', 'Mouse', 'Accessories', 800),
('P05', 'Monitor', 'Electronics', 12000);

INSERT INTO Sales VALUES
('S001', 101, 'P01', 1, '2026-01-05'),
('S002', 102, 'P02', 2, '2026-01-06'),
('S003', 103, 'P03', 3, '2026-01-07'),
('S004', 104, 'P04', 2, '2026-01-08'),
('S005', 105, 'P05', 1, '2026-01-09'),
('S006', 101, 'P02', 1, '2026-01-10'),
('S007', 102, 'P01', 1, '2026-01-11'),
('S008', 103, 'P04', 4, '2026-01-12');

-- Verify records
SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Sales;

-- INSERT: add a customer
INSERT INTO Customers
VALUES (106, 'Arjun', 'Mumbai', 'arjun@gmail.com');

SELECT * FROM Customers WHERE Customer_ID = 106;

-- UPDATE: change city
UPDATE Customers
SET City = 'Pune'
WHERE Customer_ID = 106;

SELECT * FROM Customers WHERE Customer_ID = 106;

-- DELETE: delete customer
DELETE FROM Customers
WHERE Customer_ID = 106;

SELECT * FROM Customers WHERE Customer_ID = 106;

-- SELECT: display customers from Hyderabad
SELECT *
FROM Customers
WHERE City = 'Hyderabad';
