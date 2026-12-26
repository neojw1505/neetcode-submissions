-- Write your query below

-- sales id of ppl sold to crimsom
with sales_id_made_sales_to_company_crimson as (
    select sales_id from orders where com_id in (
        select com_id from company where name = 'CRIMSON'
    )
)

-- all sales person not sold to crimsom
select name from sales_person 
where sales_id not in (
    select * from sales_id_made_sales_to_company_crimson
);

