-- Retrieve the total number of orders placed
Select count(order_id) as total_orders from orders;

-- Calculate the total revenue generated from pizza sales.

SELECT 
    ROUND(SUM(orders_details.quantity * pizzas.price),
            2) AS Total_Revenue
FROM
    orders_details
        JOIN
    pizzas ON pizzas.pizza_id = orders_details.pizza_id;  
    
-- Identify the highest-priced pizza.
Select pizza_types.name, pizzas.price 
from pizza_types
join pizzas on pizza_types.pizza_type_id = pizzas.pizza_type_id
order by pizzas.price DESC limit 1;

-- Identify the most common pizza size ordered.

Select pizzas.size, count(orders_details.order_details_id) as order_count
from pizzas
Join orders_details on orders_details.pizza_id = pizzas.pizza_id
group by pizzas.size 
order by order_count desc;

-- List the top 5 most ordered pizza types along with their quantities.

Select pizza_types.pizza_type_id as pizza_types , pizza_types.name, sum(orders_details.quantity) as order_count
from pizza_types
join pizzas on pizzas.pizza_type_id = pizza_types.pizza_type_id
join orders_details on orders_details.pizza_id = pizzas.pizza_id
group by pizza_types
order by order_count DESC limit 5;

-- Join the necessary tables to find the total quantity of each pizza category ordered

Select pizza_types.category , sum(orders_details.quantity) as quantity
from pizza_types
join pizzas on pizzas.pizza_type_id = pizza_types.pizza_type_id
join orders_details on orders_details.pizza_id = pizzas.pizza_id
group by pizza_types.category
order by quantity DESC;

-- Join relevant tables to find the category-wise distribution of pizzas.

Select category, count(name) from pizza_types
group by category;

-- Determine the distribution of orders by hour of the day.

Select hour(order_time) , count(order_id) from orders
group by hour(order_time);

-- Group the orders by date and calculate the average number of pizzas ordered per day.

SELECT 
    AVG(quantity)
FROM
    (SELECT 
        orders.order_date, SUM(orders_details.quantity) AS quantity
    FROM
        orders
    JOIN orders_details ON orders.order_id = orders_details.order_id
    GROUP BY orders.order_date) as order_quantity;
    
    -- Alternate using CTE
    
    WITH order_quantity AS (
    SELECT 
        orders.order_date, 
        SUM(orders_details.quantity) AS quantity
    FROM orders
    JOIN orders_details ON orders.order_id = orders_details.order_id
    GROUP BY orders.order_date
)
SELECT AVG(quantity) 
FROM order_quantity;

-- Determine the top 3 most ordered pizza types based on revenue.

Select pizza_types.name, 
Sum(orders_details.quantity * pizzas.price) as revenue
from pizza_types 
join pizzas on pizzas.pizza_type_id = pizza_types.pizza_type_id
join orders_details on orders_details.pizza_id = pizzas.pizza_id
group by pizza_types.name
order by revenue desc limit 3;

-- Calculate the percentage contribution of each pizza type to total revenue.

select pizza_types.category, Round(SUM(pizzas.price * orders_details.quantity)/(SELECT 
    ROUND(SUM(orders_details.quantity * pizzas.price),
            2) AS Total_Revenue
FROM
    orders_details
        JOIN
    pizzas ON pizzas.pizza_id = orders_details.pizza_id) *100,  2) as revenue
from pizza_types 
join pizzas on pizzas.pizza_type_id = pizza_types.pizza_type_id
join orders_details on orders_details.pizza_id = pizzas.pizza_id
group by pizza_types.category
order by revenue desc limit 3;

-- Analyze the cumulative revenue generated over time.

Select order_date, 
sum(revenue) over(order by order_date) as cumulative_sales from 
	(select orders.order_date, round(SUM(pizzas.price * orders_details.quantity), 2) as revenue
	from orders
	join orders_details on orders_details.order_id = orders.order_id
	join pizzas on pizzas.pizza_id = orders_details.pizza_id
	group by orders.order_date) as sales;
    
-- Determine the top 3 most ordered pizza types based on revenue for each pizza category.

  Select category, name , revenue
  from
	  (Select category, name, revenue,
	  Rank() over (partition by category order by revenue DESC) as category_ranks from 
		  (Select pizza_types.category, pizza_types.name, 
		  Sum(orders_details.quantity * pizzas.price) as revenue
		  from pizza_types
		  join pizzas on pizza_types.pizza_type_id = pizzas.pizza_type_id
		  join orders_details on orders_details.pizza_id = pizzas.pizza_id
		  group by pizza_types.category, pizza_types.name) as sales) as final_sales
where category_ranks <= 3;