-- Write your query below
select
    ROUND(
        AVG(
            CASE 
                WHEN order_date = customer_pref_delivery_date THEN 1
                ELSE 0
            END
        ) * 100.0,
        2
    ) as immediate_percentage 
from delivery;

