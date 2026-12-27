-- Write your query below

-- step 1: each product volume
with p_volume as (
    select product_id, (width * length * height) as product_volume
    from products 
)

-- step 2: multiply the product volume with units
select w.name as warehouse_name, SUM(p.product_volume * w.units) as volume
from warehouse w
left join p_volume p
on w.product_id = p.product_id
group by w.name;
