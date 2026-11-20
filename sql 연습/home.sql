--작업1
CREATE TABLE TBL_MEMBER_202603(
custno char(4) NOT NULL PRIMARY KEY,
custname varchar2(20),
gender char(1),
phone char(11),
joindate date,
grade char(1)
)

insert into TBL_MEMBER_202603 values('1001','김공단','M','01011112222','20260501','B');
insert into TBL_MEMBER_202603 values('1002','백공단','F','01011113333','20260502','B');
insert into TBL_MEMBER_202603 values('1003','양공단','F','01011114444','20260503','A');
insert into TBL_MEMBER_202603 values('1004','심공단','M','01011115555','20260504','C');
insert into TBL_MEMBER_202603 values('1005','홍공단','F','01011116666','20260505','A');
--작업2
CREATE TABLE TBL_MONEY_202603(
saleno char(7) not null,
custno char(4) not null,
pcost number(8),
amount number(4),
pcode varchar2(4),
PRIMARY KEY(saleno, custno)
)

insert into TBL_MONEY_202603 values('2026001','1001',5000000,1,'C001');
insert into TBL_MONEY_202603 values('2026002','1002',1500000,4,'C002');
insert into TBL_MONEY_202603 values('2026003','1003',2000000,3,'C003');
insert into TBL_MONEY_202603 values('2026004','1004',1400000,2,'C004');
insert into TBL_MONEY_202603 values('2026005','1001',1500000,1,'C002');
insert into TBL_MONEY_202603 values('2026006','1002',1500000,2,'C002');
insert into TBL_MONEY_202603 values('2026007','1003',2000000,3,'C003');
insert into TBL_MONEY_202603 values('2026008','1005',1400000,2,'C004');
insert into TBL_MONEY_202603 values('2026009','1005',5000000,3,'C001');
--작업3
insert into TBL_MEMBER_202603 values('1006','진공단','F','0101111777','20260506','A');

--작업4
select custno, custname, decode(gender,'M','남','F','여') as gender, substr(phone,1,3)||'-'||substr(phone,4,4)||'-'||substr(phone,8,4),
substr(to_char(joindate,'YYYYMMDD'),1,4)||'년'||substr(to_char(joindate,'YYYYMMDD'),5,2)||'월'||substr(to_char(joindate,'YYYYMMDD'),7,2)||'일',
decode(grade,'A','VIP','B','일반','C','직원') as grade
from TBL_MEMBER_202603;

--작업5
select me.custno, me.custname, decode(me.grade,'A','VIP','B','일반','C','직원') as grade, to_char(sum(mo.pcost * mo.amount)/1000,'999,999')||'천원' total
from TBL_MEMBER_202603 me, TBL_MONEY_202603 mo
where me.custno = mo.custno
group by me.custno, me.custname, me.grade
order by grade;

--작업6
select mo.saleno, me.custname, mo.amount, '￦'||to_char(mo.pcost * mo.amount, '999,999,999')
from TBL_MONEY_202603 mo
join TBL_MEMBER_202603 me on me.custno = mo.custno 
where mo.pcode = 'C001'
order by mo.saleno;

select mo.saleno, me.custname, mo.amount, '￦'||to_char(mo.pcost * mo.amount, '999,999,999')
from TBL_MONEY_202603 mo
join TBL_MEMBER_202603 me on me.custno = mo.custno 
where mo.pcode = 'C004'
order by mo.saleno;