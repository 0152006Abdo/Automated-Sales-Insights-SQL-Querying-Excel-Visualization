create view vw_sales_KPIs As
select 
      sum(net_sales) As "Total Sales" ,
      Count(s_no)    As "Total Orders",
      sum(net_sales) / Count(s_no) As "Average Order Value"
      
from Sales_Data

Select * from vw_sales_KPIs

--Monthly Sales
select
       Year(date)  As "Year",
       Month(date) As "Month",
       sum(net_sales) As "Monthly Sales"
from Sales_Data
group by Month(date) ,Year(date)  
order by Year(date) Asc,Month(date)  Asc ;

-- Top Product 
select  Top 1
           Product As "Top Product" ,
           sum(net_sales) "Total Sales"
from Sales_Data
group by product
order by sum(net_sales) desc;

-- Annual Grouth  
select 
      Year(Date) "Year" ,
      sum(net_Sales) "Annual Sales"
from Sales_Data
group by Year(Date)
order by Year(Date);

-- Top 5 Products
select Top 5
      product "Top 5 Products",
      sum(net_sales) "Total Sales"
from Sales_Data
group by product
order by sum(net_sales) Desc ;

-- Sales For Branch
select 
      Branch,
      sum(net_sales) "Total Sales"
from Sales_Data
group by Branch
order by sum(net_sales) desc;

-- Top 3 Sales Persons
select Top 3
      sales_Person "Top 3 Sales Person",
      sum(net_sales) "Total Sales"
from Sales_Data
Group by sales_Person
order by sum(net_sales) desc;

--
