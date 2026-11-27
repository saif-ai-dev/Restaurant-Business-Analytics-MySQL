-- ============================================================
-- File: 04_Data_Quality_Checks
-- Project: Restaurant Revenue, Customer & Operational Analytics
-- Purpose: Audit data for NULLs, blanks, duplicates, and anomalies
-- ============================================================

USE restaurant_pizza_db;

-- 1. Check for NULL or blank values across all tables
SELECT 'pizza_types' AS table_name,
   SUM(CASE WHEN pizza_type_id IS NULL OR TRIM(pizza_type_id) = '' THEN 1 ELSE 0 END) AS bad_pk,
   SUM(CASE WHEN name IS NULL OR TRIM(name) = '' THEN 1 ELSE 0 END) AS bad_name,
   SUM(CASE WHEN category IS NULL OR TRIM(category) = '' THEN 1 ELSE 0 END) AS bad_category,
   SUM(CASE WHEN ingredients IS NULL OR TRIM(ingredients) = '' THEN 1 ELSE 0 END) AS bad_ingredients
FROM pizza_types;

SELECT 'pizzas' AS table_name,
   SUM(CASE WHEN pizza_id IS NULL OR TRIM(pizza_id) = '' THEN 1 ELSE 0 END) AS bad_pk,
   SUM(CASE WHEN pizza_type_id IS NULL OR TRIM(pizza_type_id) = '' THEN 1 ELSE 0 END) AS bad_fk,
   SUM(CASE WHEN size IS NULL OR TRIM(size) = '' THEN 1 ELSE 0 END) AS bad_size,
   SUM(CASE WHEN price IS NULL OR TRIM(price) = '' THEN 1 ELSE 0 END) AS invalid_price
FROM pizzas;

SELECT 'orders' AS table_name,
   SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS bad_pk,
   SUM(CASE WHEN order_date IS NULL THEN 1 ELSE 0 END) AS bad_date,
   SUM(CASE WHEN order_time IS NULL THEN 1 ELSE 0 END) AS bad_time
FROM orders;

SELECT 'order_details' AS table_name,
   SUM(CASE WHEN order_details_id IS NULL THEN 1 ELSE 0 END) AS bad_pk,
   SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS bad_order_fk,
   SUM(CASE WHEN pizza_id IS NULL OR TRIM(pizza_id) = '' THEN 1 ELSE 0 END) AS bad_pizza_fk,
   SUM(CASE WHEN quantity IS NULL OR quantity <= 0 THEN 1 ELSE 0 END) AS invalid_qty
FROM order_details;

-- 2. Check date range, time range, and numeric min/max boundaries
SELECT MIN(order_date) AS min_date,
       MAX(order_date) AS max_date,   
       MIN(order_time) AS earliest_time,
	   MAX(order_time) AS latest_time
FROM orders;

SELECT MIN(price) AS min_price,
       MAX(price) AS max_price
FROM pizzas;

SELECT MIN(quantity) AS min_qty,
       MAX(quantity) AS max_qty
FROM order_details;

-- 4. Check distinct categories and pizza sizes for label consistency
SELECT DISTINCT category FROM pizza_types;
SELECT DISTINCT size FROM pizzas;

