-- ============================================================
-- File: 02_Table_Creation
-- Project: Restaurant Revenue, Customer & Operational Analytics
-- Purpose: Create relational tables with keys and constraints
-- ============================================================

USE restaurant_pizza_db;

-- Drop child tables first if re-running the script
DROP TABLE IF EXISTS order_details;
DROP TABLE IF EXISTS pizzas;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS pizza_types;

-- 1. Parent Table: pizza_types
CREATE TABLE pizza_types (
    pizza_type_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    ingredients TEXT NOT NULL
    );
    
-- 2. Child Table: pizzas (references pizza_types)
CREATE TABLE pizzas (
    pizza_id VARCHAR(50) PRIMARY KEY,
    pizza_type_id VARCHAR(50) NOT NULL,
    size VARCHAR(10) NOT NULL,
    price DECIMAL(6, 2) NOT NULL,
    CONSTRAINT fk_pizzas_pizza_type
        FOREIGN KEY (pizza_type_id) REFERENCES pizza_types(pizza_type_id)
	);
    
-- 3. Parent Table: orders
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    order_time TIME NOT NULL
    );
    
-- 4. Child Table: order_details (references orders and pizzas)
CREATE TABLE order_details (
    order_details_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    pizza_id VARCHAR(50) NOT NULL,
    quantity INT NOT NULL,
    CONSTRAINT fk_order_details_order
        FOREIGN KEY (order_id) REFERENCES orders(order_id),
	CONSTRAINT fk_order_details_pizza
        FOREIGN KEY (pizza_id) REFERENCES pizzas(pizza_id)
);

-- Verify created tables
SHOW TABLES;
