select c.custom_code,custom_name,custom_mail,custom_grade,elec_use||'Kw',
       decode(elec_code, '1', '-', '2', '5인이상', '3', '3자녀', '4', '출산가구', '5', '생명유지장치'),
       to_char(elec_code,'999,999')||'원'
from TBL_CUSTOM_2025 c, TBL_ELEC_2025 e
where c.custom_code = e.custom_code
order by custom_code


select c.custom_code,custom_name,custom_grade,elec_use||'Kw',
       decode(elec_code, '1', '-', '2', '5인이상', '3', '3자녀', '4', '출산가구', '5', '생명유지장치'),
       to_char(
           case 
               when elec_code = '2' then
                   (case custom_grade
                       when 'A' then (elec_use*150)
                       when 'B' then (elec_use*100)
                       else (elec_use*50)
                    end) * 0.95
               when elec_code = '3' then
                   (case custom_grade
                       when 'A' then (elec_use*150)
                       when 'B' then (elec_use*100)
                       else (elec_use*50)
                    end) * 0.95
               when elec_code = '4' then
                   (case custom_grade
                       when 'A' then (elec_use*150)
                       when 'B' then (elec_use*100)
                       else (elec_use*50)
                    end) * 0.90
               when elec_code = '5' then
                   (case custom_grade
                       when 'A' then (elec_use*150)
                       when 'B' then (elec_use*100)
                       else (elec_use*50)
                    end) * 0.85
               else
                   (case custom_grade
                       when 'A' then (elec_use*150)
                       when 'B' then (elec_use*100)
                       else (elec_use*50)
                    end)
           end,
           '999,999'
       )||'원',custom_check
from TBL_CUSTOM_2025 c,TBL_ELEC_2025 e,TBL_PAY_2025 p
where c.custom_code = e.custom_code and e.custom_code=p.custom_code
and c.custom_code='B002'


update TBL_PAY_2025 set custom_check='Y' where custom_code='A001'

drop table TBL_PAY_2025

CREATE TABLE TBL_CUSTOM_2025(
custom_code char(4) not null PRIMARY KEY,
custom_name varchar2(25),
custom_mail varchar2(15),
custom_phone varchar2(15),
custom_grade char(1)
)

insert into TBL_CUSTOM_2025 values('A001','홍길동','hong@abc.com','01011112222','A');
insert into TBL_CUSTOM_2025 values('B001','성공컴퍼니','abcd@abc.com','03112341234','B');
insert into TBL_CUSTOM_2025 values('C001','무지개고등학교','cdef@abc.com','03177771234','C');
insert into TBL_CUSTOM_2025 values('A002','김길동','kim@abc.com','01022223333','A');
insert into TBL_CUSTOM_2025 values('C002','별중학교','star@abc.com','03112345555','C');

CREATE TABLE TBL_ELEC_2025(
custom_code char(4) not null PRIMARY KEY,
elec_use number(5),
elec_code char(1)
)

insert into TBL_ELEC_2025 values('A001',100,'2');
insert into TBL_ELEC_2025 values('B001',100,'1');
insert into TBL_ELEC_2025 values('C001',350,'1');
insert into TBL_ELEC_2025 values('A002',110,'4');
insert into TBL_ELEC_2025 values('B002',200,'5');
insert into TBL_ELEC_2025 values('C002',250,'1');

select *
from TBL_PAY_2025

CREATE TABLE TBL_PAY_2025(
custom_code char(4) not null PRIMARY KEY,
custom_pay number(6),
custom_check char(1)
)

insert into TBL_PAY_2025 values('A001', null, 'N');
insert into TBL_PAY_2025 values('B001', null, 'N');
insert into TBL_PAY_2025 values('C001', null, 'N');
insert into TBL_PAY_2025 values('A002', null, 'N');
insert into TBL_PAY_2025 values('B002', null, 'N');
insert into TBL_PAY_2025 values('C002', null, 'N');