select Date, Sum(Weekly_Sales) as total_sales
from `vernal-acrobat-489421-e6.walmart_sales.sales_merged`
group by Date
Order by Date