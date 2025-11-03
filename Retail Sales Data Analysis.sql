--Create Table & insert Column--
drop table if exists retail_sales;

create table retail_sales 
		(	
			transactions_id int primary key,
			sale_date date,
			sale_time time,
			customer_id int,
			gender varchar(15),
			age int,
			category varchar(15),
			quantiy int,
			price_per_unit float,
			cogs float,
			total_sale float
		);

--Data cleaning--
--Check for null rows--

select * from retail_sales
where 
		transactions_id is null
		or
		sale_date is null
		or
		sale_time is null
		or
		customer_id is null
		or
		gender is null
		or
		age is null
		or
		category is null
		or
		quantiy is null
		or
		price_per_unit is null
		or
		cogs is null
		or
		total_sale is null;
		

--Remove null rows--

delete from retail_sales
where 
		transactions_id is null
		or
		sale_date is null
		or
		sale_time is null
		or
		customer_id is null
		or
		gender is null
		or
		age is null
		or
		category is null
		or
		quantiy is null
		or
		price_per_unit is null
		or
		cogs is null
		or
		total_sale is null;


--Data Exporation--
--Total Number of Transactions--

select count(*)
as total_sale
from retail_sales;


--Total Number of Customers in the Dataset--

select count(distinct customer_id)
as Total_customers
from retail_sales;


--Total Number of Categories in the Dataset--

select count(distinct category)
as number_of_categories
from retail_sales;


--Names of all the Unique Categories in the Dataset--

select distinct category
as number_of_categories
from retail_sales;


--Data Analysis & Business Key Problems & Findings--

--All columns for sales made on '2022-11-05'--

select * from retail_sales
where
sale_date = '2022-11-05';


--All transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022--

select * from retail_sales
where
category = 'Clothing'
and 
to_char(sale_date, 'yyyy-mm') = '2022-11'
and
quantiy >= 4;


--Calculate the total sales for each category--

select 
	category,
	sum(total_sale)
	as net_sale,
	count(*)
	as total_orders
	from retail_sales
	group  by 1;
	

--Average age of customers who purchased items from the 'Beauty' category--

select
	round(avg(age),2)
	as average_age
	from retail_sales
	where category = 'Beauty';
	

--All transactions where total sale is greater than 1000--

select * from retail_sales
where
	total_sale > 1000;

--Total number of transactions (transaction_id) made by each gender in each category--

select 
	category, 
	gender,
	count(*)
	as total_transactions
from retail_sales
group by category,
		gender;
		

--Average sale for each month and best selling month in each year--

SELECT 
       year,
       month,
	   avg_sale
FROM 
	(    
		SELECT 
		EXTRACT(YEAR FROM sale_date)
		as year,
		EXTRACT(MONTH FROM sale_date)
		as month,
		AVG(total_sale)
		as avg_sale,
		RANK() OVER(PARTITION BY EXTRACT(YEAR FROM sale_date)
		ORDER BY AVG(total_sale) DESC)
		as rank
		FROM retail_sales
		GROUP BY 1, 2
	) 
as t1
WHERE rank = 1;

--Top 5 customers based on the highest total sales--

SELECT 
    customer_id,
    SUM(total_sale)
	as total_sales
FROM retail_sales
GROUP BY 1
ORDER BY 2 DESC
LIMIT 5;


--Number of unique customers who purchased items from each category--

SELECT 
    category,    
    COUNT(DISTINCT customer_id)
	as cnt_unique_cs
FROM retail_sales
GROUP BY category;


--Create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)--

WITH hourly_sale
AS
	(
		SELECT *,
	    CASE
	        WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
	        WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
	        ELSE 'Evening'
	    END
		as shift
		FROM retail_sales
	)
SELECT 
    shift,
    COUNT(*)
	as total_orders    
FROM hourly_sale
GROUP BY shift;