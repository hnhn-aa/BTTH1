create database mini_mart;
use mini_mart;

create table customers (
    id int auto_increment primary key,
    full_name varchar(100) not null,
    phone varchar(15) unique,
    address varchar(255),
    customer_type enum('normal','vip') default 'normal'
);

create table products (
    id int auto_increment primary key,
    product_name varchar(150) not null,
    category varchar(100) not null,
    price decimal(10,2) check(price >= 0),
    stock int default 0 check(stock >= 0)
);

create table orders (
    id int auto_increment primary key,
    customer_id int not null,
    order_date date default (current_date),
    status enum('completed','cancelled') default 'completed',
    foreign key (customer_id) references customers(id)
);

create table order_details (
    id int auto_increment primary key,
    order_id int not null,
    product_id int not null,
    quantity int check(quantity > 0),
    total_price decimal(10,2),
    foreign key (order_id) references orders(id),
    foreign key (product_id) references products(id)
);

insert into customers (full_name, phone, address, customer_type)
values
	('nguyen van a','0901111111','ha noi','vip'),
	('tran thi b','0902222222','da nang','normal'),
	('le van c','0903333333','hcm','normal'),
	('pham thi d','0904444444','hue','vip'),
	('hoang van e','0905555555','ha noi','normal'), 
	('do thi f','0906666666','hai phong','normal'), 
	('vo van g','0907777777','can tho','normal');

insert into products (product_name, category, price, stock) 
values
	('sua tuoi vinamilk','beverage',30000,50),
	('coca cola','beverage',15000,100),
	('pepsi','beverage',15000,80),
	('mi hao hao','food',5000,200),
	('gao st25','food',25000,70),
	('banh oreo','food',20000,0),
	('dau goi clear','personal care',120000,40),
	('sua tam lifebuoy','personal care',90000,30),
	('kem danh rang p/s','personal care',35000,60),
	('nuoc rua chen sunlight','personal care',45000,25);

insert into orders (customer_id, order_date, status) 
values
	(1,'2026-04-01','completed'),
	(2,'2026-04-05','completed'),
	(3,'2026-04-07','cancelled'),
	(4,'2026-04-10','completed'),
	(7,'2026-04-15','completed');

insert into order_details (order_id, product_id, quantity, total_price) 
values
	(1,1,2,60000),
	(1,4,5,25000),
	(1,7,1,120000),
	(2,2,3,45000),
	(2,5,2,50000),
	(3,3,2,30000),
	(3,6,1,20000),
	(4,1,1,30000),
	(4,8,2,180000),
	(4,9,1,35000),
	(5,4,10,50000),
	(5,10,1,45000);
    
update products
set stock = stock - 5
where id = 1;