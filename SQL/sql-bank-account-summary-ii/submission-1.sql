-- Write your query below
select name, sum(amount) as balance
from transactions t 
join users u
on t.account = u.account
group by name
having sum(amount) > 10000;
