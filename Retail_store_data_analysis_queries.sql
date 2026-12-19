use Retail_store;

select * from customers;
select * from products;
select * from  orders;
select * from  order_items;
select * from payments;
select * from product_reviews;


-- LEVEL 1
 
-- 1. Retrieve customer names and emails for email marketing

SELECT name, email FROM customers;

-- 2. View complete product catalog with all available details 

SELECT * FROM products;

-- 3. List all unique product categories 

SELECT distinct CATEGORY FROM products;

-- 4. Show all products priced above ₹1,000

SELECT Product_id, name as Product_name, Price
FROM products WHERE price>1000;

-- 5. Display products within a mid-range price bracket (₹2,000 to ₹5,000)

SELECT Product_id, name as Product_name, Price 
FROM products
WHERE Price between 2000 AND 5000;
 
 -- 6. Fetch data for specific customer IDs (e.g., from loyalty program list)
 
 select * FROM customers
 WHERE customer_id IN (2,8,15,23,27);
 
 -- 7. Identify customers whose names start with the letter ‘A’
 
SELECT name as Customer_name FROM customers 
 WHERE name LIKE "A%";
 
 -- 8. List electronics products priced under ₹3,000 
 
 SELECT name as Product_name, Category, Price FROM products 
 WHERE category = 'Electronics' AND Price<3000;
 
 -- 9. Display product names and prices in descending order of price
 
SELECT name as Product_name,Price 
FROM products 
ORDER BY Price DESC;
 
 -- 10. Display product names and prices, sorted by price and then by name
 
SELECT name as Product_name,Price 
FROM products 
ORDER BY Price DESC, name ASC;
 
 -- LEVEL 2
 -- 1. Retrieve orders where customer information is missing (possibly due to data migration or deletion) 
 
 SELECT * FROM orders 
 WHERE customer_id IS NULL;
 
 -- 2. Display customer names and emails using column aliases for frontend readability
 
 SELECT name AS Customer_name, email AS 'E-MAIL' 
 FROM customers;
 
 -- 3. Calculate total value per item ordered by multiplying quantity and item price
 
SELECT *, (quantity * item_price) AS Total_price 
FROM order_items;

-- 4. Combine customer name and phone number in a single column

select concat(name, "-", phone) as Name_phone 
from customers;

-- 5. Extract only the date part from order timestamps for date-wise reporting

select *, date(order_date) as Order_Date from orders;

-- 6. List products that do not have any stock left

select * from products where stock_quantity=0;

select p.product_id, p.name as product_name,p.stock_quantity as initial_stock,
sum(oi.quantity) as total_ordered_quantity,
(p.stock_quantity - sum(oi.quantity)) as remaining_stock
from products p left join order_items oi 
on p.product_id = oi.product_id
group by p.product_id
having remaining_stock <= 0
ORDER BY remaining_stock ASC;

-- level 3

-- 1. Count the total number of orders placed 

select count(order_id) as Total_orders from orders;

-- 2. Calculate the total revenue collected from all orders

select sum(total_amount) as Revenue
from orders where status= 'delivered';
 
-- 3. Calculate the average order value

select round(avg(total_amount),2) as Average_order_value from orders;

-- 4. Count the number of customers who have placed at least one order 

select count( distinct customer_id) as Customer_count
from orders;

-- 5. Find the number of orders placed by each customer

select customer_id, count(order_id) as No_of_orders
from orders group by customer_id;

-- 6. Find total sales amount made by each customer

select customer_id, sum(total_amount) as Total_sales_amount
from orders 
group by customer_id order by customer_id asc;

-- 7. List the number of products sold per category

select p.category, count(oi.quantity) as Item_sold
from products p inner join order_items oi
on p.product_id=oi.product_id group by p.category;

-- 8. Find the average item price per category 

select category, round(avg(price),2) as Average_price 
from products group by category;

-- 9. Show number of orders placed per day

select date(order_date) as Ordered_date, 
count(order_id) as Orders_per_day
from orders
group by ordered_date order by ordered_date desc;

-- 10. List total payments received per payment method 

select method as Payment_method, sum(amount_paid) as Total_amount
from payments group by payment_method;

-- LEVEL 4

-- 1. Retrieve order details along with the customer name (INNER JOIN)

select c.name, o.* 
from customers c inner join orders o
on c.customer_id = o.customer_id
order by o.order_id;

-- 2. Get list of products that have been sold (INNER JOIN with order_items)

select distinct p.Product_id, p.name as Product_name,count(oi.quantity) as Quantity_sold
from products p inner join order_items oi
on p.product_id = oi.product_id
where oi.quantity>0 group by p.product_id order by p.product_id;

-- 3. List all orders with their payment method (INNER JOIN)

select o.order_id, p.method as Payment_method
from orders o inner join payments p
on o.order_id = p.order_id order by o.order_id;

select o.*, p.method as Payment_method
from orders o inner join payments p
on o.order_id = p.order_id order by o.order_id;

-- 4. Get list of customers and their orders (LEFT JOIN)

select c.name, o.*
from customers c left join orders o 
on c.customer_id = o.customer_id
order by customer_id asc;

-- 5. List all products along with order item quantity (LEFT JOIN)

select p.Product_id, p.name as Product_name, 
count(oi.quantity) as Ordered_quantity
from products p left join order_items oi
on p.product_id= oi.product_id
group by p.Product_id;

-- 6. List all payments including those with no matching orders (RIGHT JOIN)

select p.payment_id,p.order_id as payment_order_id,
o.order_id,o.customer_id,p.payment_date, p.amount_paid,o.total_amount,
p.method, o.status
from orders o right join payments p
on p.order_id= o.order_id;

-- 7. Combine data from three tables: customer, order, and paymentD

select o.order_id, c.customer_id,c.name, o.order_date,
o.status,o.total_amount,p.amount_paid,p.method
from customers c inner join orders o 
	on c.customer_id=o.customer_id
inner join payments p 
	on o.order_id= p.order_id
order by o.order_id;

-- LEVEL 5

-- 1. List all products priced above the average product price

select product_id, name as Product_name,price 
from products 
where
price > (select round(avg(price),2) from products);

-- 2. Find customers who have placed at least one order

select customer_id,name as customer_name from customers
where customer_id in (select  customer_id from orders);

-- 3. Show orders whose total amount is above the average for that customer

select od.order_id, od.customer_id, od.total_amount 
from orders od where od.total_amount> 
	(select  avg( o.total_amount) as Average_amount 
    from orders o where od.customer_id = o.customer_id )
order by od.order_id;

-- 4. Display customers who haven’t placed any orders 

select customer_id, name from customers where customer_id not in
( select customer_id from orders where customer_id is not null);

-- 5. Show products that were never ordered 

select product_id,name as Product_name 
from products where product_id not in (
	select distinct product_id from order_items
    where product_id is not null);

-- 6. Show highest value order per customer

select o.customer_id,o.order_id, o.total_amount
from orders o
where o.total_Amount = (
   select max(odr.total_amount)
   from orders odr
    where odr.customer_id = o.customer_id)
order by o.customer_id;

-- 7. Highest Order value Per Customer (Including Names)

select c.customer_id, c.name as customer_name,
    (select max(total_amount) from orders o 
	where o.customer_id = c.customer_id) as Highest_order_value
from customers c
order by Highest_order_value desc;

-- LEVEL 6

-- 1. List all customers who have either placed an order or written a product review 

select c.customer_id, c.name as customer_name
from customers c
where c.customer_id in (
    select customer_id from orders
   union
    select customer_id from product_reviews)
order by c.customer_id asc;

-- 2. List all customers who have placed an order as well as reviewed a product

select c.customer_id, c.name as Customer_name from customers c
where c.customer_id in (
select customer_id from orders
INTERSECT 
select customer_id from product_reviews)
order by c.customer_id ;


select c.customer_id, c.name as Customer_name from customers c
where c.customer_id not in (
select customer_id from orders
except 
select customer_id from product_reviews)
order by c.customer_id ;