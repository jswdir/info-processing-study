drop table TBL_SUBJECT_202605

CREATE TABLE TBL_STUDENT_202605(
stuid char(8) NOT NULL PRIMARY KEY,
sname varchar2(20),
major varchar2(30),
jumin char(13),
phone char(11),
e_date date
)

select stuid, sname, substr(jumin,1,6)||'-'||substr(jumin,7,13) as jumin, major, decode(substr(jumin,7,1),'3','남자','4','여자'), substr(phone,1,3)||'-'||substr(phone,4,4)||'-'||substr(phone,8,4) as phone,
to_char(e_date,'yyyy')||'년'||to_char(e_date,'mm')||'월'
from TBL_STUDENT_202605

insert into TBL_STUDENT_202605 values('2024001','김길동','소프트웨어개발과','0801013111111','01011111111','2024-03-02');
insert into TBL_STUDENT_202605 values('2024002','홍길동','인공지능과','0802013222222','01022222222','2024-09-02');
insert into TBL_STUDENT_202605 values('2025001','장길동','소프트웨어개발과','0903014333333','01033333333','2024-03-02');
insert into TBL_STUDENT_202605 values('2025002','윤길동','전자공학과','0904014444444','01044444444','2024-09-02');
insert into TBL_STUDENT_202605 values('2026001','이길동','인공지능과','1005013555555','01055555555','2024-03-02');
insert into TBL_STUDENT_202605 values('2026002','조길동','데이터과학과','1006014666666','01066666666','2024-09-02');

CREATE TABLE TBL_SCORE_202605(
sid char(8) NOT NULL,
subcode char(4) NOT NULL,
midscore number(3),
finalscore number(3),
attend number(3),
report number(3),
etc number(3),
PRIMARY KEY(sid, subcode)
)

select st.stuid, st.sname, su.subname, sc.midscore, sc.finalscore, sc.attend, sc.report, sc.etc,
to_char((sc.midscore+sc.finalscore)/2, '999.9'),
to_char((sc.midscore*0.2+sc.finalscore*0.3+sc.attend*0.2+sc.report*0.2+sc.etc), '999')
from TBL_STUDENT_202605 st, TBL_SCORE_202605 sc, TBL_SUBJECT_202605 su
where st.stuid = sc.sid and su.subcode = sc.subcode
order by to_char((sc.midscore*0.2+sc.finalscore*0.3+sc.attend*0.2+sc.report*0.2+sc.etc), '999') desc

insert into TBL_SCORE_202605 values('2024001','A001',81,95,50,45,10);
insert into TBL_SCORE_202605 values('2024002','A001',86,90,40,35,10);
insert into TBL_SCORE_202605 values('2025001','A002',71,90,40,25,10);
insert into TBL_SCORE_202605 values('2025002','A004',96,90,30,35,20);
insert into TBL_SCORE_202605 values('2026001','A002',71,70,30,50,20);
insert into TBL_SCORE_202605 values('2026002','A005',96,95,50,45,30);
insert into TBL_SCORE_202605 values('2024001','A004',96,95,40,50,20);
insert into TBL_SCORE_202605 values('2025002','A003',96,96,30,35,10);

CREATE TABLE TBL_SUBJECT_202605(
subcode char(4) NOT NULL PRIMARY KEY,
subname varchar2(30),
proname varchar2(20)
)

select * from TBL_SCORE_202605

select stuid, sname, major,
to_char((sc.midscore*0.2+sc.finalscore*0.3+sc.attend*0.2+sc.report*0.2+sc.etc), '999.9')
from TBL_STUDENT_202605 st, TBL_SCORE_202605 sc
where st.stuid = sc.sid and sc.subcode = 'A001'

select su.subcode, subname, count(*) as cnt,
to_char(min(sc.midscore*0.2+sc.finalscore*0.3+sc.attend*0.2+sc.report*0.2+sc.etc),'999.9') as min,
to_char(max(sc.midscore*0.2+sc.finalscore*0.3+sc.attend*0.2+sc.report*0.2+sc.etc),'999.9') as max,
to_char(sum(sc.midscore*0.2+sc.finalscore*0.3+sc.attend*0.2+sc.report*0.2+sc.etc),'999') as total,
to_char(avg(sc.midscore*0.2+sc.finalscore*0.3+sc.attend*0.2+sc.report*0.2+sc.etc),'999.9') as avg
from TBL_STUDENT_202605 st, TBL_SCORE_202605 sc, TBL_SUBJECT_202605 su
where st.stuid = sc.sid and sc.subcode = su.subcode
group by su.subcode, subname
order by subcode


insert into TBL_SUBJECT_202605 values('A001','자바','정공단');
insert into TBL_SUBJECT_202605 values('A002','C언어','김공단');
insert into TBL_SUBJECT_202605 values('A003','데이터베이스','서공단');
insert into TBL_SUBJECT_202605 values('A004','웹프로그래밍','이공단');
insert into TBL_SUBJECT_202605 values('A005','알고리즘','박공단');