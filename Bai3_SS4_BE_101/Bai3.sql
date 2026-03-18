create table products(
	id serial primary key,
	name varchar(255),
    category varchar(100),
    price decimal(15, 2),
    stock INT,
    manufacturer varchar(100)
);

insert into products (id, name, category, price, stock, manufacturer) values
(1, 'Laptop Dell XPS 13', 'Laptop', 25000000, 12, 'Dell'),
(2, 'Chuột Logitech M90', 'Phụ kiện', 150000, 50, 'Logitech'),
(3, 'Bàn phím cơ Razer', 'Phụ kiện', 2200000, 0, 'Razer'),
(4, 'Macbook Air M2', 'Laptop', 32000000, 7, 'Apple'),
(5, 'iPhone 14 Pro Max', 'Điện thoại', 35000000, 15, 'Apple'),
(6, 'Laptop Dell XPS 13', 'Laptop', 25000000, 12, 'Dell'),
(7, 'Tai nghe AirPods 3', 'Phụ kiện', 4500000, null, 'Apple');

select * from products
--Chèn dữ liệu mới:
insert into products (id, name, category, price, stock, manufacturer) values (8, 'Chuột không dây Logitech M170', 'Phụ kiện', 300000, 20, 'Logitech');

--Cập nhật dữ liệu:
update products set price = price * 1.1 where manufacturer = 'Apple';

--Xóa dữ liệu:
delete from products where stock = 0;

--Lọc theo điều kiện:
select * from products where price between 1000000 and 30000000;

--Lọc giá trị NULL:
select * from products where stock is null;

--Loại bỏ trùng:
select distinct  manufacturer from products;

--Sắp xếp dữ liệu
select * from products order by price desc, name asc;

--Tìm kiếm (LIKE và ILIKE):
select * from products where name ILIKE '%laptop%';

--Giới hạn kết quả:
select * from products order by price desc LIMIT 2;
