-- Write your query below
with customer_a as ( 
    select customer_id from orders where product_name = 'A'
),
customer_b as ( 
    select customer_id from orders where product_name = 'B'
),
customer_c as ( 
    select customer_id from orders where product_name = 'C'
)

select customer_id, customer_name 
from customers
where customer_id in (select customer_id from customer_a)
AND customer_id in (select customer_id from customer_b)
AND customer_id not in (select customer_id from customer_c)
order by 
customer_name;