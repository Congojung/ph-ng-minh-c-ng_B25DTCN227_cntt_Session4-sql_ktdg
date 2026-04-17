create database ShopManager ;
use ShopManager;

create table Categories(
category_id int primary key auto_increment,
category_name varchar(100) not null unique
);

create table Products(
product_id int primary key auto_increment ,
product_name varchar(100) not null unique,
price int not null check(price>0),
stock int not null check(stock>0),
category_id int,
foreign key(category_id) references Categories(catgory_id)
);
insert into Products (product_id,product_name,price,stock,category_id)
values
