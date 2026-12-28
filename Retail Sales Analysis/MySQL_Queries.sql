use retail_db ;

select * from retail_sales_dataset;

select count(*) from retail_sales_dataset;

describe retail_sales_dataset ;

#check missing values
select * from retail_sales_dataset
where customer_id is NULL ;

select 
  count(*) as total_records ,
  sum(case when transaction_id is null then 1 else 0 end) as missing_trans_id ,
  sum(case when customer_id is null then 1 else 0 end) as missing_customer_id,
  sum(case when category is null then 1 else 0 end) as missing_category,
  sum(case when item is null then 1 else 0 end) as missing_items
from retail_sales_dataset ;

#duplicates

select transaction_id ,
  count(*) as duplicates
from retail_sales_dataset
group by transaction_id 
having count(*) > 1 ;