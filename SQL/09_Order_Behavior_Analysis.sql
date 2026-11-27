-- ============================================================
-- File: 09_Order_Behavior_Analysis
-- Project: Restaurant Revenue, Customer & Operational Analytics
-- Purpose: Analyze basket size, multi-item orders & pizza pairings
-- ============================================================

USE restaurant_pizza_db;

-- 1. Overall Order Basket KPIs (Avg, Min, Max Pizzas per Order)
WITH order_summary AS (
     SELECT
        order_id,
        SUM(quantity) AS pizzas_in_order,
        COUNT(DISTINCT pizza_id) AS unique_skus_in_order,
        ROUND(SUM(line_revenue), 2) AS order_total
	FROM vw_order_line_items
    GROUP BY order_id
)
SELECT 
    COUNT(order_id) AS total_orders,
    ROUND(AVG(pizzas_in_order), 2) AS avg_pizzas_per_order,
    MIN((pizzas_in_order)) AS min_pizzas_in_order,
	MAX((pizzas_in_order)) AS max_pizzas_in_order,
    ROUND(AVG(order_total), 2) AS avg_order_value
FROM order_summary;

-- 2. Basket Size Distribution (Single-pizza vs Multi_Pizza Orders)
WITH order_baskets AS (
     SELECT
        order_id,
        SUM(quantity) AS pizzas_in_order,
		ROUND(SUM(line_revenue), 2) AS order_total
	FROM vw_order_line_items
    GROUP BY order_id
)
SELECT 
	CASE
        WHEN pizzas_in_order = 1 THEN '1 Pizza (Solo Order)'
        WHEN pizzas_in_order = 2 THEN '2 Pizza (Pair Order)'
        WHEN pizzas_in_order = 3 THEN '3 Pizza (Small Group)'
        ELSE '4+ Pizzas (Party/Family)'
	END AS basket_segment,
    COUNT(order_id) AS total_orders,
    ROUND((COUNT(order_id) / (SELECT COUNT(DISTINCT order_id) FROM vw_order_line_items)) * 100, 2) AS order_share_pct,
    ROUND(AVG(order_total), 2) AS avg_segment_bill,
    ROUND(SUM(order_total), 2) AS segment_revenue
FROM order_baskets
GROUP BY basket_segment
ORDER BY total_orders DESC;

-- 3. Top 10 Most Frequently Co-Ordered Pizza Pairs (Combo Opportunities)
WITH distinct_order_pizzas AS (
    SELECT DISTINCT
        order_id,
        pizza_name
	FROM vw_order_line_items
)
SELECT
    a.pizza_name AS pizza_1,
    b.pizza_name AS pizza_2,
    COUNT(*) AS times_ordered_together
FROM distinct_order_pizzas a
JOIN distinct_order_pizzas b
	ON a.order_id = b.order_id
    AND a.pizza_name < b.pizza_name
GROUP BY a.pizza_name, b.pizza_name
ORDER BY times_ordered_together DESC
LIMIT 10;