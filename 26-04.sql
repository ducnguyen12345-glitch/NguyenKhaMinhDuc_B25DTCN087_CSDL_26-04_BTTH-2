use mini_mart;

select * 
from products
where category = 'Nước giải khát'
and price between 10000 and 50000
and stock > 0;

select *
from customers 
where full_name like 'Nguyễn%'
or address = 'Ha Noi';

select o.or_id, o.order_date, o.status, c.full_name
from orders o
join customers c on  c.cus_id =  o.cus_id
order by order_date desc;

select c.full_name, o.order_date, p.product_name, od.quantity, od.total_price
from order_details od
join orders o on od.or_id = o.or_id
join products p on od.pro_id = p.pro_id
join customers c on o.cus_id = c.cus_id;

select *
from customers c
where not exists (
	select 1
	from orders o
	where o.cus_id = c.cus_id
);