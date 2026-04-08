-- =========================================
-- E-COMMERCE SALES ANALYSIS (SQL)
-- =========================================
-- Dataset: Online Retail (~500k rows)
-- Objective: Analyze revenue, product performance, and country trends
-- Author: Farangiz
-- =========================================
-- 1. DATASET STRUCTURE
-- =========================================
-- Creating table structure
CREATE TABLE retail (
    InvoiceNo TEXT,
    StockCode TEXT,
    Description TEXT,
    Quantity INT,
    InvoiceDate TIMESTAMP,
    UnitPrice NUMERIC,
    CustomerID FLOAT,
    Country TEXT
);

-- =========================================
-- 2. DATA OVERVIEW
-- =========================================

-- Preview dataset
SELECT * 
FROM retail 
LIMIT 10;

-- Total number of transactions
SELECT COUNT(*) AS total_rows
FROM retail;

-- =========================================
-- 3. DATA QUALITY CHECK
-- =========================================

-- Checking range of quantity values (to identify returns and outliers)
SELECT MIN(quantity) AS min_quantity,
       MAX(quantity) AS max_quantity
FROM retail;

-- =========================================
-- 4. REVENUE ANALYSIS
-- =========================================

-- Total revenue (only valid sales)
SELECT SUM(quantity * unitprice) AS total_revenue
FROM retail
WHERE quantity > 0 
AND unitprice > 0;

-- =========================================
-- 5. TOP PRODUCTS BY QUANTITY
-- =========================================

-- Identifying most sold products (by quantity)
SELECT description, 
       quantity
FROM retail
ORDER BY quantity DESC
LIMIT 5;

-- =========================================
-- 6. TOP PRODUCTS BY REVENUE
-- =========================================

-- Excluding non-product entries (e.g., shipping)
SELECT description,
       SUM(quantity * unitprice) AS revenue
FROM retail
WHERE quantity > 0
AND description NOT IN ('POSTAGE', 'DOTCOM POSTAGE')
GROUP BY description
ORDER BY revenue DESC
LIMIT 5;

-- =========================================
-- 7. COUNTRY-LEVEL ANALYSIS
-- =========================================

-- Top countries by revenue
SELECT country,
       SUM(quantity * unitprice) AS revenue
FROM retail
WHERE quantity > 0
GROUP BY country
ORDER BY revenue DESC
LIMIT 5;

-- =========================================
-- 8. COUNTRY CLEANING (EIRE → Ireland)
-- =========================================

SELECT 
  CASE 
    WHEN country = 'EIRE' THEN 'Ireland'
    ELSE country
  END AS country_clean,
  SUM(quantity) AS total_sold
FROM retail
WHERE description = 'REGENCY CAKESTAND 3 TIER'
AND quantity > 0
GROUP BY country_clean
ORDER BY total_sold DESC
LIMIT 5;

-- =========================================
-- 9. TOP PRODUCTS IN UNITED KINGDOM
-- =========================================

SELECT description,
       SUM(quantity * unitprice) AS revenue
FROM retail     
WHERE country = 'United Kingdom'
AND quantity > 0
AND description NOT IN ('POSTAGE', 'DOTCOM POSTAGE')
GROUP BY description
ORDER BY revenue DESC
LIMIT 5;

-- =========================================
-- 10. PRODUCT PERFORMANCE BY COUNTRY
-- =========================================

-- Countries (excluding UK) buying the top product
SELECT country,
       SUM(quantity) AS total_sold,
       SUM(quantity * unitprice) AS revenue
FROM retail
WHERE description = 'REGENCY CAKESTAND 3 TIER'
AND quantity > 0
AND country != 'United Kingdom'
GROUP BY country
ORDER BY revenue DESC
LIMIT 5;

-- =========================================
-- 11. GERMANY MARKET ANALYSIS
-- =========================================

-- Identifying top products in Germany
SELECT description,
       SUM(quantity * unitprice) AS revenue,
       SUM(quantity) AS total_sold
FROM retail
WHERE country = 'Germany'
AND quantity > 0
AND description NOT IN ('POSTAGE', 'DOTCOM POSTAGE', 'Manual')
GROUP BY description
ORDER BY revenue DESC
LIMIT 5;