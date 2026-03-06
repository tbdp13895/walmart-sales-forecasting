select IsHoliday, avg(Weekly_Sales) as avg_sales
from `vernal-acrobat-489421-e6.walmart_sales.sales_merged`
group by IsHoliday