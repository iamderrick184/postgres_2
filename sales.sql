create table sales(
sale_id varchar (10)primary key,
product_id INT ,
quantity_sold INT ,
sale_amount decimal (10,2)
);

select *FROM sales

insert into sales(sale_id,product_id,quantity_sold,sale_amount)
values
('S01',1,10,800.00),
('S02',2,15,500.00),
('S03',3,20,300.00),
('S04',4,30,100.00),
('S05',5,25,20.00),
('S06',6,12,50.00),
('S07',7,8,200.00);

select sum (sale_amount) as "Total sales amount"
from sales

select avg(quantity_sold) as "Average quantity sold per Transaction"
from sales

select max(sale_amount) as "Maximum sale product"
from sales

select product_id,sale_id
from sales
order by quantity_sold DESC
LIMIT 1;

select count(*) as "Total number of transactions"
from sales;