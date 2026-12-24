
-- Level 2 — Sales and revenue analytics (11–20)
--Business objective: Understand sales performance and revenue trends.

-- 11. Calculate monthly revenue and identify the highest-revenue month.

-- Monthly Revenue
select 
to_char(o.order_date,'YYYY') as Years,
to_char(o.order_date,'Month') as months,
extract(month from o.order_date) as month_no, 
sum(oi.quantity*oi.unit_price) as total_revenue
from order_items as oi
inner join orders as o 
on oi.order_id=o.order_id
group by 1,2,3
order by 1 asc,3 asc;


-- Highest month Revenue 
with monthly_revenue as(
select 
to_char(o.order_date,'YYYY') as years,
to_char(o.order_date,'Month') as months,
extract(month from o.order_date) as month_no, 
sum(oi.quantity*oi.unit_price) as total_revenue
from order_items as oi
inner join orders as o 
on oi.order_id=o.order_id
group by 1,2,3
order by 1 asc,3 asc)
select
years,
months as highest_revenue_month
from monthly_revenue 
order by total_revenue desc
limit 1;


--12. Calculate total revenue generated through each sales channel (Website, Mobile App and Marketplace).

select 
o.sales_channel,
sum(oi.quantity*oi.unit_price) as total_revenue
from order_items as oi
inner join orders as o 
on oi.order_id=o.order_id
group by 1
order by 2 desc;

-- 13. Which product category generates the highest revenue?

select 
p.category,
sum(oi.quantity*oi.unit_price) as total_revenue
from order_items as oi
inner join products as p
on oi.product_id=p.product_id
group by 1
order by 2 desc
limit 1;

-- 14. Calculate the total revenue, total orders and average order value for each region.

with revenues as(
select 
order_id,
sum(quantity*unit_price) as revenue
from order_items 
group by 1)
select 
c.region,
sum(r.revenue)-sum(o.discount_amount) as total_revenue,
count(o.order_id) as total_order,
round((sum(r.revenue)-sum(o.discount_amount))/count(o.order_id),2) as average_order_value
from revenues as r
inner join orders as o
on o.order_id=r.order_id
inner join customers as c 
on c.customer_id=o.customer_id
group by 1;

-- 15. Which day of the week receives the highest number of orders?

select 
extract(dow from order_date) as day_no,
to_char(order_date,'Day') as Days,
count(order_id) as order_count
from orders 
group by 2,1
order by 3 desc
limit 1;

-- 16. Calculate monthly revenue growth percentage compared with the previous month.

with monthly_revenue as(
select 
to_char(o.order_date,'YYYY') as Years,
to_char(o.order_date,'Month') as months,
extract(month from o.order_date) as month_no, 
sum(oi.quantity*oi.unit_price) as total_revenue
from order_items as oi
inner join orders as o 
on oi.order_id=o.order_id
group by 1,2,3
order by 1 asc,3 asc
)
select 
years,
months,
total_revenue ,
round((total_revenue-lag(total_revenue) over(order by years,month_no asc))/lag(total_revenue) over(order by years, month_no asc),2)*100 as monthly_growth
from monthly_revenue;

-- 17. Identify the top five customers based on their total spending.

select 
concat(c.first_name,' ',c.last_name) as Name,
sum(oi.quantity*oi.unit_price) as total_revenue
from order_items as oi
inner join orders as o 
on o.order_id=oi.order_id
inner join customers as c
on o.customer_id=c.customer_id
group by 1
order by 2 desc
limit 5;

-- 18. Find all orders whose total order value is greater than the company's average order value.

with revenues as(
select 
order_id,
sum(quantity*unit_price) as revenue
from order_items 
group by 1)
select 
o.*
from orders as o
inner join revenues as r
on o.order_id=r.order_id
where  (r.revenue-o.discount_amount)> (select 
(sum(r.revenue)-sum(o.discount_amount))/count(o.order_id) as avg_orders_value
from revenues as r
inner join orders as o
on o.order_id=r.order_id)
order by order_id;


-- 19. Calculate the company's gross profit and gross profit margin for each product category using product cost and selling price.

select 
p.category,
sum(oi.quantity*oi.unit_price) - sum(oi.quantity * p.unit_cost) as gross_profit,
round((sum(oi.quantity*oi.unit_price) - sum(oi.quantity * p.unit_cost))/sum(oi.quantity * oi.unit_price),2)*100 as gross_profit_margin 
from products as p 
inner join order_items as oi
on p.product_id=oi.product_id 
group by 1;


-- 20. Compare the company's revenue from the first six months with the last six months of 2025.

with revenues as(
select 
order_id,
sum(quantity*unit_price) as revenue
from order_items 
group by 1)
select 
sum(case
		when extract(month from o.order_date)<=6 then r.revenue else 0
	end ) as first_six,
sum(case
		when extract(month from o.order_date)>6 then r.revenue else 0
	end ) as last_six,
sum(case
		when extract(month from o.order_date)>6 then r.revenue else 0
	end ) -
sum(case
		when extract(month from o.order_date)<=6 then r.revenue else 0
	end ) as diff
from revenues as r
inner join orders as o 
on o.order_id=r.order_id
where extract(year from o.order_date)=2025;


