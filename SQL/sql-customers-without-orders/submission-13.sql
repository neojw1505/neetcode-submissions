-- Write your query below

-- LEFT JOIN
select c.name 
from customers c 
LEFT JOIN orders o ON c.id = o.customer_id 
where o.customer_id is null;