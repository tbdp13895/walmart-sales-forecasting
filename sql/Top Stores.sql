select Store, sum(Weekly_Sales) as total_sales
from `vernal-acrobat-489421-e6.walmart_sales.sales_merged`
group by Store
order by total_sales DESC

