-- SQL Retail Sales Analysis - Project 1



-- create table
DROP TABLE IF EXISTS retail_sale01;
CREATE TABLE retail_sale01 (
			transactions_id INT PRIMARY KEY,
		    sale_date DATE,	
		    sale_time TIME,
		    customer_id INT,	
		    gender VARCHAR(10),
		    age INT,
		    category VARCHAR(35),
		    quantity INT,
		    price_per_unit FLOAT,	
		    cogs FLOAT,
		    total_sale FLOAT

);

select * from retail_sale01
limit 10;

--

select COUNT(*) from retail_sale01;

--

select * from retail_sale01
WHERE transactions_id is not NULL;

--

select * from retail_sale01
WHERE
transactions_id is null
OR
sale_date is null
OR
sale_time is null
OR
customer_id is null
OR 
gender is null
OR
category is null
OR
quantity is null
OR
price_per_unit is null
OR
cogs is null
OR
total_sale is null


----
SELECT COUNT(distinct (customer_id)) from retail_sale01

----

SELECT COUNT(distinct (category)) from retail_sale01

----
-- q1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
SELECT * from retail_sale01
where sale_date = '2022-11-05';

----
-- q2 Write a SQL query to retrieve all transactions where the category is 'Clothing'
-- and the quantity sold is more than 4 in the month of Nov-2022
SELECT * from retail_sale01
where category = 'Clothing' and quantity > 3
AND sale_date BETWEEN '2022-11-01' AND '2022-11-30';

----
-- q3 Write a SQL query to calculate the total sales (total_sale) for each category 
SELECT 
		category ,
		count(*) as total_orders,
		sum (total_sale) as net_sale 
from retail_sale01
group by 1


-----
-- q4 Write a SQL query to find the average age of customers who purchased items 
-- from the 'Beauty' category
select round(avg(age) , 3) as AVG_AGE  from retail_sale01
where category = 'Beauty';

------
-- q5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
SELECT * from retail_sale01
where total_sale >'1000';

------
-- q6 Write a SQL query to find the total number of transactions (transaction_id) 
-- made by each gender in each category
SELECT 
	category,
	gender,
	count(*) as total

from retail_sale01
group by
category,
gender;

-----
-- q7 Write a SQL query to calculate the average sale for each month.
-- Find out best selling month in each year
SELECT * FROM (
	SELECT 
		extract(YEAR from sale_date) ,
		extract(month from sale_date) as monthss,
		round(avg(total_sale)) as total_sale,
		RANK() OVER(PARTITION BY extract(YEAR from sale_date) ORDER BY round(avg(total_sale)) DESC )
		as RANKk
	
	from retail_sale01
	group by 1,2
	)
where RANKk = 1 or RANKk = 2  

---------
-- q8 Write a SQL query to find the top 5 customers based on the highest total sales 
SELECT 
	customer_id,
	sum (total_sale)
from retail_sale01
GROUP BY 1
order by 2 DESC
limit 5


------
-- q9 Write a SQL query to find the number of unique customers who purchased items from each category
SELECT 
	category,
	count(distinct (customer_id))
from retail_sale01
group by 1

-----
-- q10 Write a SQL query to create each shift and number of orders 
-- (Example Morning <12, Afternoon Between 12 & 17, Evening >17)
with hourly_sale
as (

SELECT *,
	CASE 
	WHEN EXTRACT (HOUR from sale_time) <12 then 'morning'
	WHEN EXTRACT (HOUR from sale_time) between 12 and 17 then 'afternoon'
	ELSE 'evening'
	end as shift
from retail_sale01
)SELECT 
	shift ,
	count(*) as total_order
from hourly_sale
group by shift


-- End of project no 1, OWNED BY HANY TAMER and ofc learnt from the great Zero Analyst 

