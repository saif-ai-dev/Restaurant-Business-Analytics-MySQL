-- ============================================================
-- File: 08_Product_Menu_Analysis
-- Project: Restaurant Revenue, Customer & Operational Analytics
-- Purpose: Identify top/bottom pizzas, category leaders & Pareto share
-- ============================================================

USE restaurant_pizza_db;

-- 1. Top 5 Best-Selling Pizzas by Total Revenue (with Pareto Cumulative %)
WITH pizza_perf AS (
    SELECT
        pizza_name,
        category,
        COUNT(DISTINCT order_id) AS total_orders,
        SUM(quantity) AS total_pizzas_sold,
        ROUND(SUM(line_revenue), 2) AS total_revenue,
        ROUND((SUM(line_revenue) / (SELECT SUM(line_revenue) FROM vw_order_line_items)) * 100, 2) AS revenue_share_pct
    FROM vw_order_line_items
    GROUP BY pizza_name, category
)
SELECT
    DENSE_RANK() OVER (ORDER BY total_revenue DESC) AS revenue_rank,
    pizza_name,
    category,
    total_orders,
    total_pizzas_sold,
    total_revenue,
    revenue_share_pct,
    ROUND(SUM(revenue_share_pct) OVER (ORDER BY total_revenue DESC), 2) AS cumulative_revenue_pct
FROM pizza_perf
ORDER BY revenue_rank
LIMIT 5;

-- 2. Top 5 Best-Selling Pizzas by Quantity Sold (Volume Leaders)
SELECT
    DENSE_RANK() OVER (ORDER BY SUM(quantity) DESC) AS volume_rank,
    pizza_name,
    category,
    SUM(quantity) AS total_pizzas_sold,
    ROUND(SUM(line_revenue), 2) AS total_revenue
FROM vw_order_line_items
GROUP BY pizza_name, category
ORDER BY volume_rank
LIMIT 5;

-- 3. Bottom 5 Underperforming Pizzas by Total Revenue
SELECT
    DENSE_RANK() OVER (ORDER BY SUM(line_revenue) ASC) AS bottom_rank,
    pizza_name,
    category,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_pizzas_sold,
    ROUND(SUM(line_revenue), 2) AS total_revenue,
    ROUND((SUM(line_revenue) / (SELECT SUM(line_revenue) FROM vw_order_line_items)) * 100, 2) AS revenue_share_pct
FROM vw_order_line_items
GROUP BY pizza_name, category
ORDER BY total_revenue ASC
LIMIT 5;

-- 4. #1 Best-Selling Pizza within Each Category (by Revenue)
WITH category_ranked AS (
    SELECT
        category,
        pizza_name,
        SUM(quantity) AS total_pizzas_sold,
        ROUND(SUM(line_revenue), 2) AS total_revenue,
        DENSE_RANK() OVER (PARTITION BY category ORDER BY SUM(line_revenue) DESC) AS rank_in_category
    FROM vw_order_line_items
    GROUP BY category, pizza_name
)
SELECT
    category,
    pizza_name AS top_pizza_in_category,
    total_pizzas_sold,
    total_revenue
FROM category_ranked
WHERE rank_in_category = 1
ORDER BY total_revenue DESC;