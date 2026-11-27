# Pizza Sales & Operations Analysis — Key Findings (2015)

**Database:** `restaurant_pizza_db` (MySQL 8.0)  
**Scope:** 21,350 orders | 48,620 line items | 49,574 pizzas sold across 358 operating days

---

## Overview
After cleaning the raw CSV files and setting up a 4-table relational schema (`pizza_types`, `pizzas`, `orders`, `order_details`), I built a unified analytical view (`vw_order_line_items`) to answer core business questions around revenue drivers, menu performance, order basket behavior, and kitchen peak hours.

Across the full year, the store generated **$817,860.05 in gross revenue**, averaging **$2,284.53 per day** and **$38.31 per order** (2.32 pizzas per order).

---

## 1. Revenue & Monthly Trends (`07_Revenue_Analysis.sql`)
* **Peak vs. Slow Months:** July brought in the highest revenue at **$72,557.90** (1,935 orders), while October (**$64,027.60**) and September (**$64,180.05**) were the slowest months of the year.
* **Biggest Monthly Jump:** November saw a **+9.95% MoM revenue jump** ($70,395.35 vs. $64,027.60 in October), largely driven by Thanksgiving and Black Friday weekend traffic.
* **Large Size Carries the Business:** Large (`L`) pizzas alone brought in **45.89% of total revenue ($375,318.70)** across 18,956 units. Medium (`M`) contributed **30.49% ($249,382.25)** and Small (`S`) added **21.77% ($178,076.50)**.
* **XL & XXL Barely Sell:** `XL` (552 units, $14,076.00) and `XXL` (28 units, $1,006.60) combined made up less than **1.85%** of total sales.

---

## 2. Menu & Product Performance (`08_Product_Menu_Analysis.sql`)
* **Top 5 Revenue Generators (24.53% of total sales):**
  1. *The Thai Chicken Pizza* (Chicken) — **$43,434.25** (5.31% share)
  2. *The Barbecue Chicken Pizza* (Chicken) — **$42,768.00** (5.23% share)
  3. *The California Chicken Pizza* (Chicken) — **$41,409.50** (5.06% share)
  4. *The Classic Deluxe Pizza* (Classic) — **$38,180.50** (4.67% share)
  5. *The Spicy Italian Pizza* (Supreme) — **$34,831.25** (4.26% share)
* **Weakest Menu Item:** *The Brie Carre Pizza* (Supreme) finished last by a wide margin—only **490 pizzas sold** all year for **$11,588.50** (1.42% of revenue), despite requiring specialty cheese and ingredients.

---

## 3. Customer Order & Basket Behavior (`09_Order_Behavior_Analysis.sql`)
* **Order Size Breakdown:**
  * **1 Pizza (Solo orders):** 8,111 orders (**37.99%**) | Avg bill: **$16.52** | Total: **$133,967.95**
  * **2 Pizzas (Pair orders):** 6,152 orders (**28.81%**) | Avg bill: **$32.99** | Total: **$202,970.45**
  * **3 Pizzas (Small groups):** 3,207 orders (**15.02%**) | Avg bill: **$49.38** | Total: **$158,350.75**
  * **4+ Pizzas (Family / Party orders):** 3,880 orders (**18.17%**) | Avg bill: **$83.14** | Total: **$322,570.90**
* **Most Frequently Paired Pizzas (Co-Orders):**
  * *The Hawaiian Pizza* + *The Thai Chicken Pizza* — ordered together **270 times**
  * *The Barbecue Chicken Pizza* + *The Pepperoni Pizza* — ordered together **269 times**
  * *The Hawaiian Pizza* + *The Pepperoni Pizza* — ordered together **259 times**

---

## 4. Peak Hours & Kitchen Operations (`10_Operational_Analysis.sql`)
* **Lunch Rush is Stronger Than Dinner:** The **12 PM – 3 PM Lunch Rush** generated **40.37% of total revenue ($330,137.30)** and 20,018 pizzas, peaking sharply at **12:00 PM** (13.68% share, ~19 pizzas/day) and **1:00 PM** (12.97% share, ~17.9 pizzas/day). The **6 PM – 9 PM Dinner Rush** accounted for **32.06% ($262,170.95)**.
* **Weekdays Beat Weekends on Daily Average:** Weekdays (Mon–Fri) averaged **61.3 orders and $2,344.39/day**, compared to **55.6 orders and $2,130.33/day** on Weekends (Sat–Sun)—showing strong weekday office/lunch demand.
* **Busiest Single Days:** **Nov 27 (Black Friday)** hit the highest daily revenue at **$4,422.45** (264 pizzas), followed closely by **Nov 26 (Thanksgiving)** with **266 pizzas** sold ($4,405.95).

---

## Practical Next Steps for the Business
1. **Cut Dead Weight from the Menu:** Drop *The Brie Carre Pizza* (only 490 units sold) and remove `XXL` sizing (28 units all year) to reduce ingredient spoilage and prep complexity.
2. **Create 2-Pizza Combo Deals:** Almost **38% of customers** buy just 1 pizza ($16.52 avg bill). Bundling top co-ordered pairs like *Hawaiian + Thai Chicken* or *BBQ Chicken + Pepperoni* at a slight combo discount can nudge solo buyers toward 2-pizza orders ($32.99 avg bill).
3. **Shift Prep & Staffing to Weekday Lunches:** Since 40.37% of sales happen between 12 PM and 3 PM—and weekdays outperform weekends—kitchen prep and oven staffing should peak around **11:30 AM – 2:00 PM**, with extra stock prepped before Thanksgiving/Black Friday and July 4th.
4. **Run Fall Promo Offers:** Introduce weekday lunch discounts or loyalty deals in **September and October** to lift sales during the slowest months of the year.
5.