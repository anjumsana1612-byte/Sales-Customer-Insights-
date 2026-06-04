create database internship

use internship

CREATE TABLE orders (
    OrderID VARCHAR(20),
    CustomerID VARCHAR(20),
    CustomerName VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Category VARCHAR(50),
    Product VARCHAR(100),
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    Discount_Pct INT,
    PaymentMethod VARCHAR(50),
    OrderDate DATE,
    Status VARCHAR(20),
    Rating INT,
    TotalAmount DECIMAL(10,2)
);

select * from orders


CREATE TABLE customers_ref (
    CustomerID VARCHAR(20) PRIMARY KEY,
    CustomerName VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50)
);

ALTER TABLE orders
ADD CONSTRAINT fk_customer
FOREIGN KEY (CustomerID) REFERENCES customers_ref(CustomerID);




BULK INSERT orders
FROM 'C:\Users\Navya K\Downloads\Orders.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n'
);

select * from orders

select * from customers_ref



CREATE TABLE temp_customers (
    CustomerID VARCHAR(20),
    CustomerName VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50)
);


BULK INSERT temp_customers
FROM 'C:\Users\Navya K\Downloads\customers_ref.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n'
);

INSERT INTO customers_ref (CustomerID, CustomerName, Email, Phone, City)
SELECT DISTINCT *
FROM temp_customers;

select * from customers_ref

--1 Count rows and distinct OrderIDs
SELECT 
    COUNT(*) AS total_rows,
    COUNT(DISTINCT OrderID) AS unique_orders
FROM orders;

--2 Count NULL values

SELECT
    SUM(CASE WHEN OrderID IS NULL THEN 1 ELSE 0 END) AS null_OrderID,
    SUM(CASE WHEN CustomerID IS NULL THEN 1 ELSE 0 END) AS null_CustomerID,
    SUM(CASE WHEN CustomerName IS NULL THEN 1 ELSE 0 END) AS null_CustomerName,
    SUM(CASE WHEN Email IS NULL THEN 1 ELSE 0 END) AS null_Email,
    SUM(CASE WHEN Phone IS NULL THEN 1 ELSE 0 END) AS null_Phone,
    SUM(CASE WHEN City IS NULL THEN 1 ELSE 0 END) AS null_City,
    SUM(CASE WHEN Category IS NULL THEN 1 ELSE 0 END) AS null_Category,
    SUM(CASE WHEN Product IS NULL THEN 1 ELSE 0 END) AS null_Product,
    SUM(CASE WHEN Quantity IS NULL THEN 1 ELSE 0 END) AS null_Quantity,
    SUM(CASE WHEN UnitPrice IS NULL THEN 1 ELSE 0 END) AS null_UnitPrice,
    SUM(CASE WHEN Discount_Pct IS NULL THEN 1 ELSE 0 END) AS null_Discount_Pct,
    SUM(CASE WHEN PaymentMethod IS NULL THEN 1 ELSE 0 END) AS null_PaymentMethod,
    SUM(CASE WHEN OrderDate IS NULL THEN 1 ELSE 0 END) AS null_OrderDate,
    SUM(CASE WHEN Status IS NULL THEN 1 ELSE 0 END) AS null_Status,
    SUM(CASE WHEN Rating IS NULL THEN 1 ELSE 0 END) AS null_Rating,
    SUM(CASE WHEN TotalAmount IS NULL THEN 1 ELSE 0 END) AS null_TotalAmount
FROM orders;


--3 Find duplicates

SELECT OrderID, COUNT(*) AS duplicate_count
FROM orders
GROUP BY OrderID
HAVING COUNT(*) > 1;

--4 Identify invalid data

-- Negative or zero quantity
SELECT * FROM orders
WHERE Quantity <= 0;

-- Invalid price
SELECT * FROM orders
WHERE UnitPrice <= 0;

-- Invalid rating
SELECT * FROM orders
WHERE Rating < 0 OR Rating > 5;

-- Missing important fields
SELECT * FROM orders
WHERE CustomerID IS NULL OR OrderID IS NULL;

--5 Clean data using UPDATE/DELETE
-- Replace NULL city with 'Unknown'
UPDATE orders
SET City = 'Unknown'
WHERE City IS NULL;

select * from orders

-- Remove invalid quantity rows
DELETE FROM orders
WHERE Quantity <= 0;

 select Quantity from orders


UPDATE orders
SET 
    CustomerID     = ISNULL(CustomerID, 'Unknown'),
    CustomerName   = ISNULL(CustomerName, 'Unknown'),
    Email          = ISNULL(Email, 'noemail@gmail.com'),
    Phone          = ISNULL(Phone, '0000000000'),
    City           = ISNULL(City, 'Unknown'),
    Category       = ISNULL(Category, 'Others'),
    Product        = ISNULL(Product, 'Unknown Product'),
    Quantity       = ISNULL(Quantity, 0),
    UnitPrice      = ISNULL(UnitPrice, 0),
    Discount_Pct   = ISNULL(Discount_Pct, 0),
    PaymentMethod  = ISNULL(PaymentMethod, 'Unknown'),
    OrderDate      = ISNULL(OrderDate, '2000-01-01'),
    Status         = ISNULL(Status, 'Pending'),
    Rating         = ISNULL(Rating, 0),
    TotalAmount    = ISNULL(TotalAmount, 0)
WHERE
    CustomerID IS NULL OR
    CustomerName IS NULL OR
    Email IS NULL OR
    Phone IS NULL OR
    City IS NULL OR
    Category IS NULL OR
    Product IS NULL OR
    Quantity IS NULL OR
    UnitPrice IS NULL OR
    Discount_Pct IS NULL OR
    PaymentMethod IS NULL OR
    OrderDate IS NULL OR
    Status IS NULL OR
    Rating IS NULL OR
    TotalAmount IS NULL;

    --6 Revenue analysis by category
     SELECT 
    Category,SUM(TotalAmount) AS total_revenue
FROM orders
GROUP BY Category
ORDER BY total_revenue DESC;


--7 Top cities and customers
--Top Cities
SELECT TOP 5 
City,SUM(TotalAmount) AS revenue
FROM orders
GROUP BY City
ORDER BY revenue DESC;


--Top Customers
SELECT TOP 5 
CustomerID, SUM(TotalAmount) AS total_spent
FROM orders
GROUP BY CustomerID
ORDER BY total_spent DESC;


--8 Monthly trends and ratings analysis
-- Monthly Revenue
SELECT 
FORMAT(OrderDate, 'yyyy-MM') AS month,
SUM(TotalAmount) AS revenue
FROM orders
GROUP BY FORMAT(OrderDate, 'yyyy-MM')
ORDER BY month;

--Average Rating by Month
SELECT 
FORMAT(OrderDate, 'yyyy-MM') AS month,
AVG(Rating) AS avg_rating
FROM orders
GROUP BY FORMAT(OrderDate, 'yyyy-MM')
ORDER BY month;


--“I performed data cleaning, duplicate detection, null handling, and revenue analysis using SQL. 
--sssThen I analyzed trends by month and identified top-performing categories and customers.”