-- Write your query below

-- step 1: users that login during 2020
with users_that_login_in_2020 as (
    select user_id, time_stamp
    from logins 
    where time_stamp >= '2020-01-01' and time_stamp < '2021-01-01'
) 

-- step 2: get the users latest login
select user_id, max(time_stamp) as last_stamp
from users_that_login_in_2020
group by user_id;