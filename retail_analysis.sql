-- PROJECT: Retail Sales Analysis
-- TOOL: MySQL Workbench
-- DATABASE: retail_sales_analysis
-- DATASET: Supermarket Sales
-- OBJECTIVE: Analyse sales and identify business insights.
CREATE DATABASE retail_sales_analysis;
USE retail_sales_analysis;
SELECT COUNT(*) FROM sales;
DESCRIBE sales;
SELECT * FROM sales LIMIT 10;
SELECT COUNT(*)
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'retail_sales_analysis'
AND TABLE_NAME ='sales';
SELECT * FROM sales LIMIT 10;
SELECT DISTINCT city FROM sales;
SELECT DISTINCT 'product line' FROM sales 
GROUP BY Branch;
SELECT 
	COUNT(*) AS total_records,
    COUNT(City) AS city_records,
    COUNT(Quantity) AS quantity_records,
    COUNT(Date) AS date_records
FROM sales;
SELECT
    `Invoice ID`,
    COUNT(*) AS occurrences
FROM sales
GROUP BY `Invoice ID`
HAVING COUNT(*) > 1;
SELECT
    COUNT(*) - COUNT(`Invoice ID`) AS missing_invoice,
    COUNT(*) - COUNT(Branch) AS missing_branch,
    COUNT(*) - COUNT(City) AS missing_city,
    COUNT(*) - COUNT(`Customer type`) AS missing_customer,
    COUNT(*) - COUNT(Gender) AS missing_gender,
    COUNT(*) - COUNT(`Product line`) AS missing_product,
    COUNT(*) - COUNT(`Unit price`) AS missing_price,
    COUNT(*) - COUNT(Quantity) AS missing_quantity,
    COUNT(*) - COUNT(`Tax 5%`) AS missing_tax,
    COUNT(*) - COUNT(Total) AS missing_total,
    COUNT(*) - COUNT(Date) AS missing_date,
    COUNT(*) - COUNT(Time) AS missing_time,
    COUNT(*) - COUNT(Payment) AS missing_payment,
    COUNT(*) - COUNT(cogs) AS missing_cogs,
    COUNT(*) - COUNT(`gross margin percentage`) AS missing_margin,
    COUNT(*) - COUNT(`gross income`) AS missing_income,
    COUNT(*) - COUNT(Rating) AS missing_rating
FROM sales;
SELECT COUNT(*) AS blank_cities
FROM sales
WHERE TRIM(City) = '';
SELECT COUNT(*) AS blank_payments
FROM sales
WHERE TRIM(Payment) = '';
SELECT COUNT(DISTINCT City) AS total_cities
FROM sales;
SELECT COUNT(DISTINCT `Product line`) AS total_products
FROM sales;
SELECT DISTINCT Payment
FROM sales;
SELECT
    `Customer type`,
    COUNT(*) AS total_transactions
FROM sales
GROUP BY `Customer type`;
SELECT
    Branch,
    COUNT(*) AS total_transactions
FROM sales
GROUP BY Branch
ORDER BY total_transactions DESC;
SELECT SUM(CAST(REPLACE(Total, ',', '.') AS DECIMAL(12,2)))
AS total_revenue
FROM sales;
SELECT AVG(CAST(REPLACE(Total, ',', '.') AS DECIMAL(12,2)))
AS average_sales
FROM sales;
SELECT MAX(CAST(REPLACE(Total, ',', '.') AS DECIMAL(12,2)))
AS highest_sale
FROM sales;
SELECT
    `Product line`,
    SUM(CAST(REPLACE(Total, ',', '.') AS DECIMAL(12,2))) AS revenue
FROM sales
GROUP BY `Product line`
ORDER BY revenue DESC;
SELECT
    City,
    SUM(CAST(REPLACE(Total, ',', '.') AS DECIMAL(12,2))) AS revenue
FROM sales
GROUP BY City
ORDER BY revenue DESC;
SELECT
    Branch,
    SUM(CAST(REPLACE(Total, ',', '.') AS DECIMAL(12,2))) AS revenue
FROM sales
GROUP BY Branch
ORDER BY revenue DESC;
SELECT
    Branch,
    City,
    COUNT(*) AS transactions
FROM sales
GROUP BY Branch, City;
SELECT
    Payment,
    COUNT(*) AS transactions,
    SUM(CAST(REPLACE(Total, ',', '.') AS DECIMAL(12,2))) AS revenue
FROM sales
GROUP BY Payment
ORDER BY revenue DESC;
SELECT
    `Customer type`,
    COUNT(*) AS transactions,
    SUM(CAST(REPLACE(Total, ',', '.') AS DECIMAL(12,2))) AS revenue,
    AVG(CAST(REPLACE(Total, ',', '.') AS DECIMAL(12,2))) AS average_spending
FROM sales
GROUP BY `Customer type`;
SELECT
    Gender,
    COUNT(*) AS transactions,
    SUM(CAST(REPLACE(Total, ',', '.') AS DECIMAL(12,2))) AS revenue,
    AVG(CAST(REPLACE(Total, ',', '.') AS DECIMAL(12,2))) AS average_spending
FROM sales
GROUP BY Gender;

-- =====================================
-- 1. DATASET EXPLORATION
-- =====================================

-- View the first 10 records
SELECT * FROM sales LIMIT 10;

-- Total number of transactions
SELECT COUNT(*) AS total_transactions
FROM sales;

-- Total number of cities
SELECT COUNT(DISTINCT City) AS total_cities
FROM sales;

-- Total number of product lines
SELECT COUNT(DISTINCT `Product line`) AS total_product_lines
FROM sales;

-- =====================================
-- 2. DATA QUALITY CHECKS
-- =====================================

-- Check total records
SELECT COUNT(*) AS total_records
FROM sales;

-- Check missing values in important columns
SELECT
    COUNT(*) - COUNT(`Invoice ID`) AS missing_invoice_ids,
    COUNT(*) - COUNT(City) AS missing_cities,
    COUNT(*) - COUNT(Quantity) AS missing_quantities,
    COUNT(*) - COUNT(Total) AS missing_totals
FROM sales;

-- Check duplicate invoice IDs
SELECT COUNT(*) AS duplicate_invoice_ids
FROM (
    SELECT `Invoice ID`
    FROM sales
    GROUP BY `Invoice ID`
    HAVING COUNT(*) > 1
) AS duplicates;

-- =====================================
-- 3. OVERALL SALES ANALYSIS
-- =====================================

-- Calculate total revenue
SELECT SUM(CAST(REPLACE(Total, ',', '.') AS DECIMAL(12,2))) AS total_revenue
FROM sales;

-- Calculate average sales
SELECT AVG(CAST(REPLACE(Total, ',', '.') AS DECIMAL(12,2))) AS average_sales
FROM sales;

-- Find the highest sale
SELECT MAX(CAST(REPLACE(Total, ',', '.') AS DECIMAL(12,2))) AS highest_sale
FROM sales;

-- =====================================
-- 4. PRODUCT LINE ANALYSIS
-- =====================================

-- Revenue generated by each product line
SELECT
    `Product line`,
    SUM(CAST(REPLACE(Total, ',', '.') AS DECIMAL(12,2))) AS revenue
FROM sales
GROUP BY `Product line`
ORDER BY revenue DESC;

-- =====================================
-- 5. CITY AND BRANCH ANALYSIS
-- =====================================

-- Revenue generated by each city
SELECT
    City,
    SUM(CAST(REPLACE(Total, ',', '.') AS DECIMAL(12,2))) AS revenue
FROM sales
GROUP BY City
ORDER BY revenue DESC;

-- Revenue generated by each branch
SELECT
    Branch,
    SUM(CAST(REPLACE(Total, ',', '.') AS DECIMAL(12,2))) AS revenue
FROM sales
GROUP BY Branch
ORDER BY revenue DESC;

-- =====================================
-- 6. PAYMENT METHOD ANALYSIS
-- =====================================

-- Transactions and revenue by payment method
SELECT
    Payment,
    COUNT(*) AS transactions,
    SUM(CAST(REPLACE(Total, ',', '.') AS DECIMAL(12,2))) AS revenue
FROM sales
GROUP BY Payment
ORDER BY revenue DESC;

