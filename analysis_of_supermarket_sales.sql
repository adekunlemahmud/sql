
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

-- Lets see what is happening at branch A which is located at Yangon
select * from supermarket_sales_reviewed
where Branch = 'A'
;
-- 101,151 is the total money made here at branch A
select sum(Total_Price) from supermarket_sales_reviewed where Branch = 'A';
-- the highest money made at branch A is 990
select max(Total_Price) from supermarket_sales_reviewed where Branch = 'A';
-- the average amount here is 297.5
select avg(Total_Price) from supermarket_sales_reviewed where Branch = 'A';
-- For Branch A, a man with a normal customer type bought the most from fashion accessories
select Gender,`Customer type`,`Product line`,Total_Price from supermarket_sales_reviewed
where Branch = 'A' order by Total_Price desc limit 1;
-- let see the gender with the most patronage, we seems to be having more males than females
select count(Gender) from supermarket_sales_reviewed
where Branch = 'A' and Gender = 'Male';
select count(Gender) from supermarket_sales_reviewed
where Branch = 'A' and Gender = 'Female';
-- The total number of patronage at branch A is 340
select count(Gender) from supermarket_sales_reviewed
where Branch = 'A';
-- Lets have a look at branch B next which is located at Mandalay
select * from supermarket_sales_reviewed
where Branch = 'B'
;
-- 101,138 is the total money made here at branch B which is a bit lesser than branch A
select sum(Total_Price) from supermarket_sales_reviewed where Branch = 'B';
-- the highest money made at branch B is 974
select max(Total_Price) from supermarket_sales_reviewed where Branch = 'B';
-- the average amount here is 304.6
select avg(Total_Price) from supermarket_sales_reviewed where Branch = 'B';
-- For Branch B, a woman with a normal customer type bought the most from home and lifestyle
select Gender,`Customer type`,`Product line`,Total_Price from supermarket_sales_reviewed
where Branch = 'B' order by Total_Price desc limit 1
;

-- let see the gender with the most patronage, we seems to also be having more males than females
select count(Gender) from supermarket_sales_reviewed
where Branch = 'B' and Gender = 'Male';
select count(Gender) from supermarket_sales_reviewed
where Branch = 'B' and Gender = 'Female';
-- The total number of patronage at branch B is 332 which is less than branch A
select count(Gender) from supermarket_sales_reviewed
where Branch = 'B';


-- Finally lets have a look at branch C next which is located at Naypyitaw
select * from supermarket_sales_reviewed
where Branch = 'C'
;
-- 105,311 is the total money made here which is far more than the other two branches, lets see how
select sum(Total_Price) from supermarket_sales_reviewed where Branch = 'C';
-- the highest money made at branch C is 993
select max(Total_Price) from supermarket_sales_reviewed where Branch = 'C';
-- the average amount here is 321.1
select avg(Total_Price) from supermarket_sales_reviewed where Branch = 'C';
-- For Branch C, a woman with a normal customer type bought the most from fashion and accessories
select Gender,`Customer type`,`Product line`,Total_Price from supermarket_sales_reviewed
where Branch = 'C' order by Total_Price desc limit 1
;

-- let see the gender with the most patronage, we seems to also be having more females than males here
select count(Gender) from supermarket_sales_reviewed
where Branch = 'C' and Gender = 'Male';
select count(Gender) from supermarket_sales_reviewed
where Branch = 'C' and Gender = 'Female';
-- The total number of patronage at branch C is 328 which is less than the other two branches
select count(Gender) from supermarket_sales_reviewed
where Branch = 'C';
-- Branch C has the highest total sales but lowest number of patronage meaning less people are paying more
-- Branch B has the lowest total sales and lowest patronage
-- Branch A has the highest patronage  