-- Create a sales table
CREATE TABLE superstore_orders (
    order_id VARCHAR(20),
    customer_id VARCHAR(20),
    region VARCHAR(50),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    sales NUMERIC(10,2),
    quantity INT,
    discount NUMERIC(5,2),
    profit NUMERIC(10,2)
);

select * from superstore_orders;

--1. find the order with maximum profit 
select *from superstore_orders 
where profit=(select max (profit)from superstore_orders);

--2. find  all orders with sales grater than the average sales of all orders
select*from superstore_orders;
select avg(sales) from superstore_orders;

select *from superstore_orders
where sales >1012.438630;

select *from superstore_orders
where sales>(select avg(sales)from superstore_orders)

--3. find categories where total sales are higher than overall average sales 

select category, sum (sales)as total_sales 
from superstore_orders
group by 1
having sum (sales)> (select avg (sales)from superstore_orders)

select customer_id 
from superstore_orders 
where region in(select region
from superstore_orders
group by region 
having sum (profit)>35000);






