create table 테이블명
(
   컬럼명 컬럼타입 기타속성/제약,
   컬럼명 컬럼타입 기타속성/제약,
   컬럼명 컬럼타입 기타속성/제약,
   컬럼명 컬럼타입 기타속성/제약,
   컬럼명 컬럼타입 기타속성/제약,
   컬럼명 컬럼타입 기타속성/제약,
   컬럼명 컬럼타입 기타속성/제약,
   컬럼명 컬럼타입 기타속성/제약
);


postgreSQL 주요 데이터 타입 (컬럼타입)
	정수 	:  smallint, integer(int), bigint
	실수 	:  numeric(전체자리, 소수자리), real, double precision 
	문자		:  char(n) 고정길이, varchar(n) 가변길이, text 길이 제한 없이 문자열
	날짜    	:  date 날짜, time 시간, timestamp 날짜 + 시간
	논리     :  boolean (true | false)
	기타     :  json, jsonb, uuid ...등 (vector)

	* varchar(8)  : 문자 글자수 8자리가 저장 된다고 보면 됨

create table new_table1    --테이블 설계 정의    테이블 스키마
(
    no numeric(3), --3자리 숫자
	name varchar(8),  --8자리 문자
	birth date       -- 날짜 
	
)

select * from new_table1;

create table new_table2(
	no integer,
	name varchar(16),
	birth date,
	created_at timestamp DEFAULT now(), -- 생성일시 기본값 현재시간
	is_active boolean DEFAULT true    --논리형 기본값 참
);

select * from new_table2;

--테이블 목록 확인
select *
from information_schema.tables;

select table_name
from information_schema.tables;

select table_name
from information_schema.tables
where table_schema = 'public';

select table_name
from information_schema.tables
where table_schema = 'public'
and table_name LIKE '%emp%';

--------------------------------------
테이블 복사

create table AS ....

select * from dept2;

> dept2 테이블을 복사해서 dpt3 테이블을 생성하자
> 1) 테이블의 구조와 데이터까지 통으로 복사하는 방법
create table dept3
AS
select * from dept2;

select * from dept3;


> 2) 테이블 구조의 일부와 데이터
create table dept4
AS
select dcode, dname from dept2;

select * from dept4;
--where dcode IN (1001, 1002, 1003) 이렇게 써놨다면 저 범위에 맞는 애들만 가져왔을 거임

> 3) 테이블 구조만, 데이터는 제외
create table dept5
AS
select * from dept2
where 1=2;  --데이터 조회 안 되게 일부러 거짓 조건을 설정해둔 거 

select * from dept5;

> 4) 구조만 복사 포스트그레SQL 전용 (더 확실하게 복사함)
create table dept6 (LIKE dept2 INCLUDING ALL); --including ALL = 설정까지 다 가져옴 프라이머리키 같은 것들

select * from dept6;
----------------------------------------------
테이블 변경 (수정) -- 사실 테이블 수정할 일이 가끔만 있음

테이블은 애초에 변경하려고 만드는 게 아니라 애초에 데이터를 모집,설계를 해서 변경 없이 계속 사용하기 위해서 만들어두는 것
애초에 잘 만들어야 되는거지 변형을 주면 신경써야 되는 부분이 많음 
애초에 만들 때 변경할 일이 없게 잘 만들어놔야 함 처음부터

select * from dept4;
> loc 컬럼 추가
alter table dept4
add column loc varchar(32);

> lv 커럶 추가 기본값 1
alter table dept4
add column lv integer default 1;

> 컬럼 이름 변경 loc -> area
alter table dept4
rename column loc to area;

> 컬럼 타입 변경   area varchar32 -> varchar50

alter table dept4
alter column area type varchar(50);

> 컬럼 기본값 변경(제약/속성)
alter table dept4      
alter column lv set default 2;    -- 이미 만들어둔 상태에서 바꾼 건 이미 바뀐 게 바뀌는 게 아니라 그 다음부터 누가 추가하면 그게 2로 바뀜 기본값이

> 컬럼 삭제 lv 컬럼 삭제

alter table dept4
drop column lv;

> 테이블 이름 변경
alter table dept4
rename to dept4_new;
select * from dept4_new;

>테이블 포맷(초기화)
TRUNC = 소수점 밑을 버림
그런 것처럼
trucate table 테이블명;

truncate table dept4_new;
select * from dept4_new;
>테이블 삭제
drop table 테이블명;
drop table dept4_new;

drop table if exists dept5;
select * from dept5;
select * from dept6;