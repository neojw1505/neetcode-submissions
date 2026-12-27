-- Write your query below

-- step 1: find the count of each customer
WITH orders_customer_placed as (
    SELECT COUNT(order_number) as num_of_orders, customer_number
    FROM orders
    GROUP BY customer_number
)

-- step 2: get customer number with most count
SELECT customer_number 
FROM orders_customer_placed
WHERE num_of_orders = (
    SELECT MAX(num_of_orders)
    FROM orders_customer_placed
);
