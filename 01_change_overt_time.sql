


--select  
--	YEAR(create_date) AS created_year,
--	MONTH(create_date) AS created_month,
--	COUNT(customer_number) AS total_customers
--from gold.dim_customers
--group by MONTH(create_date), YEAR(create_date)
--order by YEAR(create_date), MONTH(create_date)


select 
	YEAR(order_date) AS order_year,
	MONTH(order_date) AS order_month,
	SUM(sales_amount) AS total_sales
from gold.fact_sales
where order_date IS NOT NULL
group by YEAR(order_date), MONTH(order_date)
order by YEAR(order_date), MONTH(order_date);
--order by SUM(sales_amount) DESC