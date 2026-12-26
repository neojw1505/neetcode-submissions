-- Write your query below

with user_ids_total_distance as (
    select user_id, sum(distance) as travelled_distance 
    from rides 
    group by user_id
)

select u.name, coalesce(t.travelled_distance,0) as travelled_distance
from users u 
left join user_ids_total_distance t
on u.id = t.user_id
order by travelled_distance desc, u.name asc;



