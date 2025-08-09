-- Let's all we have in the table 
select * from `supermarket_sales new`;

-- creating a duplicate of the original table
create table supermarket_sales_reviewed
 as select * from `supermarket_sales new`
;

-- Lets confirm whats in the new table created
select * from supermarket_sales_reviewed;

-- Seeing through the specifics in each column
select distinct(`customer type`) from supermarket_sales_reviewed;
select distinct(`Product line`) from supermarket_sales_reviewed;
select distinct(`city`) from supermarket_sales_reviewed;
select distinct(`branch`) from supermarket_sales_reviewed;

-- Doing little cleaning by rounding the tax to two decimal places
update supermarket_sales_reviewed
set `tax 5%` = round(`tax 5%`,2);

-- inserting a column for the total price paid by each customer
alter table supermarket_sales_reviewed
add Total_Price int;

update supermarket_sales_reviewed
set Total_Price = round((`unit price` * quantity),2);
-- Let's now see our table
select * from supermarket_sales_reviewed;
-- The total amount made is 307600
select sum(total_price) from supermarket_sales_reviewed;
-- The average amount is 307.6
select avg(total_price) from supermarket_sales_reviewed;
-- Our stores were visited by a total of 1000 people
select count(gender) from supermarket_sales_reviewed;
-- Having a total of 499 males and 501 females which gives the female a slight edge
select count(gender) from supermarket_sales_reviewed where gender = 'male';
select count(gender) from supermarket_sales_reviewed where gender = 'female';
-- The highest a amount we made was 993 which was spent by a lady in our Branch C in Fashion accessories product line
select * from supermarket_sales_reviewed order by total_price desc limit 1;
select `Product line`, total_price from supermarket_sales_reviewed order by `Product line`;
-- With this we can see the total patrons of each product line with the total amount of sales. Food and beverages having the 
-- highest amount of sales here and health and beauty with the least
with PL_distinct as(
select `Product line`, total_price, count(`Product line`) over (partition by `Product line`) as Total_Patrons_Per_Product_Line, 
sum(Total_price) over (partition by `Product line`) as Total_Made_Per_Product_Line

from supermarket_sales_reviewed )
select distinct(`Product line`) as Product_Line,Total_Patrons_Per_Product_Line,Total_Made_Per_Product_Line 
from PL_distinct order by Total_Made_Per_Product_Line desc;


-- Lets see what is happening at the branches
select * from supermarket_sales_reviewed
where Branch = 'A'
;
select * from supermarket_sales_reviewed
where Branch = 'B'
;
select * from supermarket_sales_reviewed
where Branch = 'C'
;
-- The amount made by each branch shows Branch C made the most amount and closely followed by branch A
select Branch, sum(Total_Price) as  Total_Sales_By_Branch from supermarket_sales_reviewed group by Branch order by  Total_Sales_By_Branch desc; 
-- Checking the singular highest sale also keeps branch C at the top
select Branch, max(Total_Price) as Highest_Sale from supermarket_sales_reviewed group by Branch order by Highest_Sale desc;
-- Here we can see the average sales per each branch
select Branch, avg(Total_Price) from supermarket_sales_reviewed group by Branch order by Branch;
-- Looking here at the total number of people that patronised each branch which shows branch A having the highest number of patronage
select Branch, count(Gender) as Total_patrons from supermarket_sales_reviewed
group by branch order by branch;