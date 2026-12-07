-- ============================================================================
-- Project:      E-Commerce Sales & Operations Analytics
-- Database:     PostgreSQL (Database: Ecommerce_Cleaned)
-- Table:        ecommerce_cleaned
-- Author:       Ahmad Ali
-- Description:  Exploratory and KPI extraction queries used in pgAdmin to 
--               validate data ingestion and generate business metrics for 
--               Power BI reporting.
-- ============================================================================


-- ----------------------------------------------------------------------------
-- 1. DATA VERIFICATION
-- ----------------------------------------------------------------------------

-- Q1: Preview sample records to verify table ingestion and column formatting
SELECT 
    "Order_ID",
    "Order_Date",
    "Month",
    "Product",
    "Net_Amount",
    "Order_Status"
FROM ecommerce_cleaned
LIMIT 5;


-- ----------------------------------------------------------------------------
-- 2. EXECUTIVE KPI SUMMARY
-- ----------------------------------------------------------------------------

-- Q2: Calculate total number of valid orders processed
SELECT 
    COUNT(*) AS total_orders
FROM ecommerce_cleaned;

-- Q3: Calculate total net revenue (after discounts) across all orders
SELECT 
    SUM("Net_Amount") AS total_net_sales
FROM ecommerce_cleaned;


-- ----------------------------------------------------------------------------
-- 3. PRODUCT PERFORMANCE ANALYSIS
-- ----------------------------------------------------------------------------

-- Q4: Rank products by total net sales (highest to lowest)
SELECT 
    "Product" AS product,
    SUM("Net_Amount") AS total_sales
FROM ecommerce_cleaned
GROUP BY "Product"
ORDER BY total_sales DESC;

-- Q5: Rank products by total profit contribution (highest to lowest)
SELECT 
    "Product" AS product,
    SUM("Profit") AS total_profit
FROM ecommerce_cleaned
GROUP BY "Product"
ORDER BY total_profit DESC;


-- ----------------------------------------------------------------------------
-- 4. GEOGRAPHIC & MONTHLY TRENDS
-- ----------------------------------------------------------------------------

-- Q6: Identify top-performing cities by net sales
SELECT 
    "City" AS city,
    SUM("Net_Amount") AS total_sales
FROM ecommerce_cleaned
GROUP BY "City"
ORDER BY total_sales DESC;

-- Q7: Analyze monthly net sales distribution
SELECT 
    "Month" AS order_month,
    SUM("Net_Amount") AS total_sales
FROM ecommerce_cleaned
GROUP BY "Month"
ORDER BY total_sales DESC;


-- ----------------------------------------------------------------------------
-- 5. PAYMENT MODE & FULFILLMENT ANALYSIS
-- ----------------------------------------------------------------------------

-- Q8: Evaluate customer payment method preferences by order volume
SELECT 
    "Payment_Mode" AS payment_mode,
    COUNT(*) AS total_orders
FROM ecommerce_cleaned
GROUP BY "Payment_Mode"
ORDER BY total_orders DESC;

-- Q9: Audit all cancelled orders to inspect affected products, cities, and values
SELECT *
FROM ecommerce_cleaned
WHERE "Order_Status" = 'Cancelled';