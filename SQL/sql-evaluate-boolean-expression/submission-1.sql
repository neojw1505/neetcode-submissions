-- Write your query below
with left_val as ( 
    SELECT e.left_operand, e.operator, e.right_operand, lv.value AS left_val
    FROM expressions e
    JOIN variables lv ON e.left_operand = lv.name
), 
right_val as ( 
    SELECT e.left_operand, e.operator, e.right_operand, rv.value AS right_val
    FROM expressions e
    JOIN variables rv ON e.right_operand = rv.name
)

select l.left_operand, l.operator, l.right_operand, 
    case 
        when l.operator = '>' and l.left_val > r.right_val then 'true'
        when l.operator = '<' and l.left_val < r.right_val then 'true'
        when l.operator = '=' and l.left_val = r.right_val then 'true'
        else 'false'
    end as value
from left_val l
join right_val r 
on l.left_operand = r.left_operand
and l.operator = r.operator 
and l.right_operand = r.right_operand;
