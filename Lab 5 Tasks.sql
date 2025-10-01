-- Customers Table
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE,
    phone_number VARCHAR(20),
    city VARCHAR(50)
);


-- Items Table
CREATE TABLE items (
    item_id SERIAL PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    item_type VARCHAR(50),
    item_price NUMERIC(10,2) NOT NULL,
    amount_in_stock INT NOT NULL CHECK (amount_in_stock >= 0)
);

-- Orders Table
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    shipping_date DATE,
    item_id INT NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE,
    FOREIGN KEY (item_id) REFERENCES items(item_id) ON DELETE CASCADE
);


select * from customers;
select * from items;
select * from orders;


-- 1. Select or display all items with the minimum price
select * from items
order by item_price limit 1;

select min(item_price) from items;
select * from items where item_price = 3.99;
select * from items where item_price = (select min(item_price) from items);


-- 2. Find the order details of item with the minimum price
select * from orders;
select item_id from items where item_price = (select min(item_price) from items);

select * from orders
where item_id = (select item_id from items where item_price = (select min(item_price) from items));

-- 3. Retrieve the details of customer who placed the most recent order.
select * from orders;
select * from customers;


select customer_id from orders
where order_date = (select max(order_date) from orders);

select * from customers
where customer_id = (select customer_id from orders
where order_date = (select max(order_date) from orders));

-- 4. Find the customer whose date_of_birth is the earliest (oldest customer).
select * from customers
order by date_of_birth
limit 1;

select * from customers
where date_of_birth = (select min(date_of_birth) from customers);

-- MultiRow Subquery
-- subquery will return multiple rows and 1 column
-- ----------------------------------------------------------------------------

-- 1. Retrieves all customer details who placed an order IN FEB.
select Extract(month from order_date),order_date from orders;

select customer_id from orders
where Extract(month from order_date) = 2;

select * from customers
where customer_id in (select customer_id from orders
where Extract(month from order_date) = 2);

-- 2. Find the detail of customers who have ordered item with the minimum price

select * from customers
where customer_id in
(select customer_id from orders
where item_id = 
(select item_id from items where
item_price = (select min(item_price) from items)));

-- 3. Find all customers who have placed an order for items that have a stock of 50.

select * from customers
where customer_id in 
(select customer_id from orders
where item_id in
(select item_id from items
where amount_in_stock = 50));

-- 4.List all items that were ordered by customers living in Lahore.

select distinct item_id from orders
where customer_id in
(select customer_id from customers
where city = 'Lahore');


select * from items
where item_id in
(select item_id from orders
where customer_id in
(select customer_id from customers
where city = 'Lahore'));

-- ----------------------------------------------------------------------------
-- MultiColumn sub query
-- Returns multiple columns, useful for comparisons involving multiple values.
-- ----------------------------------------------------------------------------

-- 1. Retrieves orders where the same customer has ordered the same item more than once.


select * from orders;
select customer_id, item_id, count(*)
from orders
group by customer_id,item_id
having count(*)>1;

select * from orders
where customer_id = 20 and item_id = 38;

select * from orders
where (customer_id, item_id) in 
(select customer_id, item_id
from orders
group by customer_id,item_id
having count(*)>1);
