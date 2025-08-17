--this query prints the whole table.
select * from [dbo].[pizza_sales]

--Total Revenue:
select sum(total_price) as Total_Revenue from [dbo].[pizza_sales]


-- Average Order Value
select sum(total_price) / count(distinct order_id) as Average_Order_Value from [dbo].[pizza_sales]


--Total Pizzas Sold

select sum(quantity) as Total_pizzas_sold from [dbo].[pizza_sales]


--Total Orders

select count(distinct order_id) as Total_orders from 
[dbo].[pizza_sales]


--5. Average Pizzas Per Order

select cast(cast(sum(quantity) as decimal(10,2)) / cast(count(distinct order_id) as decimal(10,2)) as decimal(10,2)) as Average_Pizza_Per_Order
from [dbo].[pizza_sales]


-- Daily Trend for Total Orders

select datename(dw,order_date) as order_day , count(distinct(order_id)) as Total_orders
from
[dbo].[pizza_sales]
group by datename(dw,order_date) 
order by Total_orders desc


--. Monthly Trend for Orders
select datename(MONTH,order_date) as order_month , count(distinct(order_id)) as Total_orders
from
[dbo].[pizza_sales]
group by datename(month,order_date) 
order by Total_orders desc


select * from pizza_sales


--% of Sales by Pizza Category
select sum(total_price) *100 / (select sum(total_price) from pizza_sales) as PCT , pizza_category
from pizza_sales
group by pizza_category



--Top 5 Pizzas by Revenue

select  top 5 pizza_name,sum(total_price) as Total_revenue
from pizza_sales
group by pizza_name
order by Total_revenue desc



--Bottom 5 Pizzas by Revenue

select  top 5 pizza_name,sum(total_price) as Total_revenue
from pizza_sales
group by pizza_name
order by Total_revenue asc



-- Top 5 Pizzas by Quantity
select  top 5 pizza_name,sum(quantity) as Total_quantity
from pizza_sales
group by pizza_name
order by Total_quantity desc


--Bottom 5 Pizzas by Quantity

select  top 5 pizza_name,sum(quantity) as Total_quantity
from pizza_sales
group by pizza_name
order by Total_quantity asc






