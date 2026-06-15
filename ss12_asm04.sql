-- tạo bảng products
create table products (
    product_id serial primary key,
    name varchar(50),
    price numeric
);

-- tạo bảng orders
create table orders (
    order_id serial primary key,
    product_id int references products(product_id),
    quantity int,
    total_amount numeric
);

-- dữ liệu sản phẩm
insert into products(name, price)
values
('ban phim', 100000),
('chuot', 50000),
('man hinh', 200000);

-- function tính tổng tiền
create or replace function calculate_total()
returns trigger
as $$
declare
    v_price numeric;
begin
    select price
    into v_price
    from products
    where product_id = new.product_id;

    new.total_amount := new.quantity * v_price;

    return new;
end;
$$ language plpgsql;

-- trigger
create trigger trg_calculate_total
before insert
on orders
for each row
execute function calculate_total();

-- thêm đơn hàng
insert into orders(product_id, quantity)
values
(1, 2),
(2, 5),
(3, 1);

-- xem kết quả
select * from orders;