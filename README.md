# Restaurant Business Analytics (MySQL)

This project analyzes a full year of pizza restaurant sales data (**21,350 orders** and **49,574 pizzas sold**) using **MySQL 8.0**. I built the entire workflow from scratch—starting from raw CSV files, designing a normalized 4-table database, auditing data quality, and writing SQL queries to answer business questions around revenue, menu performance, order basket habits, and peak kitchen hours.

---

## Project Snapshot
* **Total Gross Revenue:** $817,860.05 (across 358 operating days)
* **Total Orders:** 21,350 | **Total Pizzas Sold:** 49,574
* **Average Order Value (AOV):** $38.31 | **Avg Pizzas per Order:** 2.32
* **Highest Revenue Month:** July ($72,557.90) | **Biggest MoM Jump:** November (+9.95%)
* **Top Size:** Large (`L`) pizzas bring in **45.89%** ($375,318.70) of total revenue
* **Busiest Shift:** Lunch Rush (`12 PM – 3 PM`) drives **40.37%** ($330,137.30) of annual sales

---

## Database Schema
The 4 raw CSV files were structured into a normalized relational database (`restaurant_pizza_db`) with primary and foreign key constraints, plus a reusable view (`vw_order_line_items`) for reporting:

* **`pizza_types`** (`pizza_type_id` PK, `name`, `category`, `ingredients`) — 32 pizza varieties across 4 categories
* **`pizzas`** (`pizza_id` PK, `pizza_type_id` FK, `size`, `price`) — 96 SKU and size combinations
* **`orders`** (`order_id` PK, `order_date`, `order_time`) — 21,350 order records
* **`order_details`** (`order_details_id` PK, `order_id` FK, `pizza_id` FK, `quantity`) — 48,620 line items

---

## Repository Structure
```text
Restaurant-Business-Analytics-MySQL/
├── Dataset/                      # Raw CSV files (orders, order_details, pizzas, pizza_types)
├── Documentation/
│   └── Insights_Report.md         # Full business findings & practical recommendations
├── SQL/
│   ├── 01_Database_Setup.sql          # Creates restaurant_pizza_db database
│   ├── 02_Table_Creation.sql          # Relational tables, PK/FK constraints & indexes
│   ├── 03_Data_Import_Validation.sql  # Row counts & foreign key integrity checks
│   ├── 04_Data_Quality_Checks.sql     # NULL, duplicate, date & price/quantity range checks
│   ├── 05_Data_Cleaning.sql           # Builds the clean analytical view (vw_order_line_items)
│   ├── 06_Exploratory_Analysis.sql    # Baseline KPIs, category & size breakdowns
│   ├── 07_Revenue_Analysis.sql        # Gross revenue, AOV, MoM growth (LAG) & weekday splits
│   ├── 08_Product_Menu_Analysis.sql   # Top/bottom pizzas (DENSE_RANK), Pareto share & category winners
│   ├── 09_Order_Behavior_Analysis.sql # Basket size segments & co-ordered pizza pairs (self-join)
│   └── 10_Operational_Analysis.sql    # Hourly kitchen load, daypart shifts & weekday vs. weekend stats
└── README.md                      # Project overview and setup guide

## Key SQL Concepts Applied

> Schema & Data Prep: Relational modeling with PK/FK constraints, STR_TO_DATE / TIME cleaning, data quality audits, and SQL VIEW creation.

> Window Functions: LAG() for Month-over-Month revenue growth, DENSE_RANK() with PARTITION BY for category-wise rankings, and running sums for Pareto revenue share.

> CTEs & Segmentation: Multi-step WITH clauses and CASE WHEN grouping for order basket sizes and restaurant daypart shifts.

> Market Basket Self-Joins: Joining order_id on distinct items to find pizza pairs most frequently bought together.

-----------

## Main Takeaways & Recommendations

1. Trim Underperforming Menu Items: The Brie Carre Pizza sold only 490 units all year (1.42% of revenue), and XXL pizzas sold just 28 units. Dropping both reduces specialty ingredient waste and kitchen prep load.

2. Push 2-Pizza Combo Bundles: Nearly 38% of orders are single-pizza orders ($16.52 avg bill). Pairing top co-ordered combinations like The Hawaiian Pizza + The Thai Chicken Pizza or The Barbecue Chicken Pizza + The Pepperoni Pizza can lift solo buyers into 2-pizza orders ($32.99 avg bill).

3. Staff Heavily for Weekday Lunches: The 12 PM – 3 PM Lunch Rush generates 40.37% of annual revenue, and weekdays ($2,344.39/day) outperform weekends ($2,130.33/day) on daily average sales—meaning peak prep and oven staffing should center around 11:30 AM – 2:00 PM.

-----------

## How to Run This Project

1. Clone this repository and open MySQL Workbench (MySQL 8.0+).
2. Run SQL/01_Database_Setup.sql and SQL/02_Table_Creation.sql to set up the database and tables.
3. Import the 4 CSV files from Dataset/ into their matching tables.
4. Run scripts 03 through 10 in order to reproduce all validation checks, views, and analysis results.