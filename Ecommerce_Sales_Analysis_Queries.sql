USE superstore_db;

-- 1. Total Records
SELECT COUNT(*) 
FROM sales_analysis_flat;


-- 2. First 5 Records
SELECT * 
FROM sales_analysis_flat
LIMIT 5;


-- 3. Overall Sales Analysis
SELECT 
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(net_sales) AS total_sales,
    SUM(total_cost) AS total_cost
FROM sales_analysis_flat
WHERE order_status <> 'Cancelled';


-- 4. Monthly Sales Analysis
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    SUM(net_sales) AS monthly_sales
FROM sales_analysis_flat
WHERE order_status <> 'Cancelled'
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;


-- 5. Top 10 Best-Selling Products
SELECT
    product_name,
    SUM(quantity) AS total_quantity,
    SUM(net_sales) AS total_sales
FROM sales_analysis_flat
WHERE order_status <> 'Cancelled'
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;


-- 6. Category-wise Sales Analysis
SELECT
    category,
    SUM(quantity) AS total_quantity,
    SUM(net_sales) AS total_sales
FROM sales_analysis_flat
WHERE order_status <> 'Cancelled'
GROUP BY category
ORDER BY total_sales DESC;


-- 7. Payment Method Analysis
SELECT
    payment_method,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(net_sales) AS total_sales
FROM sales_analysis_flat
WHERE order_status <> 'Cancelled'
GROUP BY payment_method
ORDER BY total_sales DESC;


-- 8. Customer-wise Sales Analysis
SELECT
    customer_id,
    customer_name,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(net_sales) AS total_spent
FROM sales_analysis_flat
WHERE order_status <> 'Cancelled'
GROUP BY customer_id, customer_name
ORDER BY total_spent DESC
LIMIT 10;


-- 9. Order Status Analysis
SELECT
    order_status,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales_analysis_flat
GROUP BY order_status
ORDER BY total_orders DESC;


-- 10. Profit Analysis
SELECT
    category,
    SUM(net_sales) AS total_sales,
    SUM(total_cost) AS total_cost,
    SUM(net_sales - total_cost) AS estimated_profit
FROM sales_analysis_flat
WHERE order_status <> 'Cancelled'
GROUP BY category
ORDER BY estimated_profit DESC;


-- 11. Return Rate Analysis (PENDING)
-- return_status column sales_analysis_flat mein available nahi hai.


-- 12. City-wise Sales Analysis
SELECT
    city,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(net_sales) AS total_sales
FROM sales_analysis_flat
WHERE order_status <> 'Cancelled'
GROUP BY city
ORDER BY total_sales DESC
LIMIT 10;


SELECT * FROM returns LIMIT 5;
DESCRIBE returns;
-- Return Rate Analysis
SELECT
    COUNT(DISTINCT s.order_id) AS total_orders,
    COUNT(DISTINCT CASE
        WHEN r.order_item_id IS NOT NULL THEN s.order_id
    END) AS returned_orders,
    ROUND(
        COUNT(DISTINCT CASE
            WHEN r.order_item_id IS NOT NULL THEN s.order_id
        END) * 100.0 /
        COUNT(DISTINCT s.order_id), 2
    ) AS return_rate_percent
FROM sales_analysis_flat s
LEFT JOIN returns r
    ON s.order_item_id = r.order_item_id
WHERE s.order_status <> 'Cancelled';