-- ======================================================
-- Project: Amazon E-commerce Sales Analysis
-- Author : Anju Somu
-- Database: amazon_sales
-- ======================================================

USE amazon_sales;

-- ======================================================
-- SECTION 1 : DATA EXPLORATION
-- ======================================================
-- 1.1. Preview the dataset

SELECT *
FROM amazon_sale_report
LIMIT 10;

-- 1.2. Total number of records/rows

SELECT COUNT(*) AS total_rows
FROM amazon_sale_report;

-- 1.3. Total number of columns

SELECT COUNT(*) AS total_columns
FROM information_schema.columns
WHERE table_schema = 'amazon_sales'
AND table_name = 'amazon_sale_report';

-- 1.4. View all column names

SHOW COLUMNS
FROM amazon_sale_report;

-- 1.5. Order status categories

SELECT DISTINCT status
FROM amazon_sale_report;

-- 1.6. Product categories

SELECT DISTINCT category
FROM amazon_sale_report
ORDER BY category;

-- 1.7. Check date range

SELECT 
MIN(date) AS first_order,
MAX(date) AS last_order
FROM amazon_sale_report;

-- 1.8. Check Currency

SELECT
    currency,
    COUNT(*) AS total_orders
FROM amazon_sale_report
GROUP BY currency;

-- 1.9. Check Country

SELECT
    ship_country,
    COUNT(*) AS total_orders
FROM amazon_sale_report
GROUP BY ship_country;

-- 1.10. Check B2B orders

SELECT
    b2b,
    COUNT(*) AS total_orders
FROM amazon_sale_report
GROUP BY b2b;


-- ======================================================
-- SECTION 2 : DATA CLEANING & QUALITY CHECKS
-- ======================================================

-- 2.1. Check Missing Values

SELECT
SUM(order_id IS NULL) AS missing_order_id,
SUM(date IS NULL) AS missing_date,
SUM(status IS NULL) AS missing_status,
SUM(amount IS NULL) AS missing_amount,
SUM(category IS NULL) AS missing_category,
SUM(ship_city IS NULL) AS missing_city,
SUM(ship_state IS NULL) AS missing_state
FROM amazon_sale_report; 

-- 2.2. Check NULL Values

SELECT 
SUM(order_id is NULL) AS order_id_nulls,
SUM(date IS NULL) AS date_nulls,
SUM(status IS NULL) AS status_nulls,
SUM(amount IS NULL) AS amount_nulls,
SUM(ship_city IS NULL) AS city_nulls
FROM amazon_sale_report;

-- 2.3. Check Duplicate Order IDs

SELECT
    order_id,
    COUNT(*) AS occurrences
FROM amazon_sale_report
GROUP BY order_id
HAVING COUNT(*) > 1 
ORDER BY occurrences DESC;

-- 2.4. Check Quantity values

SELECT 
   MIN(qty) AS minimum_quantity,
   MAX(qty) AS maximum_quantity,
   AVG(qty) AS average_quantity
   FROM amazon_sale_report;
   
   -- 2.5. Check Amount Values
   
   SELECT
MIN(amount) AS minimum_amount,
MAX(amount) AS maximum_amount,
AVG(amount) AS average_amount
FROM amazon_sale_report;


-- ======================================================
-- SECTION 3 : SALES ANALYSIS
-- ======================================================

-- 3.1. Total Sales Revenue

SELECT
    ROUND(SUM(amount), 2) AS total_revenue
FROM amazon_sale_report;

-- 3.2. Total Number of Orders

SELECT
    COUNT(*) AS total_orders
FROM amazon_sale_report;

-- 3.3. Average Order Value

SELECT
    ROUND(AVG(amount),2) AS average_order_value
FROM amazon_sale_report;

-- 3.4. Total Revenue by Order Status

SELECT
    status,
    ROUND(SUM(amount),2) AS revenue
FROM amazon_sale_report
GROUP BY status
ORDER BY revenue DESC;

-- 3.5. Number of Orders by Status

SELECT
    status,
    COUNT(*) AS total_orders
FROM amazon_sale_report
GROUP BY status
ORDER BY total_orders DESC;

-- ======================================================
-- SECTION 4 : PRODUCT ANALYSIS
-- ======================================================

-- 4.1. Best-selling orders by Product category

SELECT
    category,
    COUNT(*) AS total_orders
FROM amazon_sale_report
GROUP BY category
ORDER BY total_orders DESC;

-- 4.2. Quantity sold by Product category

SELECT
    category,
    SUM(qty) AS total_quantity_sold
FROM amazon_sale_report
GROUP BY category
ORDER BY total_quantity_sold DESC;

-- 4.3. Top 10 SKUs by Orders 
# SKU = Stock Keeping Unit

SELECT
    sku,
    COUNT(*) AS total_orders
FROM amazon_sale_report
GROUP BY sku
ORDER BY total_orders DESC
LIMIT 10;

-- 4.4. Top 10 ASINs
# ASIN = Amazon Standard Identification Number

SELECT
    asin,
    COUNT(*) AS total_orders
FROM amazon_sale_report
GROUP BY asin
ORDER BY total_orders DESC
LIMIT 10;

-- 4.5. Most Popular sizes

SELECT
    size,
    COUNT(*) AS total_orders
FROM amazon_sale_report
GROUP BY size
ORDER BY total_orders DESC;

-- 4.6. Most Popular styles

SELECT
    style,
    COUNT(*) AS total_orders
FROM amazon_sale_report
GROUP BY style
ORDER BY total_orders DESC;

-- 4.7. Revenue by Product Category

SELECT
    category,
    ROUND(SUM(amount),2) AS revenue
FROM amazon_sale_report
GROUP BY category
ORDER BY revenue DESC;

-- 4.8. Orders by Product Category

SELECT
    category,
    COUNT(*) AS total_orders
FROM amazon_sale_report
GROUP BY category
ORDER BY total_orders DESC;

-- 4.9. Average Revenue per Product Category

SELECT
    category,
    ROUND(AVG(amount),2) AS average_order_value
FROM amazon_sale_report
GROUP BY category
ORDER BY average_order_value DESC;

-- ======================================================
-- SECTION 5 : FULFILMENT ANALYSIS
-- ======================================================

-- 5.1. Orders by Fulfilment Method

SELECT
    fulfilment,
    COUNT(*) AS total_orders
FROM amazon_sale_report
GROUP BY fulfilment
ORDER BY total_orders DESC;

-- 5.2. Revenue by Fulfilment Method

SELECT
    fulfilment,
    ROUND(SUM(amount),2) AS total_revenue
FROM amazon_sale_report
GROUP BY fulfilment
ORDER BY total_revenue DESC;

-- 5.3. Orders by Courier Status

SELECT
    courier_status,
    COUNT(*) AS total_orders
FROM amazon_sale_report
GROUP BY courier_status
ORDER BY total_orders DESC;

-- 5.4. Order Status by Fulfilment Method

SELECT
    fulfilment,
    status,
    COUNT(*) AS total_orders
FROM amazon_sale_report
GROUP BY fulfilment, status
ORDER BY fulfilment, total_orders DESC;

-- 5.5. Orders by Fulfilled By

SELECT
    fulfilled_by,
    COUNT(*) AS total_orders
FROM amazon_sale_report
GROUP BY fulfilled_by
ORDER BY total_orders DESC;

-- 5.6. Revenue by Courier Status

SELECT
    courier_status,
    ROUND(SUM(amount),2) AS total_revenue
FROM amazon_sale_report
GROUP BY courier_status
ORDER BY total_revenue DESC;

-- ======================================================
-- SECTION 6 : SHIPPING ANALYSIS
-- ======================================================

-- 6.1. Top 10 States by Orders

SELECT
    ship_state,
    COUNT(*) AS total_orders
FROM amazon_sale_report
GROUP BY ship_state
ORDER BY total_orders DESC
LIMIT 10;

-- 6.2. Top 10 Cities by Orders

SELECT
    ship_city,
    COUNT(*) AS total_orders
FROM amazon_sale_report
GROUP BY ship_city
ORDER BY total_orders DESC
LIMIT 10;

-- 6.3. Top 10 States by Revenue

SELECT
    ship_state,
    ROUND(SUM(amount),2) AS total_revenue
FROM amazon_sale_report
GROUP BY ship_state
ORDER BY total_revenue DESC
LIMIT 10;

-- 6.4. Top 10 Cities by Revenue

SELECT
    ship_city,
    ROUND(SUM(amount),2) AS total_revenue
FROM amazon_sale_report
GROUP BY ship_city
ORDER BY total_revenue DESC
LIMIT 10;

-- 6.5. Orders by Ship Service Level

SELECT
    ship_service_level,
    COUNT(*) AS total_orders
FROM amazon_sale_report
GROUP BY ship_service_level
ORDER BY total_orders DESC;

-- 6.6. Revenue by Ship Service Level

SELECT
    ship_service_level,
    ROUND(SUM(amount),2) AS total_revenue
FROM amazon_sale_report
GROUP BY ship_service_level
ORDER BY total_revenue DESC;

-- ======================================================
-- SECTION 7 : CUSTOMER ANALYSIS
-- ======================================================

-- 7.1. Orders by Customer Type (B2B vs B2C)

SELECT
    b2b,
    COUNT(*) AS total_orders 
FROM amazon_sale_report
GROUP BY b2b;


-- 7.2. Revenue by Customer Type (B2B vs B2C)

SELECT
    b2b,
    ROUND(SUM(amount),2) AS total_revenue
FROM amazon_sale_report
GROUP BY b2b
ORDER BY total_revenue DESC;

-- =====================================
-- 8. Business Insights
-- =====================================

-- Business insights are documented in the README.md
-- Based on the findings from Sections 1–7.







