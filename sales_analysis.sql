create database ecommerce;

use ecommerce;

create table customers
(customer_id integer primary key,
name varchar(255),
city varchar(255),
signup_date date);

create table products
(product_id integer primary key,
product_name varchar(255),
category varchar(255),
price real
);

create table orders
(order_id integer primary key,
customer_id integer,
order_date date,
foreign key (customer_id) references 
customers(customer_id)
);

create table order_item
(order_item_id integer primary key,
order_id integer,
product_id integer,
foreign key (order_id) references orders (order_id),
foreign key (product_id) references products(product_id)
);

desc customers;

desc products;

desc orders;

desc order_item;

select * from customers;

select * from products;

select * from orders;

	alter table order_item
    Add	quantity integer;
    
    desc order_item;
    
    select * from order_item;
    
    select count(*) from customers;    
    
select count(*) from products;    

select count(*) from orders;

select count(*) from order_item;

select * from customers limit 5;

select * from products limit 5;

select * from orders limit 5;

select * from order_item limit 5;

select* from customers
where city='Mumbai';

select * from products
where price> 1000;

select o.order_id, c.name, o.order_date
from orders o
join customers c
on o.customer_id= c.customer_id;

select oi.order_id, p.product_name, oi.quantity
from order_item oi
join products p
on oi.product_id= p.product_id;

select customer_id, count(order_id)as total_orders
from orders 
group by customer_id;

select * from products
order by price desc;

select sum(quantity)
from order_item;


