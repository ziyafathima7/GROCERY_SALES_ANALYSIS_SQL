CREATE DATABASE grocery_sales;
USE grocery_sales;
CREATE TABLE customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(100),
    MiddleInitial VARCHAR(10),
    LastName VARCHAR(100),
    CityID INT,
    Address VARCHAR(255)
);
CREATE TABLE employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(100),
    MiddleInitial VARCHAR(10),
    LastName VARCHAR(100),
    BirthDate DATE,
    Gender VARCHAR(20),
    CityID INT,
    HireDate DATE
);
CREATE TABLE products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(255),
    Price DECIMAL(10,2),
    CategoryID INT,
    Class VARCHAR(50),
    ModifyDate DATETIME,
    Resistant VARCHAR(50),
    IsAllergic VARCHAR(10),
    VitalityDays INT
);
CREATE TABLE sales (
    SalesID INT PRIMARY KEY,
    Salesperson INT,
    CustomerID INT,
    ProductID INT,
    Quantity INT,
    Discount DECIMAL(5,2),
    TotalPrice DECIMAL(10,2),
    SalesDate DATETIME,

    FOREIGN KEY (CustomerID) REFERENCES customers(CustomerID),
    FOREIGN KEY (Salesperson) REFERENCES employees(EmployeeID),
    FOREIGN KEY (ProductID) REFERENCES products(ProductID)
);
SHOW TABLES;

-- QUERY 1: Display all customer records
SELECT * FROM customers;
-- What it shows:
-- Displays all customer details stored in the customers table.

-- QUERY 2: Display all employee records
SELECT * FROM employees;
-- What it shows:
-- Displays all employee details stored in the employees table.

-- QUERY 3: Display all product records
SELECT * FROM products;
-- What it shows:
-- Displays all product details stored in the products table.

-- QUERY 4: Display all sales records
SELECT * FROM sales;
-- What it shows:
-- Displays all sales transaction details stored in the sales table.

-- CLEANING:
-- QUERY 5: Check missing values in customers table
SELECT * FROM customers WHERE FirstName IS NULL
   OR MiddleInitial IS NULL
   OR LastName IS NULL
   OR CityID IS NULL
   OR Address IS NULL;
-- What it shows:
-- Displays customer records containing at least one missing value.

-- QUERY 6: Remove leading and trailing spaces from customer details
UPDATE customers SET
    FirstName = TRIM(FirstName),
    MiddleInitial = TRIM(MiddleInitial),
    LastName = TRIM(LastName),
    Address = TRIM(Address);
-- What it shows:
-- Removes unwanted leading and trailing spaces from customer names and addresses.

-- QUERY 7: Check missing values in employees table
SELECT * FROM employees WHERE FirstName IS NULL
   OR MiddleInitial IS NULL
   OR LastName IS NULL
   OR BirthDate IS NULL
   OR Gender IS NULL
   OR CityID IS NULL
   OR HireDate IS NULL;
-- What it shows:
-- Displays employee records containing missing values.

-- QUERY 8: Remove extra spaces from employee details
UPDATE employees SET
    FirstName = TRIM(FirstName),
    MiddleInitial = TRIM(MiddleInitial),
    LastName = TRIM(LastName),
    Gender = TRIM(Gender);
-- What it shows:
-- Removes leading and trailing spaces from employee text columns.

-- QUERY 9: Check missing values in products table
SELECT * FROM products WHERE ProductName IS NULL
   OR Price IS NULL
   OR CategoryID IS NULL
   OR Class IS NULL
   OR ModifyDate IS NULL
   OR Resistant IS NULL
   OR IsAllergic IS NULL
   OR VitalityDays IS NULL;
-- What it shows:
-- Displays product records containing at least one NULL value.

-- QUERY 10: Remove extra spaces from product details
UPDATE products SET
    ProductName = TRIM(ProductName),
    Class = TRIM(Class),
    Resistant = TRIM(Resistant),
    IsAllergic = TRIM(IsAllergic);
-- What it shows:
-- Removes leading and trailing spaces from product text columns.

-- QUERY 11: Check missing values in sales table
SELECT * FROM sales WHERE Salesperson IS NULL
   OR CustomerID IS NULL
   OR ProductID IS NULL
   OR Quantity IS NULL
   OR Discount IS NULL
   OR TotalPrice IS NULL
   OR SalesDate IS NULL;
-- What it shows:
-- Displays sales records containing at least one NULL value.

-- QUERY 12: Remove extra spaces from sales data
UPDATE sales SET Salesperson = TRIM(Salesperson);
-- What it shows:
-- Removes leading and trailing spaces from the Salesperson column.

-- QUERY 13: Update total sales price
UPDATE sales s JOIN products p ON s.ProductID = p.ProductID SET s.TotalPrice =
    (p.Price * s.Quantity) -
    (p.Price * s.Quantity * s.Discount);
-- What it shows:
-- Calculates and updates the total sales price
-- using product price, quantity and discount.
-- Findings:
-- The original TotalPrice column contained zero values.
-- The correct sales amounts are calculated and stored
-- after applying the respective discounts.

-- ANALYSIS:
-- QUERY 1: Find total number of sales transactions
SELECT COUNT(*) AS TotalSales FROM sales;                              -- 1
-- What it shows:
-- Displays the total number of sales transactions.
-- Findings:
-- The dataset contains 4,948 sales transactions.

-- QUERY 2: Calculate total sales revenue
SELECT SUM(TotalPrice) AS TotalRevenue FROM sales;                                    -- 2 
-- What it shows:
-- Calculates the total revenue generated from all sales transactions.
-- Findings:
-- The total revenue generated from all sales transactions is 3,184,073.16.

-- QUERY 3: Calculate average sales value
SELECT AVG(TotalPrice) AS AverageSales FROM sales;
-- What it shows:
-- Calculates the average value of a sales transaction.
-- Findings:
-- The average value of a sales transaction is approximately 643.51.

-- QUERY 4: Find the highest sales amount
SELECT MAX(TotalPrice) AS HighestSale FROM sales;
-- What it shows:
-- Displays the highest value among all sales transactions.
-- Findings:
-- The highest single sales transaction value is 2,470.75.

-- QUERY 5: Find the lowest sales amount
SELECT MIN(TotalPrice) AS LowestSale FROM sales;
-- What it shows:
-- Displays the lowest value among all sales transactions.
-- Findings:
-- The lowest single sales transaction value is 0.03.

SELECT
    s.SalesID,
    s.ProductID,
    p.Price,
    s.Quantity,
    s.Discount,
    s.TotalPrice
FROM sales s JOIN products p ON s.ProductID = p.ProductID WHERE s.TotalPrice = 0.03;

-- QUERY 6: Calculate total quantity sold
SELECT SUM(Quantity) AS TotalQuantitySold FROM sales;
-- What it shows:
-- Calculates the total number of product units sold across all transactions.
-- Findings:
-- A total of 63,182 product units were sold.

-- QUERY 7: Count total customers
SELECT COUNT(*) AS TotalCustomers FROM customers;
-- What it shows:
-- Displays the total number of customers in the database.
-- Findings:
-- The database contains 4,899 customers.

-- QUERY 8: Count total employees
SELECT COUNT(*) AS TotalEmployees FROM employees;
-- What it shows:
-- Displays the total number of employees in the database.
-- Findings:
-- The company has 23 employees.

-- QUERY 9: Count total products
SELECT COUNT(*) AS TotalProducts FROM products;
-- What it shows:
-- Displays the total number of products available in the database.
-- Findings:
-- The database contains 452 products.

-- QUERY 10: Calculate sales by employee gender
SELECT e.Gender,SUM(s.TotalPrice) AS TotalSales FROM sales s JOIN employees e ON s.Salesperson = e.EmployeeID GROUP BY e.Gender;
-- What it shows:
-- Displays the total sales revenue generated by employees of each gender.
-- Findings:
-- Male employees generated 21,03,588.39 in sales.
-- Female employees generated 10,80,484.77 in sales.
-- Male employees contributed higher total sales revenue.

-- QUERY 11: Calculate sales by product category
SELECT p.CategoryID,SUM(s.TotalPrice) AS TotalSales
FROM sales s JOIN products p ON s.ProductID = p.ProductID
GROUP BY p.CategoryID ORDER BY TotalSales DESC;
-- What it shows:
-- Displays total sales revenue generated by each product category,
-- arranged from highest to lowest.
-- Findings:
-- Category 1 generated the highest sales revenue.
-- Category 2 generated the lowest sales revenue.
-- Category 7 ranked second in total sales revenue.

-- QUERY 12: Find top 10 best-selling products
SELECT p.ProductName,SUM(s.Quantity) AS TotalQuantitySold FROM sales s
JOIN products p ON s.ProductID = p.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY TotalQuantitySold DESC LIMIT 10;
-- What it shows:
-- Displays the 10 products with the highest total quantities sold.
-- Findings:
-- Tea - English Breakfast is the best-selling product with 326 units sold.
-- Barramundi ranks second with 314 units sold.
-- Cheese - Boursin, Garlic / Herbs ranks third with 295 units sold.

-- QUERY 13: Calculate monthly sales revenue
SELECT MONTHNAME(SalesDate) AS Month,SUM(TotalPrice) AS TotalSales FROM sales
GROUP BY MONTH(SalesDate), MONTHNAME(SalesDate) ORDER BY MONTH(SalesDate);
-- What it shows:
-- Displays total sales revenue generated in each month.
-- Findings:
-- March recorded the highest sales revenue.
-- May recorded the lowest sales revenue.
-- Sales revenue varied across the five months.

-- Check the sales date range
SELECT MIN(SalesDate) AS FirstSaleDate,MAX(SalesDate) AS LastSaleDate FROM sales;
-- What it shows:
-- Displays the earliest and latest sales dates in the dataset.
-- Additional Finding:
-- The dataset covers January 1, 2018, to May 9, 2018.
-- May has data only until May 9, which may explain its lower sales revenue.

-- QUERY 14: Calculate yearly sales revenue
SELECT YEAR(SalesDate) AS Year, SUM(TotalPrice) AS TotalSales FROM sales GROUP BY YEAR(SalesDate);
-- What it shows:
-- Displays the total sales revenue generated in each year.
-- Findings:
-- All sales transactions belong to the year 2018.
-- Total sales revenue for 2018 was 3,184,073.16.

-- QUERY 15: Find top 10 customers by spending
SELECT c.CustomerID,c.FirstName,c.LastName,SUM(s.TotalPrice) AS TotalSpent FROM sales s
JOIN customers c ON s.CustomerID = c.CustomerID
GROUP BY c.CustomerID, c.FirstName, c.LastName
ORDER BY TotalSpent DESC LIMIT 10;
-- What it shows:
-- Displays the top 10 customers based on their total spending.
-- Findings:
-- Latisha Luna is the highest-spending customer,
-- with a total spending of 3,655.96.
-- Carlos Le ranks second, with 3,564.77.
-- Rusty Greer ranks third, with 3,249.75.

-- QUERY 16: Calculate sales revenue by product
SELECT p.ProductName,SUM(s.TotalPrice) AS TotalSales FROM sales s JOIN products p ON s.ProductID = p.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY TotalSales DESC LIMIT 10;
-- What it shows:
-- Displays the top 10 products based on total sales revenue.
-- Findings:
-- Barramundi generated the highest sales revenue of 26,085.17.
-- Cheese - Boursin, Garlic / Herbs ranked second with 23,667.98.
-- Pasta - Detalini, White, Fresh ranked third with 22,739.70.

-- QUERY 17: Find top 10 employees by sales revenue
SELECT e.EmployeeID,e.FirstName,e.LastName,SUM(s.TotalPrice) AS TotalSales FROM sales s
JOIN employees e ON s.Salesperson = e.EmployeeID
GROUP BY e.EmployeeID, e.FirstName, e.LastName
ORDER BY TotalSales DESC LIMIT 10;
-- What it shows:
-- Displays the top 10 employees based on total sales revenue.
-- Findings:
-- Warren Bartlett generated the highest sales revenue of 166,704.75.
-- Chadwick Cook ranked second with 157,949.74.
-- Wendi Buckley ranked third with 153,569.71.

-- QUERY 18: Calculate sales by customer city
SELECT c.CityID,SUM(s.TotalPrice) AS TotalSales FROM sales s
JOIN customers c ON s.CustomerID = c.CustomerID
GROUP BY c.CityID ORDER BY TotalSales DESC;
-- What it shows:
-- Displays total sales revenue generated from customers in each city, arranged from highest to lowest.
-- Findings:
-- CityID 95 generated the highest sales revenue of 52,041.30.
-- CityID 66 generated the lowest sales revenue of 18,236.30.

-- QUERY 19: Calculate sales revenue by discount
SELECT Discount,COUNT(*) AS TotalTransactions,SUM(TotalPrice) AS TotalSales FROM sales
GROUP BY Discount ORDER BY Discount;
-- What it shows:
-- Displays the number of sales transactions and total revenue generated at each discount rate.
-- Findings:
-- 3,970 transactions had no discount.
-- 488 transactions received a 10% discount.
-- 490 transactions received a 20% discount.
-- Most sales revenue came from transactions without discounts.

-- QUERY 20: Calculate average quantity per transaction
SELECT AVG(Quantity) AS AverageQuantity FROM sales;
-- What it shows:
-- Calculates the average number of product units purchased in each sales transaction.
-- Findings:
-- The average quantity purchased per sales transaction
-- is approximately 12.77 units.



-- ========================================== c
-- KEY BUSINESS INSIGHTS
-- ==========================================

-- INSIGHT 1: Overall Sales Performance
-- The business generated total sales revenue of 3,184,073.16
-- from 4,948 transactions, with an average transaction value of 643.51.

-- INSIGHT 2: Employee Performance
-- Warren Bartlett generated the highest sales revenue
-- of 166,704.75, followed by Chadwick Cook and Wendi Buckley.

-- INSIGHT 3: Product Performance
-- Barramundi generated the highest sales revenue of 26,085.17.
-- Tea - English Breakfast recorded the highest quantity sold,
-- with 326 units.

-- INSIGHT 4: Monthly Sales Performance
-- March recorded the highest monthly revenue of 783,056.82.
-- May recorded the lowest revenue of 200,554.80.
-- However, May contains data only until May 9, 2018.

-- INSIGHT 5: Customer Spending Behaviour
-- Latisha Luna was the highest-spending customer,
-- with total spending of 3,655.96.

-- INSIGHT 6: Discount Analysis
-- Out of 4,948 transactions, 3,970 transactions had no discount.
-- Transactions without discounts generated the highest total revenue.


-- ==========================================
-- BUSINESS RECOMMENDATIONS
-- ==========================================

-- RECOMMENDATION 1:
-- Maintain sufficient stock of popular products such as
-- Barramundi and Tea - English Breakfast to meet customer demand.

-- RECOMMENDATION 2:
-- Study the sales strategies of top-performing employees
-- and share effective practices with other employees
-- to improve overall sales performance.

-- RECOMMENDATION 3:
-- Use discounts strategically on selected products
-- to encourage purchases while maintaining profitability.
select quantity,productid from sales where quantity>20;