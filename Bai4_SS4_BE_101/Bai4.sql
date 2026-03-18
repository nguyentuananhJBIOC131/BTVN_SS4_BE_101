create table students (
    id serial primary key,
    full_name varchar(100),
    gender varchar(20),
    birth_year int,
    major varchar(50),
    gpa decimal(3,2)
);
insert into students (id, full_name, gender, birth_year, major, gpa) values
    (1, 'Nguyễn Văn A', 'Nam', 2002, 'CNTT', 3.6),
    (2, 'Trần Thị Bích Ngọc', 'Nữ', 2001, 'Kinh tế', 3.2),
    (3, 'Lê Quốc Cường', 'Nam', 2003, 'CNTT', 2.7),
    (4, 'Phạm Minh Anh', 'Nữ', 2000, 'Luật', 3.9),
    (5, 'Nguyễn Văn A', 'Nam', 2002, 'CNTT', 3.6),
    (6, 'Lưu Đức Tài', '2004', 2004, 'Cơ khí', NULL),
    (7, 'Võ Thị Thu Hằng', 'Nữ', 2001, 'CNTT', 3.0);

select * from students

--Chèn dữ liệu mới:
insert into students (id, full_name, gender, birth_year, major, gpa) values (8, 'Phan Hoàng Nam', 'Nam', 2003, 'CNTT', 3.8);

--Cập nhật dữ liệu:
update students set gpa = 3.4 where full_name = 'Lê Quốc Cường';

--Xóa dữ liệu:
delete from students where gpa IS NULL;

--Truy vấn cơ bản:
select * from students where major = 'CNTT' and gpa >= 3.0 LIMIT 3;

--Loại bỏ trùng lặp:
select distinct major from students;

--Sắp xếp:
select * from students where major = 'CNTT' order by gpa desc, full_name asc;

--Tìm kiếm:
select * from students where full_name ILIKE 'Nguyễn%';

--Khoảng giá trị:
select * from students where birth_year between 2001 and 2003;