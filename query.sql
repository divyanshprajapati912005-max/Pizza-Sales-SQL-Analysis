-- Q1 Retrieve the total number of orders placed. 
SELECT 
    COUNT(order_id) AS total_orders
FROM
    orders;


-- Q2 Calculating total revenue of the pizza sales
SELECT 
    ROUND(SUM(order_details.quantity * pizzas.price),
            2) AS total_Revenue
FROM
    order_details
        JOIN
    pizzas ON pizzas.pizza_id = order_details.pizza_id;
    
    
    
    
-- Q3 Identify the highest pizza price.

SELECT 
    pizza_types.name, pizza.size, pizzas.price
FROM
    pizza_types
        JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
ORDER BY pizzas.price DESC
LIMIT 1;


-- Q4: Identify the  most common pizza size ordered.
SELECT 
    p.size,
    COUNT(od.order_details_id) AS order_lines,
    SUM(od.quantity) AS total_quantity
FROM
    pizzas AS p
        JOIN
    order_details AS od ON p.pizza_id = od.pizza_id
GROUP BY p.size
ORDER BY total_quantity DESC
LIMIT 1;


-- Q5 List the top 5 most ordered pizza type along with their quantites.

SELECT 
    pizza_types.name,
    SUM(order_details.quantity) AS total_quantity
FROM
    pizzas
        JOIN
    order_details ON pizzas.pizza_id = order_details.pizza_id
        JOIN
    pizza_types ON pizza_types.pizza_type_id = pizzas.pizza_type_id
GROUP BY pizza_types.name
ORDER BY total_quantity DESC
LIMIT 5;


-- Q6 join the necessary tables to find the total quantity of each pizza category ordered.

SELECT 
    pizza_types.category,
    SUM(order_details.quantity) AS quantites
FROM
    pizzas
        JOIN
    order_details ON pizzas.pizza_id = order_details.pizza_id
        JOIN
    pizza_types ON pizza_types.pizza_type_id = pizzas.pizza_type_id
GROUP BY pizza_types.category
ORDER BY quantites DESC
;


--  Q7 determine the distribution of orders by hour of the day
SELECT 
    HOUR(orders.order_time) AS order_hour,
    COUNT(order_id) AS order_count
FROM
    orders
GROUP BY hours
ORDER BY order_hour;


-- Q8 join the relevant table to find the category wise distribution of pizza

SELECT 
    category, COUNT(name) AS pizza_count
FROM
    pizza_types
GROUP BY category
ORDER BY pizza_count DESC;


-- Q9 Group the orders by date and calculate the average number of pizzas ordered per day
SELECT 
    ROUND(AVG(orders), 0) AS avgerage
FROM
    (SELECT 
        orders.order_date AS dates,
            SUM(order_details.quantity) AS orders
    FROM
        orders
    JOIN order_details ON orders.order_id = order_details.order_id
    GROUP BY dates) AS order_quantity;


-- Q10 determine the top 3 most ordered pizza based on revenue.

SELECT 
    pizza_types.name,
    ROUND(SUM(order_details.quantity * pizzas.price),
            2) AS revenue
FROM
    order_details
        JOIN
    pizzas ON order_details.pizza_id = pizzas.pizza_id
        JOIN
    pizza_types ON pizzas.pizza_type_id = pizza_types.pizza_type_id
GROUP BY pizza_types.name
ORDER BY revenue DESC
LIMIT 3;


-- advanced question 1
-- Q11 Calculate the percentage of contribution of each pizza category to the total revenue.

SELECT 
    pizza_types.category,
    ROUND((SUM(order_details.quantity * pizzas.price)) / (SELECT 
                    SUM(order_details.quantity * pizzas.price) AS revenue_percentage
                FROM
                    order_details
                        JOIN
                    pizzas ON order_details.pizza_id = pizzas.pizza_id) * 100,
            2) AS revenue
FROM
    order_details
        JOIN
    pizzas ON order_details.pizza_id = pizzas.pizza_id
        JOIN
    pizza_types ON pizza_types.pizza_type_id = pizzas.pizza_type_id
GROUP BY pizza_types.category;


-- Q12 analyze the cumulative revenue generated over time.

SELECT 
    orders.order_date ,
   round ( SUM(order_details.quantity * pizzas.price),2) AS daily_revenue,
 round (sum(SUM(order_details.quantity * pizzas.price)) over (order by orders.order_date),2) as cumulative_revenue 
   
  
FROM
    order_details
        JOIN
    pizzas ON order_details.pizza_id = pizzas.pizza_id
        JOIN
    orders ON orders.order_id = order_details.order_id
GROUP BY  orders.order_date ORDER BY orders.order_date;


--  Q13 determine the top 3 most ordered pizza type based on revenue for each pizza category.

select category,name,revenue,ranks from
(select category,name ,revenue, rank() over(partition by category order by revenue desc) as ranks from
(SELECT 
    pizza_types.category,
    pizza_types.name,
    round(SUM(order_details.quantity * pizzas.price),2) AS revenue
FROM
    order_details
        JOIN
    pizzas ON order_details.pizza_id = pizzas.pizza_id
        JOIN
    pizza_types ON pizza_types.pizza_type_id = pizzas.pizza_type_id group by pizza_types.category,
    pizza_types.name) as a) as b where ranks<=3 ORDER BY category, ranks;
    
    