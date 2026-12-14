select * from gold.fact_sales

select 
	*, 
	-- provides same total sum for all rows
	--SUM(total_sum) OVER () as cumulative_sum 
	-- calculates cumulative sum by order_month
	--SUM(total_sum) OVER (ORDER BY order_month) as cumulative_sum 
	-- calculates cumulative sum by order_month and partitions by order_month (running cumulative sum for specify year, it get reset when new year start)
	SUM(total_sum) 
	OVER (
		PARTITION BY DATETRUNC(YEAR,order_month) 
		ORDER BY order_month
	) as cumulative_sum,
	AVG(avg_price) 
	OVER (
		PARTITION BY DATETRUNC(YEAR,order_month) 
		ORDER BY order_month
	) as moving_avg
from (
	select 
		DATETRUNC(MONTH, order_date) as order_month,
		SUM(sales_amount) as total_sum,
		AVG(price) as avg_price
	from gold.fact_sales
	where order_date IS NOT NULL
	group by DATETRUNC(MONTH, order_date)
) t
order by order_month

