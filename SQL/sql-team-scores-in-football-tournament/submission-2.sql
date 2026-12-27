-- Write your query below
WITH team_match_scores AS (
    SELECT 
        t.team_id, 
        t.team_name,
        CASE 
            WHEN t.team_id = m.host_team AND m.host_goals > m.guest_goals THEN 3
            WHEN t.team_id = m.guest_team AND m.guest_goals > m.host_goals THEN 3
            WHEN m.host_goals = m.guest_goals THEN 1
            ELSE 0
        END AS match_points
    FROM teams t
    LEFT JOIN matches m 
        ON t.team_id = m.host_team 
        OR t.team_id = m.guest_team
)

select * from team_match_scores;