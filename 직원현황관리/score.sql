drop table TBL_STUDENT_202210;

select stuid, sname, jumin, dept_name, phone, email from TBL_STUDENT_202210;

select st.stuid, st.sname, su.subname, sc.subcode, su.proname, sc.midscore, sc.finalscore, sc.attend, sc.report, sc.etc,
to_char((midscore+finalscore+attend+report+etc)/5, '999') as avg,
to_char((midscore*0.3+finalscore*0.3+attend*0.2+report*0.1+etc*0.1),'999,9') as total,
(midscore*0.3+finalscore*0.3+attend*0.2+report*0.1+etc*0.1) as grade
from TBL_STUDENT_202210 st, TBL_SCORE_202210 sc, TBL_SUBJECT_202210 su
where st.stuid = sc.sid and su.subcode = sc.subcode
order by sname asc;

CREATE TABLE TBL_STUDENT_202210(
stuid char(8) NOT NULL PRIMARY KEY,
sname varchar2(20),
dept_name varchar2(20),
jumin char(13),
phone char(13),
email char(30)
)

insert into TBL_STUDENT_202210 values('20220011','김한국','사회복지과','0301013111111','010-1111-1111','hankuk@naver.com');
insert into TBL_STUDENT_202210 values('20220012','홍길동','관광과','0202013222222','010-2222-2222','hongkil@naver.com');
insert into TBL_STUDENT_202210 values('20220013','김미자','패션디자인과','0203014333333','010-3333-3333','kimja@naver.com');
insert into TBL_STUDENT_202210 values('20220014','윤한얼','물리치료과','0204014444444','010-4444-4444','yoon@naver.com');
insert into TBL_STUDENT_202210 values('20220015','김성진','모던음악과','0205013555555','010-5555-5555','kimsj@naver.com');
insert into TBL_STUDENT_202210 values('20220016','조민지','건축과','0206014666666','010-6666-6666','jmg@naver.com');

CREATE TABLE TBL_SCORE_202210(
sid char(8) NOT NULL PRIMARY KEY,
subcode char(4),
midscore number,
finalscore number,
attend number,
report number,
etc number
)

insert into TBL_SCORE_202210 values('20220011','A001',80,90,100,100,100);
insert into TBL_SCORE_202210 values('20220012','A001',85,90,90,90,80);
insert into TBL_SCORE_202210 values('20220013','A001',75,90,80,77,80);
insert into TBL_SCORE_202210 values('20220014','A001',90,90,100,100,70);
insert into TBL_SCORE_202210 values('20220015','A002',70,70,80,80,90);
insert into TBL_SCORE_202210 values('20220016','A002',96,95,100,100,90);

CREATE TABLE TBL_SUBJECT_202210(
subcode char(4) NOT NULL PRIMARY KEY,
subname varchar2(30),
proname varchar2(20)
)

insert into TBL_SUBJECT_202210 values('A001','자바','정명석');
insert into TBL_SUBJECT_202210 values('A002','C언어','김미숙');
insert into TBL_SUBJECT_202210 values('A003','데이터메이스','서길동');
insert into TBL_SUBJECT_202210 values('A004','웹프로그래밍','이건원');
insert into TBL_SUBJECT_202210 values('A005','영어','박태민');

