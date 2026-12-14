emp2 dept2 테이블을 참고하여,

'AL Pacino'와 "같은 지역"에서
근무하는 직원들의 평균 연봉보다
많이 받는 직원들의 사번, 이름, 부서번호, 부서이름, 근무지역, 급여 를 출력하세요.
select *
from emp2
select *
from dept2


select deptno
from emp2
where name = 'AL Pacino'

select area
from emp2 e, dept2 d
where e.name = 'AL Pacino'
and e.deptno = d.dcode;











select *
from emp2
where name = 'AL Pacino'

select *
from emp2 e, dept2 d
where e.deptno = d.dcode
and e.deptno IN (
	select ee.deptno
	from dept2 dd, emp2 ee
	where dd.dcode = ee.deptno
	and dd.area = (
			select
				d.area	
			from emp2 e, dept2 d
			where e.deptno = d.dcode
			and e.name = 'AL Pacino'
			)
		);




SELECT
    e.empno AS "사번",
    e.name AS "이름",
    e.deptno AS "부서번호",
    d.dname AS "부서이름",
    d.area AS "근무지역",
    e.pay AS "급여"
FROM emp2 e
JOIN dept2 d
    ON e.deptno = d.dcode
WHERE e.pay > (
    SELECT AVG(e2.pay)
    FROM emp2 e2
    JOIN dept2 d2
        ON e2.deptno = d2.dcode
    WHERE d2.area = (
        SELECT d3.area
        FROM emp2 e3
        JOIN dept2 d3
            ON e3.deptno = d3.dcode
        WHERE e3.name = 'AL Pacino'
    )
)
AND d.area = (
    SELECT d3.area
    FROM emp2 e3
    JOIN dept2 d3
        ON e3.deptno = d3.dcode
    WHERE e3.name = 'AL Pacino'
)
ORDER BY e.pay DESC;





SELECT
    e.empno AS "사번",
    e.name AS "이름",
    e.deptno AS "부서번호",
    d.dname AS "부서이름",
    d.area AS "근무지역",
    e.pay AS "급여"
FROM emp2 e, dept2 d
WHERE e.deptno = d.dcode
AND d.area = (
    SELECT dd.area
    FROM emp2 ee, dept2 dd
    WHERE ee.deptno = dd.dcode
    AND ee.name = 'AL Pacino'
)
AND e.pay > (
    SELECT AVG(ee.pay)
    FROM emp2 ee, dept2 dd
    WHERE ee.deptno = dd.dcode
    AND dd.area = (
        SELECT ddd.area
        FROM emp2 eee, dept2 ddd
        WHERE eee.deptno = ddd.dcode
        AND eee.name = 'AL Pacino'
    )
)
ORDER BY e.pay DESC;


-----------
ddl 테이블 제약 조건

default

create table new_table3
(
			no numeric(3) default 0,
			name varchar(8) default 'NONAME',
			birth date default current_date
);

insert into new_table3
values (1, 'namel', '2020-02-01')

select * from new_table3

insert into new_table3
values (2, null, '2020-02-02')

insert into new_table3 (no, birth)
values (3, '2020-02-03')

insert into new_table3 (no, name)
values (4, 'name4')

insert into new_table3 (name, birth)
values ('name5', '2020-02-05')

insert into new_table3
values (default, default,default)

insert into new_table3
values (6, 'name6', default)

-----------------------------------

unique : 중복되지 않는 유일한 값
not null : null 값은 저장 불가 ( 꼭 값이 있어야 된다)

무결성 (db 기본내용 -> 키값 -> 중복 X + NOT NULL)
	> 정확성 : 실제값이 정확하게 올바르게 저장
		키 저장 : 172.4 -> 1724
		생일 : 1995 -10-30   -> 1995-20-30
	> 일관성 : 같은 의미를 가진 데이터는 일관된 값을 보존(보유하고 있어야 된다) - 데이터가 동일해야 된다
			식당 테이블 키오스크 : 15,000원
			식당 포스기(인포카운터) : 13,000원

	> 완전성 : 필요 데이터가 존재해야 된다
			회원가입 -> 전화번호 인증 필수 -> 전화번호 : null ?? XXXXXXXXXXXXXXXXXXXXXXX
			배달주문 -> 메뉴0, 주문자0 -> 메뉴만 있고 주문자가 없다 ???? SXXXXXXXXXXXXXXXXX
	> 신뢰성 : 데이터에 대한 믿음(신뢰)
			계좌 잔액 10만원 -> 조회할 때마다 10만원. -> 8만원 9만원 ??? XXXXXXXXXXXXXXXX
			신발 구매 -> 재고확인 1개 -> 창고 -> 가지러갔더니 0개? 없네? XXXXXXXXXXXXXXXXXXXXXXX

CHECK : 저장 가능한 범위를 설정


select *
from t1

create table t1
(
 		no numeric(3) unique,
		 name varchar(8) NOT NULL,
		 birth date
);

insert into t1
values (1, 'name1', current_date)

insert into t1
values (2, null, current_date) -- 오류 

insert into t1
values (2, 'name2', current_date)

insert into t1
values (2, 'name3', current_date) -- unique 제약인 no 컬럼값에 중복된 값 저장을 시도해서 안 된다

insert into t1
values (3, 'name3', current_date)

insert into t1 (no, birth)
values (4, current_date) 	

insert into t1 (name, birth) 
values ('name4', current_date)

-------------------------------------
create table t2
(
  	no numeric(3) constraint t2_no_unique unique, 
	name varchar(8) constraint t2_name_notnull not null,
	birth DATE,
	score numeric(3) constraint t2_score_check check (score between 0 and 100),
	pass varchar(2) constraint t2_pass_check check (pass in ('y', 'n'))
	--pass boolean
)

데이터 타입 
숫자 / 문자 / 날짜
numeric, integer / varchar, text / date, timestamp

numeric(자릿수)
numeric(3) : 3자리수
numeric(6) : 6자리수

numeric(전체자리수, 소수점자리수)
numeric(6, 3) 전체 최대 6자리, 소수점 3자리
				123.456 O
				10.551 O
				1234.56 X 소수점자리를 미리 확보해두고 6자리
numeric : 자리수 없이 표기하면 거의 제한없이 숫자가 들어감

varchar(글자수)
varchar(6) : 6글자, 한글 6글자포함   <-- postgresql은 글자수
			바이트 : 숫자영문 1바이트, 한글 3바이트
			varchar(12) -> 12자리? 12byte? 인식기준 확인
			-> 만약 12byte로 인식시 한글(한글자3byte) 저장하면 4글자까지 제한 (byte인식 oracle db)

date / timestamp

boolean  True / False

--------------------------------
INSERT INTO t2
values (1, 'namel', current_date, 60, 'Y');

select * from t2;

insert into t2
values (1, 'namel', current_date, 60, 'Y') 

insert into t2
values (2, 'name2', current_date, 70, 'y')

--- boolean 컬럼
create table t3
(
 no integer,
 pass boolean default false
)

insert into t3 values(1, ture);
insert into t3 values(2, false);
insert into t3 values(3);

select * from t3

select *
from information_schema.table_constraints
where table_name = 't2'









-------------------------------------

사전준비.
CREATE TABLE temp_professor
AS
SELECT * FROM professor;

1.
temp_professor 테이블에서 직급이 조교수(assistant professor) 인 교수들의 
BONUS 를 200 만원으로 인상하세요.
CREATE TABLE temp_professor
AS
SELECT * FROM professor;

select *
from temp_professor

UPDATE temp_professor
SET bonus = 200
WHERE position = 'assistant professor';

2.
temp_professor 테이블에서 'Sharon Stone' 교수의 
직급과 동일한 직급을 가진 교수들 중
현재 급여가 250 만원이 안 되는 교수들의 
급여를 15% 인상하세요.

select *
from temp_professor
select *
from temp_professor
where name = 'Sharon Stone'

update temp_professor
set pay = pay * 1.15
where position = (
			select position
			from temp_professor
			where name = 'Sharon Stone'
			)
and pay < 250

DROP TABLE temp_professor;




사전준비.
CREATE TABLE temp_dept2
AS
SELECT * FROM dept2;

1. temp_dept2 테이블에 아래와 같은 내용으로 새로운 부서정보를 입력하세요.
* 부서번호 : 9010
* 부서명 : temp_10
* 상위부서 : 1006
* 지역 : temp area

select *
from temp_dept2

begin; --작업시작

insert into temp_dept2
values (9010, 'temp_10', 1006, 'temp area')

commit; --확정
rollback; --취소


2. temp_dept2 테이블에 아래와 같은 내용으로 특정컬럼에만 정보를 입력하세요
* 부서번호 : 9020
* 부서명 : temp_20
* 상위부서 : Business Department ( 1006 번 부서 )



3. professor 테이블에서 profno 가 3000 번 이하의 교수들의 profno , name , pay, bonus 를 가져와서 새로운 new_professor 테이블을 생성하면서 데이터 한번에 넘겨지며 저장하는 쿼리를 쓰세요.

4. new_professor 테이블에서 'Winona Ryder' 교수의 BONUS 를 100 만원으로 인상하세요.

-----------------------------

ddl 제약조건 key

pk(primary key) 기본키 (테이블당 한개만 설정 가능)
fk(foreign key) 외래키 (다른 테이블 식별 참조)

create table t4
(
	no numeric(3) primary key, --기본키설정 (not null, unique 포함)
	name varchar(8),
	birth date
)
select * from 

insert into t4 values (1, 'name1', current_date) 
insert into t4 values (1, 'name2', current_date) --pk 중복불가
insert into t4 values (null, 'name2', current_date) --pk null 불가

-------------------------- 기본키 한개만 설정

create table T5
(
	no numeric(3) primary key, -- 기본키설정 (not null, unique 포함)
	id varchar(32) primary key,  -- pk 두개 설정하는 표기 XXX
	name varchar(8),
	birth date
)

CREATE TABLE T5
(
    no numeric(3),
    id varchar(32),
    name varchar(8),
    birth date,
    CONSTRAINT t5_pk PRIMARY KEY (no, id)
);

select *
from t5

INSERT INTO t5
VALUES
    (2, '1', 'name1', CURRENT_DATE),
    (2, '2', 'name1', CURRENT_DATE),
    (3, '1', 'name1', CURRENT_DATE);

----------------------
fk (외래키)

student (profno 컬럼) --> professor(profno)

외래키 fk : 다른 테이블에 있는 키값 참조하는 컬럼
- 참조하는 테이블(부모테이블)에 존재하는 값만 사용 가능(+null도 가능) 
- 외래키 대상으로 설정된 부모테이블 입장 : 자신을 참조하는 자식 테이블 데이터가 존재하면, 설정에 따라 삭제가 불가능할 수도 있음

외래키 삭제 조건
ON DELETE cascade -> 해당값 참조하는 자식 데이터도 같이 삭제
on delete set null -> 부모값 삭제시 자식 데이터를 NULL로 변경해버린다.
on delete set default -> 부모값 삭제시 자식 데이터를 default 값으로 변경해버린다.

on delete no action -> 참조하는 자식값이 있으면 부모 데이터 삭제 불가(기본값)








-- 멤버, 취미클럽
create table t_club
(
	id numeric(3) primary key,
	name varchar(16)
)






create table t_member
(
	id numeric(3) primary key,
	name varchar(16), 
	-- 외래키 FK 설정
	club_id numeric(3) references t_club(id)




	
)
select * from t_club;
select * from t_member;

insert into t_club values (1, '독서');
insert into t_club values (2, '낮잠');
insert into t_club values (3, '등산');
insert into t_club values (4, '낚시');

insert into t_member values
	(1, 'name1', 2),
	(2, 'name2', 1),
	(3, 'name3', 4)

select *
from t_member m, t_club c
where m.club_id = c.id;

insert into t_member values(3, 'name4', 4) --pk 중복
insert into t_member values(4, 'name4', 5) --참조하는 부모 테이블에 없는 값

insert into t_member values (4, 'name4', null)

select *
from t_member m left outer join t_club c
on m.club_id = c.id

select *
from t_member
select *
from t_club

select 
	m.name AS "회원이름",
	c.name AS "동아리이름"
from t_club c, t_member m
where c.id = m.club_id

begin;

insert into t_member
values(5, '홍길동', 3)

DELETE FROM t_member
WHERE id = 5;

--부모클래스 데이터 삭제 시도

select *
--delete
from t_club 
where id = 3;

-- 자식 테이블 데이터를 먼저 삭제 -> 부모테이블 데이터 삭제

select *
delete t_member
where club_id = 3;

----
테이블 생성후 추후에 외래키 추가 / 삭제

alter talbe t_member drop constraint t_member_club_id_fkey; --테이블_컬럼_fkey

alter talbe t_member
add constraint fk_member_club foreign key (club_id) references t_club(id) on elete set null;

select *
from information_schema.table_constraints
where table_name = 't_member';







※ 과정에 따라 수행한 전체 쿼리 모아서 제출
1. 테이블 생성 쿼리
2. 데이터 저장 쿼리
3. 데이터 수정 쿼리
4. 데이터 삭제 쿼리
5. 데이터 조회 쿼리

* 다음 조건에 맞는 테이블을 생성하시오.
* 테이블명 : T_MENU_12

* 내부 컬럼 (컬럼명은 적절하게 지을 것!)
메뉴 아이디 : 숫자형, 기본키
메뉴 이름 : 128바이트 문자형, Null 이면 안됨!
가격 : 10자리 숫자형
종류 : 64바이트 문자형, Null 가능
메뉴개발일자 : 날짜타입

* 아래 데이터를 테이블에 저장하시오.

1 싸이버거 6000 완전식품 저장시점
2 콩나물비빔밥 7000 탄수화물 저장시점
3 닭가슴살 3000 단백질 저장시점
4 베트남쌀국수 8000 탄수화물 저장시점
5 라면 2000 밀가루 저장시점

* 생성한 해당 데이터를 조회하시오.

* 베트남쌀국수의 가격을 8500원으로 변경하시오.

* 메뉴에서 라면을 삭제하시오.

create table T_MENU_12
(
	menu_id numeric(10) primary key,
	menu_name varchar(128) not null,
	price numeric(10),
	category varchar(64),
	dev_date date
)

INSERT INTO T_MENU_12
VALUES
	(1, '싸이버거', 6000, '완전식품', CURRENT_DATE),
	(2, '콩나물비빔밥', 7000, '탄수화물', CURRENT_DATE),
	(3, '닭가슴살', 3000, '단백질', CURRENT_DATE),
	(4, '베트남쌀국수', 8000, '탄수화물', CURRENT_DATE),
	(5, '라면', 2000, '밀가루', CURRENT_DATE)

select *
from T_MENU_12;

update T_MENU_12
set price = 8500
where menu_name = '베트남쌀국수'

delete from T_MENU_12
where menu_name = '라면'

SELECT *
FROM T_MENU_12;

------------------
3:15 ~


시퀀스
순차적으로 값을 사용하는 번호표 같은 기능

순차적으로 데이터를 표현하기 위해서 사용하는 숫자값
PK용으로 많이 사용

create sequence 시퀀스명
increment by 1 --증가할 값
start with 1 -- 시작값
minvalue 1 -- 최소값
maxvalue 10 -- 최대값
cycle | no cycle  -- 순환여부 default:no cycle
cache 20 --메모리에 저장해두는 개수 default 1
;
시퀀스 삭제
drop sequence 시퀀스 명;

--pk설정 / pk 활용








create table SEQ_TEST
(
	no numeric(6) primary key,
	name varchar(32)
)











insert into SEQ_TEST values (1, 'name1')
insert into SEQ_TEST values (2, 'name1')
-- insert into SEQ_TEST values (4, 'name3')

1) 서브쿼리로 no 순번 자동값 계산(count)

select count(*) from SEQ_TEST;
select count(*)+1 from SEQ_TEST

데이터 관리 기준
삭제(탈퇴) 어떻게 관리할 것인가?
1) delete 데이터 행 삭제
2) 삭제된 것처럼 데이터(상태값)로 관리 (true/false, y/n, 1/2/3)
-=----------------
2) 서브쿼리로 no 순번 자동값 계산 (MAX)
select MAX(no) from SEQ_TEST
select coalesce(max(no), 0) + 1 from seq_test -- 값이 없을 때 초기값 적용 null일 때 수행

select * from seq_test;
delete from seq_test where no = 2;

insert into seq_test
values 
		(3, 'name3'),
		(4, 'name4')

3) 시퀀스로 활용
select *
from SEQ_TEST


create sequence SEQ_SEQ_TESK_PK -- 시퀀스_테이블명_PK
increment by 1
start with 5

select nextval('SEQ_SEQ_TESK_PK'); -- 다음 나오는 시퀀스 숫자 호출(뽑는 순간 진행 ~ 계속 다음 번호)

insert into seq_test values (nextval('SEQ_SEQ_TESK_PK'), 'name5')
insert into seq_test values (nextval('SEQ_SEQ_TESK_PK'), 'name6')
insert into seq_test values (nextval('SEQ_SEQ_TESK_PK'), 'name7')

PK 시퀀스 -> 'PD' || nextval('SEQ_SEQ_TESK_PK')
			'ITM' || nextval('SEQ_SEQ_TESK_PK')


---------------------------
postgreSQL 자동 증가 컬럼
IDENTITY <-- 표준 권장 방식
SERIAL

CREATE TABLE auto_test
(
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY, -- 자동 증가하는 pk 설정
    name VARCHAR(32)
);

insert into auto_test (name) values ('name1');
insert into auto_test (name) values ('name2');
insert into auto_test (name) values ('name3');
insert into auto_test (name) values ('name4');

select * from auto_test

insert into auto_test values(6, 'name6'); -- 안 됨 값을 직접 입력해줄 수 없음 


----------------
create sequence seq_01
start with 1
increment by 1
minvalue 1
maxvalue 5
no cycle;

select nextval('seq_01');

create sequence seq_02
start with 1
increment by 1
minvalue 1
maxvalue 5
cycle;


select nextval('seq_02');

CREATE SEQUENCE my_seq  -- 번호발급기를 만드는 명령
START WITH 10
INCREMENT BY 2
MINVALUE 10
MAXVALUE 20
NO CYCLE;

SELECT nextval('my_seq'); -- 실제로 번호를 발급받는 명령

CREATE TABLE seq_practice
(
    id INTEGER PRIMARY KEY,
    name VARCHAR(32)
);

select *
from seq_practice


INSERT INTO seq_practice
VALUES
    (nextval('my_seq'), '김철수'),
    (nextval('my_seq'), '이영희');

DROP SEQUENCE my_seq;

CREATE SEQUENCE my_seq
START WITH 10
INCREMENT BY 2
MINVALUE 10
MAXVALUE 20
NO CYCLE;

DROP SEQUENCE my_seq;

CREATE SEQUENCE my_seq
START WITH 10
INCREMENT BY 2
MINVALUE 10
MAXVALUE 20
NO CYCLE;

INSERT INTO seq_practice
VALUES
    (nextval('my_seq'), '김철수'),
    (nextval('my_seq'), '이영희');

SELECT *
FROM seq_practice;

-- 1. 테이블 생성
CREATE TABLE seq_practice
(
    id INTEGER PRIMARY KEY,
    name VARCHAR(32)
);

-- 2. 시퀀스 생성
CREATE SEQUENCE my_seq
START WITH 10
INCREMENT BY 2;

-- 3. 데이터 추가
INSERT INTO seq_practice
VALUES
    (nextval('my_seq'), '김철수'),
    (nextval('my_seq'), '이영희');

-- 4. 데이터 조회
SELECT *
FROM seq_practice;