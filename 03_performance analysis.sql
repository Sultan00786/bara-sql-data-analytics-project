-- high level fuck :)
with yearly_product_sales as (
	select 
		YEAR(f.order_date) as order_year,
		p.product_name,
		COUNT(f.sales_amount) as total_orders,
		SUM(f.sales_amount) as current_sales
	from gold.fact_sales as f
	join gold.dim_products as p
	on f.product_key = p.product_key
	where f.order_date IS NOT NULL
	group by YEAR(f.order_date), p.product_name
),
average_sales as (
	select 
		*,
		AVG(current_sales) over(partition by product_name) as avg_sales,
		current_sales - AVG(current_sales) over(partition by product_name) as sales_diff
	from yearly_product_sales
),
prev_year_sales as (
	select
		*,
		case
			when sales_diff > 0 then 'Above Avg'
			when sales_diff < 0 then 'Below Aveg'
			else 'Average'
		end as sales_performance,
		LAG(current_sales,1,0) over(partition by product_name order by order_year) as prev_year_sales
	from average_sales
)

select
	*,
	current_sales - prev_year_sales as sales_change_from_prev_year
from prev_year_sales
order by product_name, order_year





--select top 1 *
--from gold.dim_customers

--select top 1 *
--from gold.dim_products

--select top 1 *
--from gold.fact_sales
