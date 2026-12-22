-- Retail Sales Data Analysis
-- Table assumption: retail_sales
-- Import data/retail_sales_dataset.csv into a table named retail_sales.

-- 1. Preview records
SELECT * FROM retail_sales LIMIT 10;

-- 2. Total revenue and order count
SELECT
    COUNT(*) AS total_orders,
    SUM(sales) AS total_revenue,
    AVG(sales) AS average_order_value
FROM retail_sales;

-- 3. Sales by product category
SELECT category, SUM(sales) AS total_sales
FROM retail_sales
GROUP BY category
ORDER BY total_sales DESC;

-- 4. Sales by region
SELECT region, SUM(sales) AS total_sales
FROM retail_sales
GROUP BY region
ORDER BY total_sales DESC;

-- 5. Monthly sales trend
SELECT
    DATE_TRUNC('month', order_date) AS sales_month,
    SUM(sales) AS monthly_sales
FROM retail_sales
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY sales_month;

-- 6. Top 5 products by revenue
SELECT product, SUM(sales) AS total_sales
FROM retail_sales
GROUP BY product
ORDER BY total_sales DESC
LIMIT 5;

-- 7. Payment method distribution
SELECT payment_mode, COUNT(*) AS order_count, SUM(sales) AS total_sales
FROM retail_sales
GROUP BY payment_mode
ORDER BY order_count DESC;

-- 8. Customers with the highest spend
SELECT customer_id, SUM(sales) AS customer_sales
FROM retail_sales
GROUP BY customer_id
ORDER BY customer_sales DESC
LIMIT 10;

-- 9. Check for duplicate order IDs
SELECT order_id, COUNT(*) AS occurrences
FROM retail_sales
GROUP BY order_id
HAVING COUNT(*) > 1;

-- 10. Check invalid values
SELECT *
FROM retail_sales
WHERE quantity <= 0 OR unit_price <= 0 OR sales < 0
   OR sales <> quantity * unit_price;
