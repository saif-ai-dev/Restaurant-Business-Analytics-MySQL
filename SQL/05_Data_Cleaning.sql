-- ============================================================
-- File: 05_Data_Cleaning
-- Project: Restaurant Revenue, Customer & Operational Analytics
-- Purpose: Document data cleanliness and create analysis-ready view
-- ============================================================

USE restaurant_pizza_db;

-- 1. Check if any leading/trailing spaces exist in text columns
SELECT COUNT(*) AS untrimmed_names
FROM pizza_types
WHERE name != TRIM(name) OR category != TRIM(category);

-- 2. Create a clean, reusable analytical view joining all 4 tables
CREATE OR REPLACE VIEW vw_order_line_items AS
SELECT
    od.order_details_id,
    od.order_id,
    o.order_date,
    o.order_time,
    DAYNAME(o.order_date) AS day_of_week,
    MONTH(o.order_date) AS month_num,
    MONTHNAME(o.order_date) AS month_name,
    HOUR(o.order_time) AS order_hour,
    p.pizza_id,
    pt.pizza_type_id,
    pt.name AS pizza_name,
    pt.category,
    p.size,
    p.price AS unit_price,
    od.quantity,
    ROUND(od.quantity * p.price, 2) AS line_revenue
FROM order_details od
INNER JOIN orders o ON od.order_id = o.order_id
INNER JOIN pizzas p ON od.pizza_id = p.pizza_id
INNER JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id;

-- 3. Validate the view row count (MUST be 48620)
SELECT COUNT(*) AS total_view_rows FROM vw_order_line_items;