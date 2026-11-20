drop table table_name;
select max(custno)+1 from TBL_MEMBER_202503;

select custno,custname,decode(gender, 'M','남','F','여') as gender,
substr(phone, 1, 3)|| '-'|| substr(phone, 4, 4)||'-'|| substr(phone, 8) as phone,
substr(joindate, 1, 4)|| '년'|| substr(joindate, 5, 2)||'월'|| substr(joindate, 7) ||'일' as joindate,
decode(grade,'A','VIP','B','일반','C','직원') as grade
from TBL_MEMBER_202503;

select me.custno,custname,decode(grade,'A','VIP','B','일반','C','직원') as grade,to_char(sum(pcost*amount),'999,999,999')||'원'
from TBL_MEMBER_202503 me, TBL_MONEY_202503 mo
where me.custno = mo.custno
group by me.custno,custname,grade
order by sum(pcost*amount) desc;

select saleno,custno,amount,to_char(sum(pcost*amount),'999,999,999')||'원'
from TBL_MONEY_202503
group by saleno,custno,amount
;

CREATE TABLE TBL_MEMBER_202503(
custno char(4) PRIMARY KEY,
custname varchar2(20),
gender char(1),
phone char(11),
joindate varchar2(10),
grade char(1)
)

insert into TBL_MEMBER_202503 values('1001','김선수','M','01011112222','20250501','A');
insert into TBL_MEMBER_202503 values('1002','백선수','F','01011113333','20250502','B');
insert into TBL_MEMBER_202503 values('1003','양선수','F','01011114444','20250503','C');
insert into TBL_MEMBER_202503 values('1004','심선수','M','01011115555','20250504','A');
insert into TBL_MEMBER_202503 values('1005','홍선수','M','01011116666','20250505','B');

CREATE TABLE TBL_MONEY_202503(
saleno char(7),
custno char(4),
pcost number(8),
amount number(4),
pcode varchar2(4),
PRIMARY KEY(saleno,custno)
)

insert into TBL_MONEY_202503 values('2025001',1001,500,5,'C001');
insert into TBL_MONEY_202503 values('2025002',1002,1000,4,'C002');
insert into TBL_MONEY_202503 values('2025003',1003,2000,3,'C003');
insert into TBL_MONEY_202503 values('2025004',1004,1500,2,'C004');
insert into TBL_MONEY_202503 values('2025005',1001,500,1,'C001');
insert into TBL_MONEY_202503 values('2025006',1002,400,2,'C002');
insert into TBL_MONEY_202503 values('2025007',1003,200,3,'C003');
insert into TBL_MONEY_202503 values('2025008',1005,500,2,'C004');
insert into TBL_MONEY_202503 values('2025009',1005,1000,4,'C001');

