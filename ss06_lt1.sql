create table product (
    id serial primary key,
    name varchar(100),
    category varchar(50),
    price numeric(10,2),
    stock int
);

insert into product (name, category, price, stock)
values ('Ao Khoac', 'Ao Thu Dong', 100000.00, 12),
        ('Ao Gio', 'Ao Thu Dong', 100000.00, 12),
       ('Quan Au', 'Quan Au', 120000.00, 12),
       ('Giay Au', 'Giay Au', 400000.00, 12),
       ('Giay the thao', 'Giay the thao', 200000.00, 12);
--Hiển thị danh sách toàn bộ sản phẩm
select id, name, category, price, stock
    from product;
-- Hiển thị 3 sản phẩm có giá cao nhất
select id, name, category, price, stock
from product
order by price desc
limit 3;

-- Hiển thị các sản phẩm thuộc danh mục “Điện tử” có giá nhỏ hơn 10,000,000
-- Em ban quan ao nen se thay bang Ao Thu Dong
select id, name, category, price, stock
from product
where category = 'Ao Thu Dong' and price < 10000000;

-- Sắp xếp sản phẩm theo số lượng tồn kho tăng dần
select id, name, category, price, stock
from product
order by stock desc;