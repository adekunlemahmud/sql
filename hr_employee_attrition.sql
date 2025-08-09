SELECT * FROM hr_employee_attrition;
ALTER TABLE hr_employee_attrition
RENAME COLUMN `ï»¿Age` TO Age;
SELECT  max(age) FROM hr_employee_attrition;
SELECT  min(age) FROM hr_employee_attrition;
SELECT  count(attrition) FROM hr_employee_attrition WHERE attrition = 'yes';
SELECT  count(attrition) FROM hr_employee_attrition WHERE attrition = 'no';
SELECT  
count(*) AS Total_Staff,
(sum(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)* 100.0/ count(*)) AS `%attrition`,
(sum(CASE WHEN attrition = 'No' THEN 1 ELSE 0 END)* 100.0/ count(*)) AS `%non_attrition`
FROM hr_employee_attrition;



ALTER TABLE hr_employee_attrition
ADD age_group text as (
        CASE 
            WHEN age BETWEEN 18 AND 30 THEN 'young'
            WHEN age BETWEEN 31 AND 45 THEN 'middle'
            WHEN age BETWEEN 46 AND 60 THEN 'old'
            ELSE 'out of range'
        END);
DELIMITER //

CREATE FUNCTION calc_percentage(numerator DECIMAL(10,2), denominator DECIMAL(10,2))
RETURNS DECIMAL(5,2)
DETERMINISTIC
BEGIN
    IF denominator = 0 THEN
        RETURN 0;
    ELSE
        RETURN (numerator * 100.0) / denominator;
    END IF;
END //

DELIMITER ;

WITH age_attrition_cte as (
SELECT age_group,COUNT(age_group) OVER (PARTITION BY age_group ) AS Total_by_age_group, attrition 
FROM hr_employee_attrition WHERE attrition = 'Yes')
SELECT age_group, Total_by_age_group
 FROM age_attrition_cte GROUP BY age_group;

-- This cte filters the Yes to attrition 
WITH age_attrition_cte AS (
    SELECT 
        age_group,
        attrition
    FROM hr_employee_attrition
    WHERE attrition = 'Yes'
),
-- this counts the different age group
age_group_counts AS (
    SELECT 
        age_group,
        COUNT(*) AS age_group_total
    FROM age_attrition_cte
    GROUP BY age_group
),
-- this counts the total age group
total_count_cte AS (
    SELECT COUNT(*) AS total_yes
    FROM age_attrition_cte
)
-- this now performs the pecentage proper
SELECT 
    agc.age_group,
    agc.age_group_total,
    calc_percentage(agc.age_group_total, t.total_yes) AS percentage
FROM age_group_counts agc, total_count_cte t;
-- this is now evident that the young and middle age group are with the highest attrition rate 

with total_by_dept_cte as(
select Department,count(*) as total_employees 
from hr_employee_attrition group by department
),
 dept_attrition_cte as (
SELECT department,COUNT(*) as attrition_yes 
FROM hr_employee_attrition WHERE attrition = 'Yes'
group by Department)
SELECT 
    t.department,
    t.total_employees,
    d.attrition_yes,
    calc_percentage(d.attrition_yes, t.total_employees) AS attrition_percentage
FROM total_by_dept_cte t
LEFT JOIN dept_attrition_cte d ON t.department = d.department;
-- Although R&D has the highest number of attrition but with a relative lowest percentage 
-- in relation to the total employee in that department
-- while sales department has the highest percentage of attrition
with total_cte as(
select  DistanceFromHome, count(*) as total_staff_by_distance 
from hr_employee_attrition 
group by DistanceFromHome),
attr_yes as(
select  DistanceFromHome, count(*) as total_yes_attrition_by_distance 
from hr_employee_attrition where Attrition = 'yes' 
group by DistanceFromHome)
select d.DistanceFromHome, d.total_staff_by_distance, a.total_yes_attrition_by_distance
from total_cte d join attr_yes a on d.DistanceFromHome = a.DistanceFromHome 
order by a.total_yes_attrition_by_distance desc;

-- Staff with the lowest distance from home takes the lead in attrition 
-- although they are also the most populated

select  Education, count(*) as total_attrition_by_education 
from hr_employee_attrition where Attrition = 'yes' 
group by Education order by total_attrition_by_education desc;

with total_cte as(
select  Education, count(*) as total_staff_by_education 
from hr_employee_attrition 
group by Education),
attr_yes as(
select  Education, count(*) as total_yes_attrition_by_Education 
from hr_employee_attrition where Attrition = 'yes' 
group by Education)
select d.Education, d.total_staff_by_Education, a.total_yes_attrition_by_Education, 
calc_percentage(a.total_yes_attrition_by_Education, d.total_staff_by_Education) as percentage
from total_cte d join attr_yes a on d.Education = a.Education 
order by a.total_yes_attrition_by_Education desc;

-- The mid educated i.e. degree holders are with the highest attrition

select environmentsatisfaction, count(*) 
from hr_employee_attrition group by environmentsatisfaction;

select environmentsatisfaction, count(*) 
from hr_employee_attrition where Attrition = 'yes' group by environmentsatisfaction;

select MonthlyIncome, count(*) 
from hr_employee_attrition group by MonthlyIncome order by MonthlyIncome desc;

select avg(MonthlyIncome) from hr_employee_attrition;
select max(MonthlyIncome) from hr_employee_attrition;
select min(MonthlyIncome) from hr_employee_attrition;

select MonthlyIncome, count(*) 
from hr_employee_attrition where Attrition = 'yes'
group by MonthlyIncome order by MonthlyIncome desc;

select EnvironmentSatisfaction, count(*)
from hr_employee_attrition where Attrition = 'yes' 
group by EnvironmentSatisfaction order by EnvironmentSatisfaction desc;

select JobSatisfaction, count(*)
from hr_employee_attrition where Attrition = 'yes' 
group by JobSatisfaction order by JobSatisfaction desc;

select EnvironmentSatisfaction, JobSatisfaction
from hr_employee_attrition where Attrition = 'yes';

select MonthlyIncome, count(*) 
from hr_employee_attrition where Attrition = 'yes' and MonthlyIncome > avg(MonthlyIncome);

select OverTime, count(*) 
from hr_employee_attrition where Attrition = 'yes' group by OverTime;

select MonthlyIncome, OverTime, PercentSalaryHike
from hr_employee_attrition where Attrition = 'yes'
order by MonthlyIncome desc;

select MonthlyIncome, MonthlyRate, HourlyRate
from hr_employee_attrition where Attrition = 'yes'
order by MonthlyRate desc;

SELECT
    CASE 
        WHEN MonthlyIncome < MonthlyRate THEN 'ANOMALY: Income < Rate'
        ELSE 'OK'
    END AS rate_vs_income_flag,
    COUNT(*) AS total_employees
FROM hr_employee_attrition
GROUP BY rate_vs_income_flag;
-- The monthlyrate looks like an anomaly which can not be considered as too many staff are 
-- having their income less than the monthly rate

select StandardHours, OverTime, PercentSalaryHike
from hr_employee_attrition where Attrition = 'yes'
order by PercentSalaryHike desc;

select TotalWorkingYears, YearsSinceLastPromotion, YearsAtCompany
from hr_employee_attrition where Attrition = 'yes'
order by YearsAtCompany desc;

select YearsAtCompany, count(*) 
from hr_employee_attrition where Attrition = 'yes' 
group by YearsAtCompany order by YearsAtCompany;

ALTER TABLE hr_employee_attrition
ADD yearsatcompany_group text as (
        CASE 
            WHEN YearsAtCompany BETWEEN 0 AND 2 THEN 'New hires'
            WHEN YearsAtCompany BETWEEN 3 AND 5 THEN 'Early tenure'
            WHEN YearsAtCompany BETWEEN 6 AND 10 THEN 'Mid-term'
            WHEN YearsAtCompany BETWEEN 11 AND 20 THEN 'Long-term'
            WHEN YearsAtCompany BETWEEN 21 AND 50 THEN 'Veterans'
            ELSE 'out of range'
        END);
	
Select yearsatcompany_group, count(*) as Total_attrition
from hr_employee_attrition where Attrition = 'yes' 
group by yearsatcompany_group order by Total_attrition;

