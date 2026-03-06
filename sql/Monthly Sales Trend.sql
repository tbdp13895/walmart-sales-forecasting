select 
  extract(year from Date) as year,
  extract(month from Date) as month,
  sum(Weekly_Sales) as total_sales
from `vernal-acrobat-489421-e6.walmart_sales.sales_merged`
group by year,month
order by year, month