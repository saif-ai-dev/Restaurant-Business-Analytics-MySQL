-- ============================================================
-- File: 10_Operational_Analysis
-- Project: Restaurant Revenue, Customer & Operational Analytics
-- Purpose: Analyze hourly rush, daypart shifts, and peak dates
-- ============================================================

USE restaurant_pizza_db;

-- 1. Hourly Order Volume & Kitchen Load (Peak Hours Analysis)
SELECT
    order_hour,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_pizzas_sold,
    ROUND(SUM(line_revenue), 2) AS total_revenue,
    ROUND(SUM(quantity) / COUNT(DISTINCT order_date), 1) AS avg_pizzas_per_active_day,
    ROUND((SUM(line_revenue) / (SELECT SUM(line_revenue) FROM vw_order_line_items)) * 100, 2) AS revenue_share_pct
FROM vw_order_line_items
GROUP BY order_hour
ORDER BY order_hour;

-- 2. Restaurant Shift / Daypart Performance
WITH hourly_classified AS (
    SELECT
        order_id,
        quantity,
        line_revenue,
        CASE
            WHEN order_hour BETWEEN 9 AND 11 THEN '1. Morning Prep / Early Lunch (9 AM - 11 AM)'
            WHEN order_hour BETWEEN 12 AND 15 THEN '2. Lunch Rush (12 PM - 3 PM)'
            WHEN order_hour BETWEEN 16 AND 17 THEN '3. Afternoon Lull (4 PM - 5 PM)'
            WHEN order_hour BETWEEN 18 AND 21 THEN '4. Dinner Rush (6 PM - 9 PM)'
            ELSE '5. Late Night (10 PM - 11 PM)'
        END AS daypart_shift
    FROM vw_order_line_items
)
SELECT
    daypart_shift,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_pizzas_sold,
    ROUND(SUM(line_revenue), 2) AS total_revenue,
    ROUND((SUM(line_revenue) / (SELECT SUM(line_revenue) FROM vw_order_line_items)) * 100, 2) AS revenue_share_pct
FROM hourly_classified
GROUP BY daypart_shift
ORDER BY daypart_shift;

-- 3. Top 5 Busiest Single Days of the Year (Peak Capacity Stress-Test)
SELECT
    order_date,
    day_of_week,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_pizzas_sold,
    ROUND(SUM(line_revenue), 2) AS daily_revenue
FROM vw_order_line_items
GROUP BY order_date, day_of_week
ORDER BY total_pizzas_sold DESC
LIMIT 5;

-- 4. Weekend vs Weekday Operational Comparison
SELECT
    CASE
        WHEN day_of_week IN ('Saturday', 'Sunday') THEN 'Weekend (Sat - Sun)'
        ELSE 'Weekday (Mon - Fri)'
    END AS day_type,
    COUNT(DISTINCT order_date) AS operating_days,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(COUNT(DISTINCT order_id) / COUNT(DISTINCT order_date), 1) AS avg_orders_per_day,
    ROUND(SUM(quantity) / COUNT(DISTINCT order_date), 1) AS avg_pizzas_per_day,
    ROUND(SUM(line_revenue) / COUNT(DISTINCT order_date), 2) AS avg_revenue_per_day
FROM vw_order_line_items
GROUP BY day_type
ORDER BY avg_revenue_per_day DESC;