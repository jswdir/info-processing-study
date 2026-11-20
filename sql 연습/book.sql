CREATE TABLE grade_tbl(
g_code char(2) not null PRIMARY KEY,
g_name varchar2(30)
)

CREATE TABLE member_tbl(
m_code varchar2(10) not null PRIMARY KEY,
m_name varchar2(50),
m_phone varchar2(20),
g_code char(2)
)

CREATE TABLE loan_tbl(
l_no varchar2(10) not null PRIMARY KEY,
m_code varchar2(10),
b_title varchar2(100),
l_date date,
l_time char(4),
l_status varchar2(20)
)

insert into grade_tbl values('GD','일반회원');
insert into grade_tbl values('SL','실버회원');
insert into grade_tbl values('GL','골드회원');

insert into member_tbl values('M001','김공단','010-1234-5678','GD');
insert into member_tbl values('M002','이공단','010-1234-6789','SL');
insert into member_tbl values('M003','박공단','010-1234-7890','GL');
insert into member_tbl values('M004','최공단','010-1234-0123','GD');
insert into member_tbl values('M005','청공단','010-1234-1234','SL');

insert into loan_tbl values('LN001','M002','파이썬 프로그래밍','20260501','0930','반납완료');
insert into loan_tbl values('LN002','M003','SQL 마스터','20260501','1100','대출중');
insert into loan_tbl values('LN003','M002','자바의 정석','20260502','1400','반납완료');
insert into loan_tbl values('LN004','M005','운영체제 개론','20260502','1530','대출중');
insert into loan_tbl values('LN005','M003','자료구조와 알고리즘','20260503','0900','대출중');
insert into loan_tbl values('LN006','M002','파이썬 프로그래밍','20260503','1200','반납완료');
insert into loan_tbl values('LN007','M001','알고리즘 입문','20260504','1000','반납완료');
insert into loan_tbl values('LN008','M004','운영체제 개론','20260504','1500','반납완료');
insert into loan_tbl values('LN009','M002','자료구조와 알고리즘','20260505','1100','대출중');
insert into loan_tbl values('LN010','M004','SQL 마스터','20260505','1645','대출중');

--작업 3
select l.l_no,m.m_name,g.g_name,
to_char(l.l_date, 'yyyy-mm-dd'),substr(l.l_time,1,2)||':'||substr(l.l_time,3,2)
from loan_tbl l, member_tbl m, grade_tbl g
where l.m_code=m.m_code and m.g_code=g.g_code

--작업4
select m.m_code,m.m_name,g.g_name,count(*)
from loan_tbl l,member_tbl m,grade_tbl g
where l.m_code = m.m_code and m.g_code = g.g_code
and g.g_name = '실버회원'
and l.l_status != '대출중'
group by m.m_code, m.m_name, g.g_name, l.l_status
order by count(*) desc

--작업5
select decode(g.g_code,'GL','골드회원','GD','일반회원','SL','실버회원'),
m.m_name,l.b_title,to_char(l.l_date,'yyyy-mm-dd'),l_status
from loan_tbl l, member_tbl m, grade_tbl g
where l.m_code = m.m_code
and m.g_code = g.g_code
and l.l_status = '대출중'
order by to_char(l.l_date,'yyyy-mm-dd'), m.m_name