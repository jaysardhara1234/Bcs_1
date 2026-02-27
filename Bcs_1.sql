create database bcs_1 ;

use bcs_1 ;

---- 1. Data Exploration ----

select count(*) from customers as Total_Customers ;
select count(*) from orders as Total_Orders ;
select count(*) from products as Total_Products ;

select p.product_name , sum(oi.quantity) as total_quantity from order_items as oi
join products as p on oi.product_id = p.product_id
group by p.product_name order by total_quantity desc
limit 10 ;

select avg(order_total) AS avg_order_value
from ( select o.order_id, SUM(oi.quantity * p.unit_price) AS order_total FROM orders o
join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by o.order_id
) t;

Select date_format(o.order_date, '%Y-%m') as month, sum(oi.quantity * p.unit_price) as revenue FROM orders o
join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by month
order by month;

select c.state, sum(oi.quantity * p.unit_price) as revenue FROM customers c
join orders o on c.customer_id = o.customer_id
join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by c.state
order by revenue desc
limit 5;


---- 2. Customer Analysis  ----

SELECT c.customer_id, c.first_name, c.last_name , SUM(oi.quantity * p.unit_price) as lifetime_value from customers c
join orders o on c.customer_id = o.customer_id
join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by c.customer_id,  c.first_name, c.last_name
order by lifetime_value desc
limit 10;

SELECT c.gender , SUM(oi.quantity * p.unit_price) as total_spending from customers c
join orders o on c.customer_id = o.customer_id
join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by c.gender order by total_spending desc ;

---- 3. Product Analysis  ----

select p.product_name , sum(oi.quantity) as Totaql_Quantity , sum(oi.quantity * p.unit_price) as revenue
from products as p 
join order_items as oi on p.product_id = oi.product_id 
group by p.product_name 
order by revenue desc ;

select p.category , sum(oi.quantity * p.unit_price) as revenue
from products as p 
join order_items as oi on p.product_id = oi.product_id 
group by p.category
order by revenue desc ;

select p.product_name, SUM(oi.quantity) as total_sold,
avg(p.unit_price) as selling_price,p.cost_price,
avg(p.unit_price) - p.cost_price as profit_per_unit,
sum((p.unit_price - p.cost_price) * oi.quantity) as total_profit
from products p
join order_items oi on p.product_id = oi.product_id
group by p.product_name, p.cost_price
order by total_profit desc;

select p.product_name , sum(oi.quantity) as total_sold from products p
left join order_items oi on p.product_id = oi.product_id
group by p.product_name 
having total_sold < 200 ;


---- 4. Shipping & Fulfilment  ----

select shipping_method, avg(shipping_cost) as avg_cost from shipping
group by shipping_method;

---- 5. Advanced SQL ----

select c.customer_id , c.first_name , c.last_name , sum(oi.quantity * p.unit_price) as total_spent ,
case 
	when sum(oi.quantity * p.unit_price) >7000 then "High Value"
    when sum(oi.quantity * p.unit_price) >4000 then "Medium Value"
    else "Low Value"
    end as segment 
    
from customers as c
join orders as o on c.customer_id = o.customer_id
join order_items as oi on o.order_id = oi.order_id
join products as p on oi.product_id = p.product_id
group by c.customer_id , c.first_name , c.last_name ;


select c.first_name,c.last_name,p.product_name,o.order_date,s.shipping_method,oi.quantity,p.unit_price
from customers c
join orders o on c.customer_id = o.customer_id
join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
left join shipping s on o.order_id = s.order_id;
    