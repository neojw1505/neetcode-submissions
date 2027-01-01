-- Write your query below

-- total time per day (out_time - in_time) 
select event_day as day, emp_id, SUM(out_time - in_time) as total_time
from employees
group by event_day, emp_id;