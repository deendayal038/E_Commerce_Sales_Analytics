create database e_commerce_db;
use e_commerce_db;
select count(*) from superstore;
describe superstore;

-- Total Sales   
select sum(sales) as total_sales from superstore;

-- Total profit
select sum(profit) as total_profit from superstore;

-- Total orders
select count(`order id`) as total_orders from superstore;

-- Sales by Category
select category,sum(sales) as total_sales from superstore group by category order by total_sales desc;

-- Profit by Category
select category,sum(profit) as total_profit from superstore group by category order by total_profit desc;

-- Sales by Region
select region,sum(sales) as total_sales from superstore group by region order by total_sales desc;

-- Profit by State
select state,sum(profit) as total_profit from superstore group by state order by total_profit desc;

-- Top 10 products by sales
select `product name`,sum(sales) as total_sales from superstore group by `product name` order by total_sales desc limit 10;

-- Top 10 Customers by sales
select `customer id`,sum(sales) as total_sales from superstore group by `customer id` order by total_sales desc limit 10;

-- Average discount by Category
select avg(discount) as avg_discount,category from superstore group by category order by avg_discount desc;

-- No. of orders by Category
select count(`order id`) as no_of_orders,category from superstore group by category order by no_of_orders desc;

-- Most ordered categories
select sum(quantity) as total_quantity,category from superstore group by category order by total_quantity desc;

-- Sales in each month
select `order month`,sum(sales) as total_sales from superstore group by `order month`;

-- Monthly sales
select year(`order date`) as year,month(`order date`) as month,sum(sales) as total_sales from superstore 
group by year,month order by year,month desc;

-- Monthly Profit
select year(`order date`) as year,month(`order date`) as month,sum(profit) as total_profit from superstore 
group by year,month order by year,month desc;

-- Loss making products
select `product name`,sum(profit) as total_profit from superstore group by `product name` having total_profit <0 
order by total_profit;

-- Sales by customer segment
select segment,sum(sales) as total_sales from superstore group by segment;

-- Assigning a unique row number based on highest sales
select `order id`,`product name`,sales,row_number() over(order by sales desc) as row_num from superstore;

-- Ranking products by sales
select `order id`,`product name`,sales,rank() over(order by sales desc) as sales_rank from superstore;
select `order id`,`product name`,sales,dense_rank() over(order by sales desc) as `dense rank` from superstore;

-- Top 10 highest-selling product in each category
select * from ( select category,`product name`,sales,
row_number() over(partition by category order by sales desc) as row_num from superstore)t where row_num<=10;

-- Ranking products wihtin each category (Top 10)
select * from(select category,`product name`,sales,
rank() over(partition by category order by sales desc) as sales_rank from superstore)t where sales_rank<=10;

-- Products with sales greater than 1000
with HighSales as (select * from superstore where sales>1000) 
select * from HighSales;

-- Products with sales more than average sales
with AvgSales as (select avg(sales) as avg_sales from superstore) select * from superstore,AvgSales where sales>avg_sales;

-- Category wise total sales and total profit
with SalesSummary as (select category,sum(sales) as total_sales from superstore group by category),
ProfitSummary as (select category,sum(profit) as total_profit from superstore group by category) 
select SalesSummary.category,total_sales,total_profit from SalesSummary 
join ProfitSummary on SalesSummary.category=ProfitSummary.category;

-- Profit status
select `order id`,profit, 
case 
when profit>0 then 'Profit' 
when profit=0 then 'Break even' 
else 'Loss' 
end as Profit_status 
from superstore;

-- Discount Status
select `order id`,discount,
case 
when discount=0 then 'No discount'
when discount<=0.20 then 'Low Discount'
else 'High Discount'
end as discount_status
from superstore;