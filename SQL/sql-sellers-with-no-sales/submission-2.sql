-- Write your query below

with seller_id_in_2020 as (
    select distinct seller_id from orders where sale_date >= '2020-01-01' and sale_date < '2021-01-01'
)
 
select seller_name 
from seller 
where seller_id not in (
    select seller_id from seller_id_in_2020
)
order by seller_name;




