select * from layoffs_data;

create table layoffs like layoffs_data;
insert layoffs 
select * from layoffs_data;

select * 
from layoffs
where Laid_Off_Count = ''
;

select * ,
row_number()over(partition by Company, Location_HQ, Industry, Laid_Off_Count, `Date`, Source) as row_num
from layoffs;

with check_row_num as(
select * ,
row_number()over(partition by Company, Location_HQ, Industry, Laid_Off_Count, `Date`, Source) as row_num
from layoffs
) 
select * 
from check_row_num 
where row_num >1;

update layoffs
set company = trim(company);

select *
from layoffs
where Company = 'Terminus';

select distinct(industry)
from layoffs
order by 1;

select * 
from layoffs
where Industry like 'crypto%';

select distinct(Country)
from layoffs
order by 1;

select * 
from layoffs
where List_of_Employees_Laid_Off <> 'unknown'
;

select distinct stage 
from layoffs
order by 1
;

select * 
from layoffs
where Laid_Off_Count is null or Laid_Off_Count = ''
;

select * 
from layoffs
where Funds_Raised is null or Funds_Raised = ''
;

select * 
from layoffs
where Percentage is null or Percentage = ''
;

select * 
from layoffs
where Laid_Off_Count is not null and Laid_Off_Count <> ''
;

select * 
from layoffs
;

select company, Location_HQ, Industry, Laid_Off_Count,`Date`
from layoffs
where Laid_Off_Count <> ''
order by Laid_Off_Count desc
;
 
with duplicate_cte as(
	select * , row_number() over(partition by company, Location_HQ, Industry, `Date`, Laid_Off_Count) as row_num
    from layoffs
)
select * 
from duplicate_cte
where row_num > 1
;

with duplicate_cte as(
	select * , row_number() over(partition by company, Location_HQ, Industry, `Date`, Laid_Off_Count) as row_num
    from layoffs
)
select * 
from duplicate_cte
where row_num > 1
;
select * , 
row_number() over(partition by company, Location_HQ, Industry, `Date`, Laid_Off_Count) as row_num
from layoffs;

select * 
from layoffs
where row_num > 1;

CREATE TABLE `layoffs_2` (
  `Company` text,
  `Location_HQ` text,
  `Industry` text,
  `Laid_Off_Count` text,
  `Date` text,
  `Source` text,
  `Funds_Raised` double DEFAULT NULL,
  `Stage` text,
  `Date_Added` datetime DEFAULT NULL,
  `Country` text,
  `Percentage` text,
  `List_of_Employees_Laid_Off` text,
  `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

select * 
from layoffs_2;

select * , 
row_number() over(partition by company, Location_HQ, Industry,Laid_Off_Count, `Date`, `Source`,Funds_Raised,Stage, Date_Added, Country, Percentage, List_of_Employees_Laid_Off ) as row_num
from layoffs_2;

insert into layoffs_2
select *,
row_number() over(partition by company, Location_HQ, Industry,Laid_Off_Count, `Date`, `Source`,
Funds_Raised,Stage, Date_Added, Country, Percentage, List_of_Employees_Laid_Off ) as row_num
from layoffs; 

select * 
from layoffs_2
where row_num > 1;


delete 
from layoffs_2
where row_num > 1;

select distinct(company), trim(Company) from layoffs_2;

 update layoffs_2
set Company = trim(Company);
select Company from layoffs_2
where Company = 'Included Health'
;

select * 
from layoffs_2;

select distinct location_hq 
from layoffs_2
order by 1
;
select distinct Country
from layoffs_2
order by 1
;

select *
from layoffs_2
where Location_HQ like 'FÃ¸rde'
order by 1
;

select *
from layoffs_2
where Country = 'sweden'
order by 1
;
update layoffs_2
set location_hq = 'Dusseldorf'
where Location_HQ like '%Ã¼%';

update layoffs_2
set location_hq = 'Førde'
where Location_HQ like 'FÃ¸rde';


select *
from layoffs_2
where Location_HQ like 'MalmÃ¶'
;

update layoffs_2
set location_hq = 'Malmö'
where Location_HQ like 'MalmÃ¶'; 