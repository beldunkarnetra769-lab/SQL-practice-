create database org22;
use org22;

select * from orders;

-- 1. Select all columns for orders where the category is 'Furniture'.
select * from orders where category="Furniture";

-- 2. Find all distinct regions present in the orders table.
select distinct(region) from orders;

-- 3. Count the total number of orders in the table.
select count(*) orders from orders;

-- 4 Find the total sales amount across all orders.
select sum(sales) from orders ;

-- 5 Find the average profit per order.
select avg(profit) from orders;

-- 6 List all orders where the profit is negative (a loss).
select * from orders where profit<0;

-- 7. Find the top 5 orders with the highest sales.
select * from orders order by sales desc limit 5;

-- 8. Count how many orders were placed in each category.
select category,count(*) from orders group by category;

-- 9. Find the total sales for each region, sorted from highest to lowest.
Select region, SUM(sales) AS total_sales from  orders group by region order by total_sales DESC;

-- 10. Find the distinct customer names (cname) who used 'Same Day' shipping mode.
select distinct cname from orders where shipmode="same day";

-- 11. Find the number of orders placed in each day (based on orderdate).
select substr(orderdate,7,4) as order_year,count(*)as order_count from orders group by order_year;

-- 12. Find the state with the highest total profit.
select state, sum(profit) as total_profit from orders group by state order by total_profit desc limit 1;

-- 13. Find the total quantity of products sold in the 'Technology' category.
select sum(quantity) from orders where category="technology";

-- 14. List the top 3 customers (cname) with the highest total sales.
select cname,sum(sales) as total_sales from orders group by cname order by total_sales desc;

-- 15. Find all orders with a discount greater than 0.5.
select * from orders where discount > 0.5;

-- 16. Find the average sales amount for each subcategory.
select subcategory,avg(sales) as average_sales from orders group by subcategory;

-- 17. Count the number of orders per shipmode.
select shipmode,count(*)as total_order from orders group by shipmode;

-- 18. Find the city with the highest number of orders.
select city,count(*)as total_orders from orders group by city order by total_orders desc limit 1;

-- 19. Find all orders where quantity is greater than 5 and profit is negative.
select *from orders where quantity >5 AND profit <0;

-- 20. Find the total profit earned in the 'Consumer' segment.
select sum(profit) as total_profit from orders where segement="consumer";
