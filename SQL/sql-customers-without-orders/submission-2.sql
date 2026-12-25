-- Write your query below
select c.id, c.name from customers c where c.id not in 
    (select o.id from orders o); 