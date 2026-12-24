-- Retail and Ecommerce Analytics 

-- Understanding the Data 

select * from customers;
select * from products;
select * from orders;
select * from order_items;
select * from returns;
select * from payments;
select * from shipments;

-- Business Questions 

--Level 1 — Basic business reporting (1–10)
--Business objective: Understand the company's overall performance.

-- 1. How many customers are registered in the company?

select 
count(customer_id) as total_customer
from customers;

-- 2. How many orders has the company received in total?

select 
count(*) as total_orders
from orders;

-- 3. What is the total revenue generated from all orders? Calculate it using quantity × unit price, and account for order discounts.

with revenues as(
select 
order_id,
sum(quantity*unit_price) as revenue
from order_items 
group by 1
)
select 
sum(r.revenue)-sum(o.discount_amount) as total_revenue
from revenues as r
inner join orders as o 
on r.order_id= o.order_id;


-- 4. What is the average order value (AOV)?

with revenues as(
select 
order_id,
sum(quantity*unit_price) as revenue
from order_items 
group by 1
)
select 
round((sum(r.revenue)-sum(o.discount_amount))/count(o.order_id),2) as average_order_value
from revenues as r
inner join orders as o 
on r.order_id=o.order_id;

-- 5. How many orders are Delivered, Cancelled, Processing, Shipped and Returned?

select 
order_status,
count(order_status) as order_status_count
from orders
group by order_status;

-- 6. Which five cities have the highest number of registered customers?

select 
city,
count(customer_id) as customer_count
from customers
group by city
order by 2 desc
limit 5;


-- 7. What is the total quantity of products sold in each product category?

select 
p.category,
sum(oi.quantity) as product_quantity
from order_items as oi
inner join products as p 
on oi.product_id=p.product_id
group by 1
order by 2 desc;


-- 8. What is the average selling price of products in each category?

select 
category,
round(avg(list_price),2) as average_selling_price
from products 
group by 1
order by 2 desc;

-- 9. How many customers registered in each month?

select 
to_char(signup_date,'Month') as months,
extract(month from signup_date) as month_no,
count(to_char(signup_date,'Month')) as customer_count
from customers
group by 1,2
order by 2;

-- 10. What percentage of total orders were successfully delivered?

select 
round(sum(case when order_status='Delivered' then 1 else 0 end)::numeric/count(order_id)*100,2) as percent_
from orders;
