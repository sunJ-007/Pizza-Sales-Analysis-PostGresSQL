Pizza Sales & Revenue Data Analysis (MySQL)

An end-to-end relational SQL analytics project querying a multi-table Pizza Sales transactional dataset (orders, orders_details, pizzas, and pizza_types) to solve 13 core business questions across revenue generation, menu performance, peak ordering hours, and category-level product rankings using MySQL.

📌 Project Overview & Business Objective

Quick-service restaurant (QSR) and pizzeria operations depend on menu engineering, peak-hour staffing, and high-margin SKU promotion to maximize profitability. This project transforms raw point-of-sale (POS) relational tables into actionable operational and merchandising insights by answering key questions around:
• Headline Commercial KPIs: Total order volume, cumulative revenue generation, and average daily pizza demand.
• Menu & Category Performance: Identifying top-selling pizza sizes, high-revenue specialty pies, and category-level revenue shares (Classic, Supreme, Veggie, Chicken).
• Temporal & Operational Demand: Analyzing hourly order distributions to optimize kitchen staffing and tracking cumulative revenue growth over time.

🛠️ Tech Stack & SQL Techniques

• Database: MySQL
• Relational Modeling & Joins: Multi-table INNER JOIN queries linking transactional line items (orders_details) with order headers (orders), SKU pricing/sizes (pizzas), and menu metadata (pizza_types).
• Advanced SQL Querying:
	• Window Functions: SUM() OVER (ORDER BY order_date) for running cumulative revenue and RANK() OVER (PARTITION BY category ORDER BY revenue DESC) for intra-category top-3 product rankings.
	• Common Table Expressions (CTEs) & Subqueries: Modular query structuring (WITH order_quantity AS (...)) and nested subqueries for daily averages and percentage revenue shares.
	• Date/Time & Numeric Aggregations: HOUR(order_time) extraction, ROUND(), SUM(), AVG(), and COUNT().

🗄️ Relational Database Schema

The analysis integrates four normalized tables:
1. orders: order_id, order_date, order_time
2. orders_details: order_details_id, order_id, pizza_id, quantity
3. pizzas: pizza_id, pizza_type_id, size (S, M, L, XL, XXL), price
4. pizza_types: pizza_type_id, name, category, ingredients

📋 13 Business Problems Solved


#	Business Question	Key SQL Techniques Used
1
	Retrieve the total number of orders placed	COUNT(order_id)
2
	Calculate the total revenue generated from pizza sales	Multi-table JOIN, ROUND(SUM(quantity * price), 2)
3
	Identify the highest-priced pizza on the menu	JOIN, ORDER BY price DESC LIMIT 1
4
	Identify the most common pizza size ordered	JOIN, GROUP BY size, COUNT(order_details_id)
5
	List the top 5 most ordered pizza types by quantity	3-table JOIN, SUM(quantity), LIMIT 5
6
	Find the total quantity ordered for each pizza category	3-table JOIN, GROUP BY category, SUM(quantity)
7
	Determine the category-wise distribution of pizzas on the menu	GROUP BY category, COUNT(name)
8
	Analyze the distribution of orders by hour of the day	HOUR(order_time), GROUP BY, COUNT(order_id)
9
	Group orders by date and calculate the average number of pizzas ordered per day	Subquery & CTE (WITH order_quantity AS (...)), AVG(quantity)
10
	Determine the top 3 most ordered pizza types based on revenue	3-table JOIN, SUM(quantity * price), LIMIT 3
11
	Calculate the percentage contribution of each pizza category to total revenue	Scalar subquery for total revenue, ROUND(... * 100, 2)
12
	Analyze the cumulative revenue generated over time	Window function SUM(revenue) OVER (ORDER BY order_date)
13
	Determine the top 3 pizza types by revenue within each pizza category	Nested subqueries, RANK() OVER (PARTITION BY category ORDER BY revenue DESC)


💡 Strategic Business Takeaways

• Peak-Hour Kitchen Staffing: Grouping orders via HOUR(order_time) pinpoints lunch and dinner rush windows, enabling managers to align prep schedules and delivery rider capacity with demand spikes.
• Menu Engineering & Upselling: Contrasting high-quantity items (Q5) against top-revenue items (Q10 & Q13) highlights which specialty pizzas drive high ticket value versus high order frequency—guiding combo deals and size-upgrade promotions.
• Category Portfolio Balance: Evaluating each category's percentage revenue share (Q11) alongside menu SKU count (Q7) identifies high-performing categories that punch above their menu weight.
