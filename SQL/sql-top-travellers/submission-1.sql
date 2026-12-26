-- Write your query below

with user_ids_total_distance as (
    select user_id, sum(distance) as travelled_distance 
    from rides 
    group by user_id
)

select u.name, 
    case 
        when t.travelled_distance is null then 0
        else t.travelled_distance 
    end as travelled_distance
from users u 
left join user_ids_total_distance t
on u.id = t.user_id
order by travelled_distance desc, u.name asc;



