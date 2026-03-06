select Dept, sum(Weekly_Sales) as dept_sales
from `vernal-acrobat-489421-e6.walmart_sales.sales_merged`
group by Dept
order by dept_sales DESC