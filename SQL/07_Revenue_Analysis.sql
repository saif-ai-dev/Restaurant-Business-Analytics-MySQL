-- ============================================================
-- File: 07_Revenue_Analysis
-- Project: Restaurant Revenue, Customer & Operational Analytics
-- Purpose: Analyze overall revenue KPIs, trends, and drivers
-- ============================================================

USE restaurant_pizza_db;

-- 1. Executive Revenue KPIs (Total Revenue, AOV, Revenue per Pizza)
SELECT
	ROUND(SUM(line_revenue), 2) AS total_gross_revenue,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) As total_pizzas_sold,
    ROUND(SUM(line_revenue) / COUNT(DISTINCT order_id), 2) AS avg_order_value_aov,
    ROUND(SUM(line_revenue) / SUM(quantity), 2) AS avg_revenue_per_pizza,
    ROUND(SUM(line_revenue) / COUNT(DISTINCT order_date), 2) AS avg_daily_revenue
FROM vw_order_line_items;

-- 2. Monthly Revenue Trend & Month-over-Month Growth %
WITH monthly_sales AS (
     SELECT
         month_num,
         month_name,
         COUNT(DISTINCT order_id) AS total_orders,
         SUM(quantity) AS pizzas_sold,
         ROUND(SUM(line_revenue), 2) AS monthly_revenue
	FROM vw_order_line_items
    GROUP BY month_num, month_name
)
	SELECT
		month_num,
		month_name,
        total_orders,
        pizzas_sold,
        monthly_revenue,
        LAG(monthly_revenue) OVER (ORDER BY month_num) AS prev_month_revenue,
        ROUND(
			((monthly_revenue - LAG(monthly_revenue) OVER (ORDER BY month_num))
            / LAG(monthly_revenue) OVER (ORDER BY month_num)) * 100, 2) AS mom_growth_pct
FROM monthly_sales
ORDER BY month_num;

-- 3. Revenue Performance by Day of Week 
SELECT
	Day_of_week,
	COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) As pizzas_sold,
    ROUND(SUM(line_revenue), 2) AS total_revenue,
    ROUND(SUM(line_revenue) / COUNT(DISTINCT order_id), 2) AS avg_order_value,
    ROUND((SUM(line_revenue) / (SELECT SUM(line_revenue) FROM vw_order_line_items)) * 100, 2) AS revenue_share_pct
FROM vw_order_line_items
GROUP BY day_of_week
ORDER BY FIELD(day_of_week, 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday');

-- 4. Revenue Contribution by Pizza Category
SELECT
    category,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) As pizzas_sold,
    ROUND(SUM(line_revenue), 2) AS total_revenue,
    ROUND((SUM(line_revenue) / (SELECT SUM(line_revenue) FROM vw_order_line_items)) * 100, 2) AS revenue_share_pct
FROM vw_order_line_items
GROUP BY category
ORDER BY total_revenue DESC;

-- 5. Revenue Contribution By Pizza Size
SELECT
    size,
    SUM(quantity) As pizzas_sold,
    ROUND(SUM(line_revenue), 2) AS total_revenue,
    ROUND(AVG(unit_price), 2) AS avg_unit_price,
    ROUND((SUM(line_revenue) / (SELECT SUM(line_revenue) FROM vw_order_line_items)) * 100, 2) AS revenue_share_pct
FROM vw_order_line_items
GROUP BY size
ORDER BY total_revenue DESC;
    
    




     
     
     
 