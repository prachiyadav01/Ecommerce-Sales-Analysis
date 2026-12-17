SELECT * FROM business.ecommerce;
use business;
#.	Show the first 10 rows and the total row count.#

select * from ecommerce limit 10;
select count(*) as total_rows from ecommerce;

#.	How many distinct orders, products, cities  are there?#
select  
count(distinct(order_id) ) as orders ,
count(distinct(product_name) ) as products,
count(distinct(city) ) as cities 
from ecommerce;

#.What are the first and last order dates?#

select min(order_date) as first_order,
max(order_date) as last_order
from ecommerce;

#How many rows are there per status?#
select status, count(*) as count from ecommerce group by status;

#.Show all sales from Lucknow, Kanpur or Noida (IN).#
select * from ecommerce where city in ('lucknow','kanpur','noida');

#.Which customer names start with 'A' (LIKE)?#
select * from ecommerce where name like'A%';

#Which products cost between ₹500 and ₹1,500 (BETWEEN)?#
select  distinct product_id,product_name, price, category from ecommerce where price between 500 and 1500;

#.	Which Cancelled orders were placed in 2025?#
select * from ecommerce;
select  distinct order_id,status, order_date from ecommerce  where  status='cancelled' and order_date between '2025-01-01' and '2025-12-31';

#.	Check for NULL values and duplicate item_id values.#
select * from ecommerce where item_id=null;
select item_id, count(*) as duplicate  from ecommerce group by item_id having count(*)>1;

#.How many orders are there per year and per month?#
select year(order_date) as year, month(order_date) as  month, count(distinct(order_id)) as total_orders from ecommerce group by year(order_date),month(order_date);

#.What are the quantity and revenue per category?#
select category, round(sum(revenue)) as revenue, sum(quantity) as quantity from ecommerce group by category;

#.What is the number of distinct customers per city and per state?#

select count(distinct(customer_id)) as customers, city, state from ecommerce group by city, state order by customers asc;

#.Which cities have more than 20 order items (HAVING)?#
select  city , count(order_id)  as orders from ecommerce  group by city having count(order_id)>20 order by orders asc;

#.What is the average price and average discount per category?#
select category, round(avg(price)) as price, round(avg(discount)) as discount from ecommerce group by category order by category asc;

#15.What is the total revenue from Delivered orders?#
select round(sum(revenue) )as revenue , status from ecommerce where status='delivered' ;

#.How much revenue is lost to Cancelled and Returned orders?#
select  status, round(sum(revenue) )as lost_revenue from ecommerce where status in ('cancelled','returned') group by status ;

#.What is the revenue by state and by city?#
select state, city , round(sum(revenue)) as revenue from ecommerce group by state,city;

#.What is the revenue by year, month and quarter?#
select year(order_date) as year, month(order_date) as month, quarter(order_date)as quarter , round(sum(revenue)) as revenue from ecommerce group by year, month,quarter;

#.Which month has the highest revenue in each year?#
select year(order_date) as year, month(order_date) as month , round(sum(revenue)) as revenue from ecommerce group by year,month order by  year asc, revenue desc limit 1;

#.What is the average order value (revenue per distinct order_id)?#
select sum(revenue)/ round(count(distinct(order_id) ),2) as avg_order from ecommerce;

#.What percentage of total revenue does each category contribute?#
select category, sum(revenue)*100/ (select sum(revenue) from ecommerce) as percentage from ecommerce group by category order by percentage desc;

#.What are the cancellation rate % and return rate % overall and per category?#
select category, round(count(distinct if(status='cancelled', order_id,null))*100.0/count(distinct order_id),2) as cancel_rate, round(count(distinct if(status='returned', order_id,null))*100.0/count(distinct order_id),2) as returned_rate from ecommerce group by category;

#.What are the top 10 and bottom 10 products by revenue?#
select * from ecommerce;
select product_name , round(sum(revenue) )as revenue from ecommerce group by product_name order by revenue desc limit 10;
select product_name , round(sum(revenue) )as revenue from ecommerce group by product_name order by revenue asc limit 10;

#.What are the top 5 products by quantity sold?#
select product_name, sum(quantity) as quantity from ecommerce group by product_name order by quantity desc limit 5;

#.Which products have revenue above the average product revenue (subquery)?#
select product_name, revenue from ecommerce where revenue>(select avg(revenue) from ecommerce);

#.Which products are priced above their own category average (correlated subquery)?#
select  distinct product_name, price from ecommerce e1 where price>(select avg(price) from ecommerce e2 where e2.category=e1.category);


#.Label orders as Small, Medium or Large by order value(CASE)#
select order_id, round(sum(revenue)) as revenue, case when sum(revenue)<500 then 'small' when sum(revenue) between 500 and 1500 then 'medium' else 'large' end as order_size from ecommerce group by order_id order by order_id;

#.Compare discounted and non-discounted rows by quantity and revenue.#
select 
if (discount > 0, 'discounted','non-discounted') as discount_type,
count(*) as total_rows,
sum(quantity) as quantity,
round(sum(revenue)) as total_revenue
from ecommerce
group by discount_type;

#.Which day of the week has the most orders (DAYNAME)?#
select
dayname(order_date) as day_of_week,
count(distinct order_id) as orders
from ecommerce
group by day_of_week
order by orders desc;

#.Compare 2024 and 2025 revenue by category side by side (CASE with SUM).#
select
category,
round(sum(case when year (order_date)= 2024 then revenue else 0 end)) as revenue_2024,
round(sum(case when year (order_date)= 2025 then revenue else 0 end)) as revenue_2025
from ecommerce
group by category
order by category;

#.Who are the top 10 customers by total spend?#
select  customer_id,name, round(sum(quantity*price)) as total_spend from ecommerce  group by customer_id,name  order by total_spend desc limit 10;

#.Which are the repeat customers#

select customer_id,name  ,count(distinct order_id) as total_orders from ecommerce group by customer_id, name having count(distinct order_id)>1 order by total_orders desc; 
#.Segment customers into High, Medium and Low value (CASE).#
select customer_id, name, round(sum(price*quantity)) as cost ,case when sum(price*quantity)>=50000 then 'High' when sum(price*quantity)>=20000 then 'Medium' else 'low' end as segmented_customers from ecommerce group by customer_id, name order by cost desc;

#.Who is the top customer in each city (CTE with ROW_NUMBER)?#
select customer_id, name,  city, round(sum(price*quantity)) as cost , row_number() over(partition by city order by sum(price*quantity) desc) as rn from ecommerce group by city,customer_id, name;

#.Rank products by revenue within each category (RANK, DENSE_RANK).#
select product_id,product_name, category, round(sum(revenue) ) as revenue ,rank() over(partition by category order by sum(revenue) desc) as revenue_rank, dense_rank() over(partition by category order by sum(revenue) asc )as rev_dense_rank from ecommerce group by category, product_id, product_name order by category;

#.Show the month-over-month revenue growth % (LAG).#
select  month(order_date) as month,
round(sum(revenue),2) as revenue,
round((sum(revenue)/lag(sum(revenue)) over(order by month(order_date))-1)*100,2) as mom_growth
from ecommerce
group by month 
order by  month;

#.Show the 3-month moving average of revenue.#
select month(order_date) as month, round(sum(revenue),2) as revenue ,round(avg(sum(revenue)) over( order by month(order_date) rows between 2 preceding and current row),2) as moving_average_3m
from ecommerce
group by month
order by month;

#.Split customers into 4 spending groups (NTILE(4)).#
select customer_id, 
round(sum(revenue),2) as total_spent,
ntile(4) over( order by sum(revenue) desc) as spending_group 
from ecommerce
group by customer_id
order by spending_group, total_spent desc;

#.Show each product's revenue as a % of its category total.#
select category,product_id, product_name , round(sum(revenue)) as product_revenue, round(sum(revenue)*100/ sum(sum(revenue)) over (partition by category),2) as pct_of_category
from ecommerce
group by category, product_name,product_id
order by category,pct_of_category desc;

#.Show the top 3 products in each category per year.#
select * from (
select year(order_date) as year,product_id, product_name, category, round(sum(revenue)) as revenue ,dense_rank() over(partition by year(order_date),category order by sum(revenue) desc) as rnk
from ecommerce
group by year(order_date), product_id, product_name,category )as ranked
where rnk<=3
order by year, category,rnk;

#.What is the average number of days between a customer's consecutive orders (LAG, DATEDIFF)?#
select round(avg(datediff(order_date,prev_date)),2) as avg_days from(select order_date,lag(order_date) over (partition by customer_id order by order_date,order_id) as prev_date
from ecommerce
group by customer_id, order_id, order_date) as t;

#.Which customers have not ordered in the last 90 days of the data?#
select customer_id,name,max(order_date) as last_order_date from ecommerce group by customer_id,name having max(order_date)< date_sub((select max(order_date) from ecommerce),
interval 90 day)
order by last_order_date;

#.Find customers who bought from at least 3 different categories.#
select customer_id, name, count(distinct category) as category_count from ecommerce group by customer_id, name having count(distinct category)>=3
order by category_count desc;

#.How many days passed between signup and first order for each customer?#
select customer_id, name, min(order_date) as first_order, datediff(min(order_date),signup_date) as days_to_first_order
from ecommerce
group by customer_id, name, signup_date
order by days_to_first_order asc;

#.Which products are bought together in the same order (self-join on order_id)?#
select a.product_name, b.product_name,count(distinct a.order_id) as pair_count
from ecommerce a
join ecommerce b on a.order_id=b.order_id and a.product_id<b.product_id
group by a.product_name, b.product_name
order by pair_count desc;
use business;

#.Create a VIEW monthly_sales (month, revenue, orders).#

create view monthly_sales(month, revenue,orders) as select month(order_date) as month, round(sum(revenue)) as revenue , count( distinct order_id) as orders from ecommerce group by month(order_date);
select * from monthly_sales;

#.Create a VIEW customer_summary (customer, orders, total spend).#

create view customer_summary(name,orders,total_spend,revenue) as select name,count(order_id) as orders,sum(price*quantity)as total_spend, round(sum(revenue)) as revenue from ecommerce group by name;

select * from customer_summary;

#.Create an index on order_date and compare EXPLAIN before and after.#

select * from ecommerce where order_date="2025-01-15";
create index indx_order_date on ecommerce (order_date(10));
show index from ecommerce;

#.Add a new column order_value_band using ALTER TABLE and update it with CASE.#

alter table ecommerce add  order_value_band varchar(100);
set sql_safe_updates=0;
update ecommerce set order_value_band= case when revenue<500 then 'low' when revenue between 500 and 1500  then 'Medium' else 'High' end;
set sql_safe_updates=1;

select order_value_band from ecommerce;

#.Make a temporary table of customer segments and join it back to sales.#

Create temporary table  seg as select customer_id, case when sum(revenue)>=2000  then 'VIP' else 'Regular' end as segement from ecommerce group by customer_id;
select e.customer_id, e.revenue,s.segement from ecommerce e join seg  s  on e.customer_id=s.customer_id;

# INNER JOIN#
use business;
select * from order_items;
select a.customer_id,a.product_id,b.product_name,b.status  from ecommerce a join order_items as b on a.customer_id=b.customer_id and a.product_id=b.product_id;

# LEFT join#
select a.order_id,a.name,a.state,a.category, b.item_id,b.status from ecommerce a left join order_items as b  on a.order_id=b.order_id;


# RIGHT JOIN#
select a.order_id,a.name,a.state,a.category, b.item_id,b.status from ecommerce a right join order_items as b  on a.order_id=b.order_id;

# FULL JOIN#
select a.order_id,a.name,a.state,a.category, b.item_id,b.status from ecommerce a left join order_items as b  on a.order_id=b.order_id union
select a.order_id,a.name,a.state,a.category, b.item_id,b.status from ecommerce a right join order_items as b  on a.order_id=b.order_id;

COMMIT;