
-- RETAIL SALES ANALYSIS PROJECT
-- Database: retail_sales

USE retail_sales;

-- 1. View all sales records
SELECT * FROM sales;

-- 2. Check table structure
DESCRIBE sales;

-- 3. Calculate total revenue
SELECT SUM(quantity * price) AS total_revenue
FROM sales;

-- 4. Product-wise sales analysis
SELECT
    product_name,
    SUM(quantity) AS total_quantity,
    SUM(quantity * price) AS total_revenue
FROM sales
GROUP BY product_name
ORDER BY total_revenue DESC;

-- 5. Customer-wise sales analysis
SELECT
    customer_name,
    COUNT(order_id) AS total_orders,
    SUM(quantity * price) AS total_spent
FROM sales
GROUP BY customer_name
ORDER BY total_spent DESC;

-- 6. Monthly sales analysis
SELECT
    MONTHNAME(order_date) AS sales_month,
    SUM(quantity * price) AS monthly_revenue
FROM sales
GROUP BY MONTH(order_date), MONTHNAME(order_date)
ORDER BY MONTH(order_date);

-- 7. Join sales and customers
SELECT
    sales.order_id,
    sales.customer_name,
    customers.city,
    customers.customer_type,
    sales.product_name,
    sales.price
FROM sales
INNER JOIN customers
ON sales.customer_name = customers.customer_name;

-- 8. CTE analysis
WITH customer_sales AS (
    SELECT
        customer_name,
        SUM(quantity * price) AS total_spent
    FROM sales
    GROUP BY customer_name
)
SELECT *
FROM customer_sales
WHERE total_spent > 50000
ORDER BY total_spent DESC;

-- 9. Window function
SELECT
    customer_name,
    total_spent,
    ROW_NUMBER() OVER (
        ORDER BY total_spent DESC
    ) AS customer_rank
FROM (
    SELECT
        customer_name,
        SUM(quantity * price) AS total_spent
    FROM sales
    GROUP BY customer_name
) AS customer_summary;

-- 10. CASE statement
SELECT
    order_id,
    customer_name,
    product_name,
    quantity * price AS order_value,
    CASE
        WHEN quantity * price >= 50000 THEN 'High Value'
        WHEN quantity * price >= 10000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS order_category
FROM sales
ORDER BY order_value DESC;

-- 11. Duplicate check
SELECT
    order_id,
    COUNT(*) AS duplicate_count
FROM sales
GROUP BY order_id
HAVING COUNT(*) > 1;

-- 12. NULL value check
SELECT *
FROM sales
WHERE order_date IS NULL
   OR customer_name IS NULL
   OR product_name IS NULL
   OR quantity IS NULL
   OR price IS NULL;

-- 13. Create product sales view
CREATE VIEW product_sales_summary AS
SELECT
    product_name,
    SUM(quantity) AS total_quantity,
    SUM(quantity * price) AS total_revenue
FROM sales
GROUP BY product_name;

-- 14. Region-wise sales analysis
SELECT
    region,
    SUM(quantity * price) AS total_revenue,
    SUM(quantity) AS total_quantity,
    COUNT(order_id) AS total_orders
FROM sales
GROUP BY region
ORDER BY total_revenue DESC;

-- 15. Overall sales KPIs
SELECT
    COUNT(order_id) AS total_orders,
    SUM(quantity) AS total_quantity,
    SUM(quantity * price) AS total_revenue,
    ROUND(AVG(quantity * price), 2) AS average_order_value,
    COUNT(DISTINCT customer_name) AS total_customers
FROM sales;
