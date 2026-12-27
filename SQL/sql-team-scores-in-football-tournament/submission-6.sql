-- Write your query below

-- STEP 1: Score each match individually
with team_match_scores as (
    select 
        t.team_id, 
        t.team_name,
        case
            when t.team_id = m.host_team and m.host_goals > m.guest_goals then 3
            when t.team_id = m.guest_team and m.guest_goals > m.host_goals then 3
            when m.host_goals = m.guest_goals then 1
            else 0
        end as num_points
    from teams t 
    left join matches m
        on t.team_id = m.host_team
        or t.team_id = m.guest_team
)

-- STEP 2: aggregate 
select
    team_id, 
    team_name,
    sum(num_points) as num_points
from team_match_scores 
group by team_id, team_name
order by num_points DESC, team_id ASC;

