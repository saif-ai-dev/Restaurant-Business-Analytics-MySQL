-- ============================================================
-- File: 03_Data_Import_Validation
-- Project: Restaurant Revenue, Customer & Operational Analytics
-- Purpose: Validate imported row counts and sample records
-- ============================================================

USE restaurant_pizza_db;

-- 1. Verify exact tables in the database 
SHOW TABLES;

-- 2. Check row counts across all 4 imported tables
SELECT 'pizza_types' AS table_name, COUNT(*) AS imported_rows FROM pizza_types UNION ALL
SELECT 'pizzas' AS table_name, COUNT(*) AS imported_rows FROM pizzas UNION ALL
SELECT 'orders' AS table_name, COUNT(*) AS imported_rows FROM orders UNION ALL
SELECT 'order_details' AS table_name, COUNT(*) AS imported_rows FROM order_details;

-- 3. Inspect sample rows from each table
SELECT * FROM pizza_types LIMIT 5;
SELECT * FROM pizzas LIMIT 5;
SELECT * FROM orders LIMIT 5;
SELECT * FROM order_details LIMIT 5;
