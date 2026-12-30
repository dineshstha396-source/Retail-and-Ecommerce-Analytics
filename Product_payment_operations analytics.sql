-- Level 4 — Product, payment and operations analytics (31–40)
-- Business objective: Improve product performance and operational efficiency.


-- 31. Identify the top five best-selling products based on total quantities sold.

select 
p.product_name,
sum(oi.quantity) as total_quantities 
from products as p 
inner join order_items as oi
on p.product_id = oi.product_id
group by 1
order by 2 desc
limit 5;

-- 32. Identify the five products generating the highest revenue.
select 
p.product_name,
sum(oi.quantity*oi.unit_price) as total_revenue
from products as p 
inner join order_items as oi
on p.product_id = oi.product_id
group by 1
order by 2 desc
limit 5;

-- 33. Find products that have never been sold.

select 
p.*
from products as p 
left join order_items as oi
on p.product_id = oi.product_id
where oi.product_id is null
;

-- 34. Calculate the profit and profit margin of every product.

select 
p.product_name,
sum(oi.quantity*oi.unit_price) - sum(oi.quantity * p.unit_cost) as gross_profit,
round((sum(oi.quantity*oi.unit_price) - sum(oi.quantity * p.unit_cost))/sum(oi.quantity * oi.unit_price)*100,2) as gross_profit_margin 
from products as p 
inner join order_items as oi
on p.product_id=oi.product_id 
group by 1;


-- 35. Calculate the return rate of each product based on returned quantity versus sold quantity.

with sold_quantity as
(
select 
p.product_id,
sum(oi.quantity) as quantity
from products as p
inner join order_items as oi
on p.product_id=oi.product_id
group by 1
),
return_quantity as
(
select 
p.product_id,
sum(r.return_quantity) as quantity
from order_items as oi
inner join returns as r
on r.order_item_id=oi.order_item_id
inner join products as p
on p.product_id=oi.product_id
group by 1
)
select 
p.product_id,
coalesce(round(rq.quantity::numeric/nullif(sq.quantity,0) *100,2),0) as return_rate
from products as p 
left join sold_quantity as sq
on sq.product_id=p.product_id
left join return_quantity as rq
on rq.product_id=p.product_id;

select * from returns;

-- 36. Which payment method generates the highest number of successful transactions?

select 
payment_method,
sum(case when payment_status='Successful' then 1 else 0 end) as successful_transaction
from payments 
group by 1 
order by 2 desc
limit 1;


-- 37. Calculate the payment success rate for each payment method.
select 
payment_method,
round(sum(case when payment_status='Successful' then 1 else 0 end):: numeric/count(payment_status)*100,2) as successful_transaction_rate
from payments 
group by 1;


-- 38. Identify orders where the order status and payment status appear inconsistent.

with same_consistent as (
select 
*,
case 
when order_status='Cancelled' then 'Failed'
when order_status='Delivered' then 'Successful'
when order_status='Returned' then 'Refunded'
else 'Pending'
end as o_status
from orders 
)
select 
o.*
from same_consistent as o 
inner join payments as p 
on o.order_id=p.order_id
where o_status!=payment_status;


-- 39. Calculate the average delivery time in days for each shipping city.
select 
p.shipping_city,
round(avg(p.delivery_date-p.ship_date),2) as avg_delivery_day
from shipments as p 
group by 1
order by 2 desc ;

-- 40. Identify shipments that took longer than the company's average delivery time.

select 
*,
delivery_date-ship_date as delivery_day
from shipments 
where (delivery_date-ship_date) > (select avg(delivery_date-ship_date) from shipments);



