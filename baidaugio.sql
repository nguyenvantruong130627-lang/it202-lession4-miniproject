create database ShopManager;
use ShopManager;

create table Categories (
	category_id int primary key	auto_increment,
    category_name char(255) not null
);



create table Products (
	product_id int primary key auto_increment,
    product_name char(255) not null,
    price decimal(18,2) not null,
    stock int not null,
    category_id int,
    constraint fk_product
    foreign key (category_id)
    references Categories(category_id)
    
);

insert into Categories 
values (null,'Điện tử'),
(null,'Thời trang');

insert into Products
values
(null,'iPhone 15',25000000,10,1),
(null,'Samsung S23', 20000000, 5 ,1),
(null,'Áo sơ mi nam', 500000, 50,2),
(null,'Giày thể thao', 1200000,20,2);

update Products
set price = 26000000
where product_id = 1;

update Products
set stock = stock + 10
where category_id = 1;

delete from Products
where product_id = 4;


SET SQL_SAFE_UPDATES = 0;
-- tắt safe mode

delete from Products
where price < 1000000;
-- xóa sản phẩm có giá nhỏ hơn 1000000 


select * from Products;
-- hiện thị tất cả danh sách

select * from Products
where stock > 15;
-- hiển thị sản phẩm có trong kho lớn hơn 15

select * from Products
where price >= 1000000 and price <= 25000000;


select * from Products
where product_name <> 'iPhone 15' and stock > 0;

select * from Products
where category_id <> 1 and price > 500000;