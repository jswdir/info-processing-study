--char=trim으로
select ro.road_code, gu.guest_code, gu.guest_name, gu.guest_date, to_char(gu.guest_pay,'999,999')||'원',
to_char((ro.road_fee*pa.adult+ro.road_fee*pa.youth*0.5+ro.road_fee*pa.baby*0.3)-5000+gu.guest_pay,'999,999')||'원',
to_char((ro.road_fee*pa.adult+ro.road_fee*pa.youth*0.5+ro.road_fee*pa.baby*0.3)-5000,'999,999')||'원'
from TBL_GUEST_202507 gu, TBL_ROAD_202507 ro, TBL_PAY_202507 pa
where gu.guest_code = pa.guest_code and ro.road_code = pa.road_code
and ro.road_code = '무궁화길'

update TBL_GUEST_202507 set guest_date=?,guest_pay=? from TBL_GUEST_202507 where guest_code=?

select p.road_code, g.guest_code, g.guest_name, g.guest_date, g.guest_pay
from TBL_GUEST_202507 g, TBL_PAY_202507 p
where g.guest_code = p.guest_code and g.guest_code = 'R001'

CREATE TABLE TBL_GUEST_202507(
guest_code char(4) not null PRIMARY KEY,
guest_name varchar2(20),
guest_date char(8),
guest_pay number(5)
)

insert into TBL_GUEST_202507 values('R001','양선수','20250710',5000);
insert into TBL_GUEST_202507 values('R002','강선수','20250710',5000);
insert into TBL_GUEST_202507 values('R003','임선수','20250711',10000);

CREATE TABLE TBL_ROAD_202507(
road_code varchar2(20) not null PRIMARY KEY,
road_fee number(5)
)
                                         
insert into TBL_ROAD_202507 values('무궁화길'9500);
insert into TBL_ROAD_202507 values('개나리길'10000);
insert into TBL_ROAD_202507 values('소나기길'11000);
insert into TBL_ROAD_202507 values('사과나무길',15000);

CREATE TABLE TBL_PAY_202507(
road_code varchar2(20) not null,
guest_code char(4) not null,
adult number(3),
youth number(3),
baby number(3),
PRIMARY KEY(road_code,guest_code)
)

insert into TBL_PAY_202507 values('무궁화길','R001',2,1,1);
insert into TBL_PAY_202507 values('개나리길','R002',2,0,1);
insert into TBL_PAY_202507 values('소나기길','R003',0,3,0);
insert into TBL_PAY_202507 values('사과나무길','R004',2,0,2);