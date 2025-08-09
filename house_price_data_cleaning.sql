
select * from house_price;

select * ,
row_number() over(partition by price, area, bedrooms,furnishingstatus) as row_num
from house_price;

with duplicate_cte as(
	select * ,
	row_number() over(partition by price, area, bedrooms,furnishingstatus) as row_num
	from house_price
)
select * 
from duplicate_cte 
where row_num > 1;

select * from employee_demographics;
select * from layoffs;
drop table layoffs ;
with parks_dupl as (
	select *,
	row_number() over (partition by employee_id, first_name) as row_num
    from employee_demographics

)
select * from parks_dupl where row_num >1;






with dupl_check as (
	select * , row_number() over (partition by  company, Location_HQ) as row_num
    
    from layoffs

)

select * from dupl_check 
where row_num > 1