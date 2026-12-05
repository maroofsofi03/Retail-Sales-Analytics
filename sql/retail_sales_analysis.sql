
-- =====================================================
-- RETAIL SALES ANALYTICS PROJECT
-- Database: retail_sales_db
-- Table: sales
-- Tool: MySQL Workbench
-- =====================================================

USE retail_sales_db;


-- =====================================================
-- 1. OVERALL BUSINESS KPIs
-- Total orders, gross revenue and total profit
-- =====================================================

SELECT
    COUNT(order_id) AS total_orders,
    ROUND(SUM(total_sales_inr), 2) AS total_revenue,
    ROUND(SUM(profit_inr), 2) AS total_profit
FROM sales;


-- =====================================================
-- 2. REVENUE BY CATEGORY
-- Identify the highest revenue-generating category
-- =====================================================

SELECT
    category,
    ROUND(SUM(total_sales_inr), 2) AS total_revenue
FROM sales
GROUP BY category
ORDER BY total_revenue DESC;


-- =====================================================
-- 3. PROFIT BY CATEGORY
-- Compare dataset-reported profit across categories
-- =====================================================

SELECT
    category,
    ROUND(SUM(profit_inr), 2) AS total_profit
FROM sales
GROUP BY category
ORDER BY total_profit DESC;


-- =====================================================
-- 4. MONTHLY REVENUE (CHRONOLOGICAL ORDER)
-- Analyse revenue trends over time
-- =====================================================

SELECT
    month,
    year,
    ROUND(SUM(total_sales_inr), 2) AS monthly_revenue
FROM sales
GROUP BY year, month_number, month
ORDER BY year, month_number;


-- =====================================================
-- 5. MONTHLY REVENUE (HIGHEST TO LOWEST)
-- Identify the highest revenue-generating month
-- =====================================================

SELECT
    month,
    year,
    ROUND(SUM(total_sales_inr), 2) AS monthly_revenue
FROM sales
GROUP BY year, month_number, month
ORDER BY monthly_revenue DESC;


-- =====================================================
-- 6. REVENUE BY CUSTOMER SEGMENT
-- Compare Wholesale, Online and Retail customers
-- =====================================================

SELECT
    customer_segment,
    COUNT(order_id) AS total_orders,
    ROUND(SUM(total_sales_inr), 2) AS total_revenue
FROM sales
GROUP BY customer_segment
ORDER BY total_revenue DESC;


-- =====================================================
-- 7. REVENUE BY REGION
-- Identify the best-performing sales region
-- =====================================================

SELECT
    region,
    COUNT(order_id) AS total_orders,
    ROUND(SUM(total_sales_inr), 2) AS total_revenue
FROM sales
GROUP BY region
ORDER BY total_revenue DESC;


-- =====================================================
-- 8. REVENUE BY PAYMENT METHOD
-- Compare revenue and order count by payment method
-- =====================================================

SELECT
    payment_method,
    COUNT(order_id) AS total_orders,
    ROUND(SUM(total_sales_inr), 2) AS total_revenue
FROM sales
GROUP BY payment_method
ORDER BY total_revenue DESC;


-- =====================================================
-- 9. AVERAGE ORDER VALUE BY CUSTOMER SEGMENT
-- Compare average spending across customer segments
-- =====================================================

SELECT
    customer_segment,
    COUNT(order_id) AS total_orders,
    ROUND(SUM(total_sales_inr), 2) AS total_revenue,
    ROUND(AVG(total_sales_inr), 2) AS average_order_value
FROM sales
GROUP BY customer_segment
ORDER BY average_order_value DESC;


-- =====================================================
-- 10. TOP 10 PRODUCTS BY REVENUE
-- Identify products generating the highest revenue
-- =====================================================

SELECT
    product_name,
    SUM(quantity_sold) AS total_quantity_sold,
    ROUND(SUM(total_sales_inr), 2) AS total_revenue
FROM sales
GROUP BY product_name
ORDER BY total_revenue DESC
LIMIT 10;


-- =====================================================
-- 11. TOP 10 PRODUCTS BY QUANTITY SOLD
-- Identify the most frequently sold products
-- =====================================================

SELECT
    product_name,
    SUM(quantity_sold) AS total_quantity_sold
FROM sales
GROUP BY product_name
ORDER BY total_quantity_sold DESC
LIMIT 10;


-- =====================================================
-- 12. AVERAGE CUSTOMER RATING BY CATEGORY
-- Compare customer satisfaction across categories
-- =====================================================

SELECT
    category,
    ROUND(AVG(customer_rating), 2) AS average_rating,
    COUNT(order_id) AS total_orders
FROM sales
GROUP BY category
ORDER BY average_rating DESC;


-- =====================================================
-- 13. LOW-RATED PRODUCTS
-- Find products with an average rating below 3
-- =====================================================

SELECT
    product_name,
    ROUND(AVG(customer_rating), 2) AS average_rating,
    COUNT(order_id) AS total_orders
FROM sales
GROUP BY product_name
HAVING AVG(customer_rating) < 3
ORDER BY average_rating ASC;


-- =====================================================
-- 14. GROSS REVENUE, DISCOUNT AND NET REVENUE
-- Compare revenue before and after discounts
-- =====================================================

SELECT
    category,
    ROUND(SUM(total_sales_inr), 2) AS gross_revenue,
    ROUND(SUM(discount_amount), 2) AS total_discount,
    ROUND(SUM(net_sales_after_discount), 2) AS net_revenue
FROM sales
GROUP BY category
ORDER BY net_revenue DESC;


-- =====================================================
-- 15. MONTHLY ORDER COUNT AND AVERAGE ORDER VALUE
-- Understand monthly order volume and spending
-- =====================================================

SELECT
    year,
    month,
    COUNT(order_id) AS total_orders,
    ROUND(AVG(total_sales_inr), 2) AS average_order_value
FROM sales
GROUP BY year, month_number, month
ORDER BY year, month_number;


-- =====================================================
-- 16. TOP 5 MONTHS BY ORDER COUNT
-- Identify months with the highest number of orders
-- =====================================================

SELECT
    year,
    month,
    COUNT(order_id) AS total_orders
FROM sales
GROUP BY year, month_number, month
ORDER BY total_orders DESC
LIMIT 5;


-- =====================================================
-- 17. QUARTERLY REVENUE ANALYSIS
-- Compare sales performance across quarters
-- =====================================================

SELECT
    year,
    quarter,
    COUNT(order_id) AS total_orders,
    ROUND(SUM(total_sales_inr), 2) AS total_revenue
FROM sales
GROUP BY year, quarter
ORDER BY year, quarter;


-- =====================================================
-- 18. PROFIT MARGIN BY CATEGORY
-- Calculate profit margin using dataset-reported values
-- =====================================================

SELECT
    category,
    ROUND(SUM(profit_inr), 2) AS total_profit,
    ROUND(SUM(total_sales_inr), 2) AS total_revenue,
    ROUND(
        SUM(profit_inr) / SUM(total_sales_inr) * 100,
        2
    ) AS profit_margin
FROM sales
GROUP BY category
ORDER BY profit_margin DESC;


-- =====================================================
-- 19. REGIONAL AVERAGE ORDER VALUE
-- Compare average order value across regions
-- =====================================================

SELECT
    region,
    COUNT(order_id) AS total_orders,
    ROUND(AVG(total_sales_inr), 2) AS average_order_value
FROM sales
GROUP BY region
ORDER BY average_order_value DESC;


-- =====================================================
-- 20. REVENUE BY DISCOUNT PERCENTAGE
-- Compare revenue and average order value at each
-- discount level
-- =====================================================

SELECT
    discount_percent,
    COUNT(order_id) AS total_orders,
    ROUND(SUM(total_sales_inr), 2) AS total_revenue,
    ROUND(AVG(total_sales_inr), 2) AS average_order_value
FROM sales
GROUP BY discount_percent
ORDER BY total_revenue DESC;


-- =====================================================
-- 21. AVERAGE ORDER VALUE BY PAYMENT METHOD
-- Compare average customer spending by payment method
-- =====================================================

SELECT
    payment_method,
    COUNT(order_id) AS total_orders,
    ROUND(SUM(total_sales_inr), 2) AS total_revenue,
    ROUND(AVG(total_sales_inr), 2) AS average_order_value
FROM sales
GROUP BY payment_method
ORDER BY average_order_value DESC;


-- =====================================================
-- 22. DUPLICATE ORDER CHECK
-- Check whether any order IDs appear more than once
-- =====================================================

SELECT
    order_id,
    COUNT(*) AS duplicate_count
FROM sales
GROUP BY order_id
HAVING COUNT(*) > 1;


-- =====================================================
-- 23. MISSING VALUE CHECK
-- Check important columns for NULL values
-- =====================================================

SELECT
    COUNT(*) AS total_rows,
    SUM(order_id IS NULL) AS missing_order_id,
    SUM(product_name IS NULL) AS missing_product,
    SUM(total_sales_inr IS NULL) AS missing_sales,
    SUM(customer_rating IS NULL) AS missing_rating,
    SUM(profit_inr IS NULL) AS missing_profit
FROM sales;


-- =====================================================
-- 24. FINAL BUSINESS KPI SUMMARY
-- Consolidated metrics for the project dashboard
-- =====================================================

SELECT
    COUNT(*) AS total_orders,
    SUM(quantity_sold) AS total_units_sold,
    ROUND(SUM(total_sales_inr), 2) AS gross_revenue,
    ROUND(SUM(discount_amount), 2) AS total_discount,
    ROUND(SUM(net_sales_after_discount), 2) AS net_revenue,
    ROUND(SUM(profit_inr), 2) AS total_profit,
    ROUND(AVG(customer_rating), 2) AS average_rating,
    ROUND(AVG(total_sales_inr), 2) AS average_order_value
FROM sales;

-- =====================================================
-- END OF RETAIL SALES ANALYSIS
-- =====================================================
