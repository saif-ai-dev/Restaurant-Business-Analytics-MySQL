-- ============================================================
-- File: 06_Exploratory_Analysis
-- Project: Restaurant Revenue, Customer & Operational Analytics
-- Purpose: Establish dataset baseline, counts, and distributions
-- ============================================================

USE restaurant_pizza_db;

-- 1. High-level dataset summary (baseline KPIs)
SELECT
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(order_details_id) AS total_order_lines,
    SUM(quantity) AS total_pizzas_sold,
    COUNT(DISTINCT pizza_type_id) AS unique_pizza_types,
    COUNT(DISTINCT pizza_id) AS total_menu_skus,
    COUNT(DISTINCT category) AS total_categories,
    COUNT(DISTINCT order_date) AS active_operating_days,
    MIN(order_date) AS start_date,
    MAX(order_date) AS end_date
FROM vw_order_line_items;

-- 2. Menu structure: Number of pizza varieties and SKUs per category
SELECT
    pt.category,
    COUNT(DISTINCT pt.pizza_type_id) AS pizza_varieties,
    COUNT(p.pizza_id) AS total_size_options,
    ROUND(MIN(p.price), 2) AS min_price,
    ROUND(MAX(p.price), 2) AS max_price,
    ROUND(AVG(p.price), 2) AS avg_menu_price
FROM pizza_types pt
JOIN pizzas p ON pt.pizza_type_id = p.pizza_type_id
GROUP BY pt.category
ORDER BY pizza_varieties DESC;

-- 3. Order volume and quantity distribution by category
SELECT
    category,
    COUNT(DISTINCT order_id) AS orders_containing_category,
    SUM(quantity) AS total_pizzas_sold
FROM vw_order_line_items
GROUP BY category
ORDER BY total_pizzas_sold DESC;

-- 4. Order volume and quantity distribution by Pizza SIZe
SELECT
	size,
    COUNT(DISTINCT order_id) AS  orders_containing_size,
    SUM(quantity) AS total_pizzas_sold
FROM vw_order_line_items
GROUP BY size
ORDER By total_pizzas_sold DESC;
