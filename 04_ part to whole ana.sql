

with cat_sales as (
	select 
		p.category,
		SUM(f.sales_amount) as total_sales_by_cat
	from gold.fact_sales as f
	left join gold.dim_products as p
	on f.product_key = p.product_key
	group by p.category
)

select 
	*,
	SUM(total_sales_by_cat) over() as over_all_sales,
	total_sales_by_cat * 100.0 / SUM(total_sales_by_cat) over() as pct_of_total_sales
from cat_sales as ct
order by category



