use retail_db ;
#Question 1: Overall Sales
select 
  sum(total_spent) as Total_revenue 
from retail_sales_dataset ;

#Question 2: Revenue by Product Category
select 
 category as Product_category ,
 sum(total_spent) as Total_revenue 
from retail_sales_dataset 
group by category 
order by 2 desc
limit 5 ;

#Question 3: Sales by Payment Method
select 
  distinct(count(transaction_id)) as total_sales ,
  payment_method 
from retail_sales_dataset
group by payment_method
order by 1 desc;

#Customer Analysis
#Question 4: How much does each customer spend in total?
select 
  customer_id as Customer_id ,
  sum(total_spent) as total_sales
from retail_sales_dataset
group by customer_id 
order by 2 desc;

#Question 5: Who are the top five customers by total spending?
select 
  customer_id as Customer_id ,
  sum(total_spent) as total_sales
from retail_sales_dataset
group by customer_id 
order by 2 desc
limit 5;

#Question 6: What is the average spending per transaction?
select 
  avg(total_spent) as Average_total_spending 
from retail_sales_dataset;





