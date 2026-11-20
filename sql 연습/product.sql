CREATE TABLE category_tbl(
c_code char(2) not null PRIMARY KEY,
c_name varchar2(30)
)

CREATE TABLE product_tbl(
p_code varchar2(10) not null PRIMARY KEY,
p_name varchar2(50),
p_price number(10),
c_code char(2)
)

CREATE TABLE order_tbl(
o_no varchar2(10) not null PRIMARY KEY,
p_code varchar2(10),
o_qty number(5),
o_date date,
o_time char(4),
o_status varchar2(20)
)

insert into category_tbl values('EL','전자제품');
insert into category_tbl values('BK','도서');
insert into category_tbl values('FD','식품');

insert into product_tbl values('P001','노트북',1500000,'EL');
insert into product_tbl values('P002','마우스',30000,'EL');
insert into product_tbl values('P003','SQL정복',28000,'BK');
insert into product_tbl values('P004','파이썬입문',25000,'BK');
insert into product_tbl values('P005','사과',10000,'FD');
insert into product_tbl values('P006','오렌지',12000,'FD');

insert into order_tbl values('ORD001','P001',1,'20250501','1030','배송완료');
insert into order_tbl values('ORD002','P003',2,'20250501','1400','배송중');
insert into order_tbl values('ORD003','P005',5,'20250502','1100','배송완료');
insert into order_tbl values('ORD004','P001',1,'20250503','0900','주문접수');
insert into order_tbl values('ORD005','P004',3,'20250503','1530','배송완료');
insert into order_tbl values('ORD006','P002',1,'20250504','1200','배송중');
insert into order_tbl values('ORD007','P005',2,'20250505','1645','주문접수');
--작업3
select o.o_no, p.p_name,c.c_name,
to_char(p.p_price * o.o_qty,'999,999,999')||'원',
to_char(o.o_date,'yyyy-mm-dd'),
substr(o.o_time,1,2)||':'||substr(o.o_time,3,2)
from order_tbl o,product_tbl p,category_tbl c
where o.p_code = p.p_code and p.c_code = c.c_code;
--작업4
select o.o_no,p.p_name,c.c_name,
to_char(p.p_price*o.o_qty, '999,999,999')||'원',o.o_status
from order_tbl o,product_tbl p,category_tbl c
where o.p_code = p.p_code and p.c_code = c.c_code and
c.c_name = '전자제품' and o.o_status <> '배송중' and (p.p_price*o.o_qty) >= 100000
order by o.o_no;

--작업5
select c.c_name, count(o.o_no)||'건'
from order_tbl o, product_tbl p, category_tbl c
where o.p_code = p.p_code and p.c_code = c.c_code
group by c.c_name
order by count(o.o_no) desc;

--작업 6
select c.c_name, sum(o.o_qty)||'개'
from order_tbl o, product_tbl p, category_tbl c
where o.p_code = p.p_code and p.c_code = c.c_code
group by c.c_name
order by sum(o.o_qty) desc;