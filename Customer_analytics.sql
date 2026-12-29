-- Level 3 — Customer analytics (21–30)
-- Business objective: Understand customer behaviour and retention.

-- 21. Identify customers who have never placed an order.

select 
distinct concat(c.first_name,' ',c.last_name) as name
from customers as c
left join orders as o 
on c.customer_id=o.customer_id
where o.customer_id is  null;

-- 22. Find customers who have placed more than one order.
select 
concat(c.first_name,' ',c.last_name) as name,
count(o.order_id) as order_count
from customers as c
inner join orders as o 
on c.customer_id=o.customer_id
group by 1
having(count(o.order_id))>1;


-- 23. Calculate total spending and total orders for each customer.


with revenue as(
select 
sum(oii.quantity*oii.unit_price) as total_revenue,
oo.order_id
from orders as oo
inner join order_items as oii
on oo.order_id=oii.order_id
group by 2
)
select 
concat(c.first_name,' ',c.last_name) as name,
sum(r.total_revenue)- sum(o.discount_amount)  as total_spending,
count(distinct o.order_id) as total_order
from orders as o 
inner join customers as c 
on c.customer_id=o.customer_id
inner join revenue as r
on r.order_id=o.order_id
group by 1;

-- 24. Categorize customers into three groups based on total spending:
-- High Value: spending greater than 10,000
-- Medium Value: spending between 5,000 and 10,000
-- Low Value: spending below 5,000

with revenue as(
select 
sum(oii.quantity*oii.unit_price) as total_revenue,
oo.order_id
from orders as oo
inner join order_items as oii
on oo.order_id=oii.order_id
group by 2
),
new_customer_table as(
select 
c.customer_id,
sum(r.total_revenue)- sum(o.discount_amount)  as total_spending
from orders as o 
inner join customers as c 
on c.customer_id=o.customer_id
inner join revenue as r
on r.order_id=o.order_id
group by 1
)
select 
c.*,
case
	when nc.total_spending>10000 then 'High Value'
	when nc.total_spending >=5000 then 'Medium Value'
	else 'Low Value'
end
from customers as c
inner join new_customer_table as nc
on c.customer_id=nc.customer_id;


--25. Identify the customers who made their first purchase in each month.

with ranking as(
select 
to_char(o.order_date,'Month') as months,
extract(month from o.order_date) as month_no,
concat(c.first_name,' ',c.last_name) as name,
o.order_date,
rank() over(partition by to_char(o.order_date,'Month') order by o.order_date asc ) as positions
from orders as o 
inner join customers as c
on c.customer_id=o.customer_id
group by 1,2,3,4
order by 4)
select 
months,
name
from ranking 
where positions=1
;

-- 26. Calculate the average number of days between consecutive purchases for repeat customers.

with repeating_customers as
(
select 
c.customer_id,
concat(c.first_name,' ',c.last_name) as name
from customers as c
inner join orders as o 
on c.customer_id=o.customer_id
group by 1,2
having(count(o.order_id))>1
),
differences as (
select 
rc.name,
o.order_date,
lag(o.order_date) over(partition by rc.customer_id order by o.order_date asc),
o.order_date -  lag(o.order_date) over(partition by rc.customer_id order by o.order_date asc) as diff_days
from orders as o 
inner join repeating_customers as rc
on o.customer_id=rc.customer_id
)
select 
d.name,
round(avg(d.diff_days),2) as average_diff
from differences as d
group  by 1
;


-- 27. Find customers who placed orders but have never successfully completed a payment.

select
c.customer_id,
concat(c.first_name,' ',c.last_name) as name
from customers as c
inner join orders as o 
on c.customer_id=o.customer_id
inner join payments as p
on o.order_id=p.order_id
group by 1,2
having count(*) filter(where payment_status='Successful')=0
order by 1 asc;

-- 28. Identify customers who haven't placed an order in the last 90 days of the dataset.

select
c.customer_id,
concat(c.first_name,' ',c.last_name) as name
from customers as c
left join orders as o 
on c.customer_id=o.customer_id
where o.customer_id is not null
group by 1,2
having max(o.order_date) < (select max(order_date) - interval '90 days' from orders)
order by 1;


-- 29. Calculate the percentage contribution of each customer to total company revenue.


with revenues as(
select 
sum(oii.quantity*oii.unit_price) as total_revenues,
oo.order_id
from orders as oo
inner join order_items as oii
on oo.order_id=oii.order_id
group by 2),
cust_revenue as
(
select 
c.customer_id,
sum(r.total_revenues) -sum(o.discount_amount) as revenue
from revenues as r
inner join orders as o 
on r.order_id=o.order_id
inner join customers as c
on c.customer_id=o.customer_id
group by 1
)
select 
c.customer_id,
concat(c.first_name,' ',c.last_name) as name,
round(cr.revenue/(
select 
sum(r.total_revenues) -sum(o.discount_amount) as total_revenue
from revenues as r
inner join orders as o 
on r.order_id=o.order_id
)*100,2) as cust_contribution
from cust_revenue as cr
inner join customers as c
on cr.customer_id=c.customer_id;


-- 30. Rank customers by their total spending within their respective regions.


with revenues as(
select 
sum(oii.quantity*oii.unit_price) as total_revenues,
oo.order_id
from orders as oo
inner join order_items as oii
on oo.order_id=oii.order_id
group by 2),
cust_revenue as
(
select 
c.customer_id,
sum(r.total_revenues) -sum(o.discount_amount) as total_spending
from revenues as r
inner join orders as o 
on r.order_id=o.order_id
inner join customers as c
on c.customer_id=o.customer_id
group by 1
)
select 
c.customer_id,
c.region,
cr.total_spending ,
rank() over(partition by c.region order by cr.total_spending desc ) as ranking
from customers as c 
inner join cust_revenue as cr
on c.customer_id=cr.customer_id;


