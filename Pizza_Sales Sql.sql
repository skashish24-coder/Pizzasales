Select * from pizza_sales;
Select sum (total_price) As Total_revenue from pizza_sales;
Select sum (total_price) / Count(Distinct order_id) As Average_order_value from pizza_sales;
Select sum (quantity) As Total_pizza_Sold from pizza_sales;
Select Count(Distinct order_id) As Total_Order from pizza_sales;
Select Cast(Cast(Sum (quantity) As Decimal(10,2)) /Cast(Count (Distinct order_id) As Decimal(10,2)) As Decimal(10,2)) As Average_Pizza_Per_Order from pizza_sales;
Select DATENAME(DW,order_date) As order_day , Count(Distinct order_id) As Total_Order from pizza_sales
Group by DATENAME(DW,order_date),DATEPART(DW,order_date)
Order by DATEPART(DW,order_date);
Select DATENAME (Month,order_date) As Month_Name , COUNT(Distinct order_id) As Total_Order from pizza_sales
Group by DATENAME (MONTH,order_date) , DATEPART (Month,order_date)
Order by DATEPART(Month,order_date);
Select pizza_category, Cast(Sum(total_price) As Decimal(10,2)) As Total_Sales, Cast(Sum(total_price)*100/
(select Sum(total_price) from pizza_sales) As decimal(10,2)) As Percentage_Sales_pizza_category from pizza_sales
Group by pizza_category 
Order by pizza_category;
Select pizza_size, Cast(Sum(total_price) As Decimal(10,2)) As Total_Sales, Cast(Sum(total_price)*100/
(select Sum(total_price) from pizza_sales) As decimal(10,2)) As Percentage_Sales_pizza_category from pizza_sales
Group by pizza_size 
Order by pizza_size;
Select pizza_category,Sum (quantity) As Total_Quantity_Sold from pizza_sales
Group by pizza_category
Order by pizza_category
Select Top 5 pizza_name, SUM(total_price) As Total_revenue from pizza_sales
Group by pizza_name
Order by Total_revenue Desc;
Select Top 5 pizza_name, Cast(SUM(total_price) As Decimal(10,2)) As Total_revenue from pizza_sales
Group by pizza_name
Order by Total_revenue Asc;
Select Top 5 pizza_name, SUM(quantity) As Total_Quantity from pizza_sales
Group by pizza_name
Order by Total_Quantity Desc ;
Select Top 5 pizza_name, SUM(quantity) As Total_Quantity from pizza_sales
Group by pizza_name
Order by Total_Quantity ASC ;
Select Top 5 pizza_name, COUNT(Distinct order_id) As Total_order from pizza_sales
Group by pizza_name
Order by Total_order Desc;
Select Top 5 pizza_name, COUNT(Distinct order_id) As Total_order from pizza_sales
Group by pizza_name
Order by Total_order Asc;
