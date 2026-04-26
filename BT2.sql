create database mini_mart_pro;
use mini_mart_pro;

create table customers (
    id int auto_increment primary key,
    full_name varchar(100) not null,
    phone varchar(15) unique,
    address varchar(150),
    customer_type enum('normal','vip') default 'normal',
    created_at datetime default current_timestamp
);

create table products (
    id int auto_increment primary key,
    product_name varchar(50) not null,
    category varchar(50),
    price decimal(10,2) check (price >= 0),
    stock int check (stock >= 0),
    status enum('available','out_of_stock') default 'available'
);

create table orders (
    id int auto_increment primary key,
    customer_id int,
    order_date datetime default current_timestamp,
    status enum('completed','cancelled') default 'completed',
    total_amount decimal(12,2) default 0,
    foreign key (customer_id) references customers(id)
);

create table order_details (
    id int auto_increment primary key,
    order_id int,
    product_id int,
    quantity int check (quantity > 0),
    foreign key (order_id) references orders(id),
    foreign key (product_id) references products(id)
);

insert into customers(full_name, phone, address, customer_type) values
('nguyen van a','091111111','da nang','vip'),
('tran thi b','092222222','hai phong','normal'),
('le van c','093333333','ha noi','vip'),
('pham thi d','094444444','tp hcm','normal'),
('hoang van e','095555555','hue','normal'),
('do thi f','096666666','can tho','normal'),
('vu van g','097777777','quang ninh','normal');

insert into products(product_name, category, price, stock, status) values
('mi tom','thuc pham',20000,50,'available'),
('banh mi','thuc pham',15000,40,'available'),
('nem chua','thuc pham',30000,0,'out_of_stock'),
('dau goi','cham soc ca nhan',80000,25,'available'),
('xa phong','cham soc ca nhan',10000,60,'available'),
('kem danh rang','cham soc ca nhan',35000,30,'available'),
('coca','nuoc giai khat',12000,100,'available'),
('pepsi','nuoc giai khat',12000,90,'available'),
('nuoc cam','nuoc giai khat',25000,20,'available'),
('nuoc loc','nuoc giai khat',5000,200,'available');

insert into orders(customer_id, order_date, status) values
(1,'2026-04-01','completed'),
(2,'2026-04-02','completed'),
(3,'2026-04-03','completed'),
(4,'2026-04-04','cancelled'),
(5,'2026-04-05','completed');

insert into order_details(order_id, product_id, quantity) values
(1,1,5),
(1,2,2),
(1,4,1),
(2,3,1),
(2,5,3),
(3,6,2),
(3,7,5),
(3,8,1),
(4,2,1),
(4,9,2),
(5,1,1),
(5,10,4);

select 
o.id,
c.full_name,
sum(p.price * od.quantity) as total_money
from orders o
join customers c on c.id = o.customer_id
join order_details od on od.order_id = o.id
join products p on p.id = od.product_id
group by o.id;

select 
c.full_name,
count(o.id) as total_orders
from customers c
join orders o on o.customer_id = c.id
group by c.id
order by total_orders desc
limit 1;

select 
p.product_name,
sum(od.quantity) as total_sold
from products p
join order_details od on od.product_id = p.id
group by p.id
order by total_sold desc
limit 3;

select * 
from customers 
where id not in (
select customer_id from orders
);

select 
o.id,
sum(p.price * od.quantity) as total
from orders o
join order_details od on od.order_id = o.id
join products p on p.id = od.product_id
group by o.id
having total > 100000;