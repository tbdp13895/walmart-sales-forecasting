create or replace table `vernal-acrobat-489421-e6.walmart_sales.sales_merged` as

select t.Store,
    t.Dept,
    t.Date,
    t.Weekly_Sales,
    t.IsHoliday,

    f.Temperature,
    f.Fuel_Price,

    ifnull(safe_cast(f.MarkDown1 as float64),0) as MarkDown1,
    ifnull(safe_cast(f.MarkDown2 as float64),0) as MarkDown2,
    ifnull(safe_cast(f.MarkDown3 as float64),0) as MarkDown3,
    ifnull(safe_cast(f.MarkDown4 as float64),0) as MarkDown4,
    ifnull(safe_cast(f.MarkDown5 as float64),0) as MarkDown5,
    
    f.CPI,
    f.Unemployment,

    s.Type,
    s.Size

from `vernal-acrobat-489421-e6.walmart_sales.train` t

left join `vernal-acrobat-489421-e6.walmart_sales.features` f
on t.Store = f.Store
and t.Date = f.Date
and t.IsHoliday = f.IsHoliday

left join `vernal-acrobat-489421-e6.walmart_sales.stores` s
on t.Store = s.Store
