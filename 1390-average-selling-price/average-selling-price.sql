# Write your MySQL query statement below
select P.product_id,IFNULL(
ROUND(
        SUM(price*units) / NULLIF(SUM(units), 0),
        2
),
0
)
    AS average_price
from 
        Prices P
left join UnitsSold u
on  P.product_id = u.product_id  and purchase_date between start_date and end_date 
group by P.product_id
order by average_price