create database customer_behaviour;
use customer_behaviour;
select * from customer limit 10;

#Q1- difference in revenue b/w male and female customers
select gender,sum(purchase_amount) as total_revenue
from customer
group by gender;

#Q2 which customers used discount but still spent more than average_purchase amount
with aver_pu_amount as
(select avg(purchase_amount) as avg_amount
from customer)
select c.customer_id,c.purchase_amount,a.avg_amount from customer c
cross join aver_pu_amount a
where c.discount_applied='Yes' and c.purchase_amount>a.avg_amount;

#Q3- Top5 products with highest review_Rating
select item_purchased,round(avg(review_rating),2) as avg_rating
from customer
group by item_purchased
order by round(avg(review_rating),2) DESC limit 5;

#Q4- compare average purchase amount b/w standard and express shippings
select shipping_type,avg(purchase_amount) as avg_purchase
from customer
where shipping_type in ('Express','Standard')
group by shipping_type;

#Q5- compare avg and total spend for subscribers and non-subscribers
select subscription_status,count(*) as total_customers,avg(purchase_amount) as avg_value,sum(purchase_amount) as total_value 
from customer
group by subscription_status;

#Q6- top 5 products with highest percentage of purchases with discount applied
select item_purchased, round(sum(case when discount_applied='Yes' then 1 else 0 end)/count(*)*100,2) as purchase_percent
from customer
group by item_purchased
order by round(sum(case when discount_applied='Yes' then 1 else 0 end)/count(*)*100,2) DESC limit 5;

#Q7- segment customers by new,returning and loyal based on the purchases made and return the count
with cte as 
(select customer_id,previous_purchases,
case when previous_purchases>1 and previous_purchases<=10 then 'Returning'
when previous_purchases>10 then 'Loyal'
else 'New' end as segment
from customer)
select segment,count(*) from cte group by segment;

#Q8- top3 most purchases products within each category
with cte as
(select category,item_purchased,count(*) as total,
rank() over(partition by category order by count(*) DESC) as rnk
from customer
group by category,item_purchased)
select category,item_purchased,total from cte
where rnk<=3;

#Q9- are repeate buyers(>5 purchase) most likely subscriber
select subscription_status,count(*) from customer
where previous_purchases>5
group by subscription_status;

#Q10- revenue contributed by each age group
select age_group,sum(purchase_amount)as total_revenue
from customer
group by age_group;