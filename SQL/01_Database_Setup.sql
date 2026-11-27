-- ============================================================
-- File: 01_Database_Setup
-- Project: Restaurant Revenue, Customer & Operational Analytics
-- Purpose: Create and select the project database
-- ============================================================

-- Create database if it does not already exist
CREATE DATABASE IF NOT EXISTS restaurant_pizza_db
	CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;
    
-- Select the newly created database
USE restaurant_pizza_db;

-- Verify active database
SELECT DATABASE() AS active_database;