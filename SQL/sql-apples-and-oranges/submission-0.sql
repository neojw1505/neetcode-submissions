-- Write your query below
with apples_sold as (
    select sale_date, fruit, sold_num from sales where fruit = 'apples'
),
oranges_sold as (
    select sale_date, fruit, sold_num from sales where fruit = 'oranges'
) 

select a.sale_date, sum(abs(a.sold_num - o.sold_num)) as diff
from apples_sold a 
join oranges_sold o
on a.sale_date = o.sale_date
group by a.sale_date;