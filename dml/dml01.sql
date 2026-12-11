DML 테이블 내부의 데이터 조작

데이터(행단위) -> 컬럼값

저장 insert
수정 update
삭제 delete
병합 merge

insert into 테이블명(컬럼명, 컬럼명, ...)
values (데이터값, 데이터값, 데이터값 ...)

전체 컬럼에 데이터 저장하는 경우, 컬럼 순서에 맞춰서 저장하는 경우 -> 컬럼명 생략 가능
컬럼 개수가 맞지 않으면 컬럼 순서대로 앞에서부터 저장, 나머지는 기본값
우리가 FM대로 한다면 컬럼값은 무조건 맞춰주는 게 좋다.

insert into 테이블명(컬럼명, 컬럼명, ...)
values (데이터값, 데이터값, 데이터값 ...)

select * from new_table1;

insert into new_table1(no, name, birth)
values (1, 'name1', current_date);

insert into new_table1(no, name, birth) --컬럼 값 순서가 같아야하고 컬럼 타입이 같아야함 (혹시라도 잘못 넣었는데 운 없어서 형이 같으면 저장될 수도 있으니 주의)
values (2, 'name2', current_date);

insert into new_table1(no, name, birth) --컬럼 값 순서가 같아야하고 컬럼 타입이 같아야함 (혹시라도 잘못 넣었는데 운 없어서 형이 같으면 저장될 수도 있으니 주의)
values (3, 'name3', '2020-02-25'); --to_date() ::date 날짜 자동 타입 변환을 자동으로 해주기도 함

insert into new_table1
values (4, 'name4', current_date);

insert into new_table1
values (5, 'name5'); --명시되지 않았으면 null로 들어감 포스트그레SQL은

insert into new_table1
values (6, 'name6', null); -- 원래는 이럴 거면 null로 자리 채워야 됨

---------여러 데이터를 한번에 저장
insert into new_table1 
values
	(7, 'name7', null),
	(8, 'name8', current_date),
	(9, 'name9', '2021-12-31');
---------------------------------------
데이터 복사

다른 테이블에 있는 데이터를 조회해서 데이터를 복사하는 과정

select * from new_table1;
select * from new_table2;

insert into new_table2(no, name, birth) --5개 컬럼 존재 3개 컬럼 복사, 나머지 2개는 기본값(default)
select no, name, birth from new_table1;

insert into new_table2(no, name, birth) 
select no, name, birth from new_table1
where no <5;

insert into new_table2(no, name, birth)
select 10, 'name10', current_date;

-------------------------------------------------------------------------
데이터 수정 update

update 테이블명
set 컬럼명 = 값,
	컬럼명 = 값,
	컬럼명 = 값,
	컬럼명 = 값,
where 조건;

--dept2 복사 -> dept3
select * from dept3;

Seoul Branch Office -> Incheon Branch Office

update dept3
set area = 'Incheon Branch Office' -- 바꿀 이름
--select * from dept3 --바꾸기 전에 제발 확인하고 바꾸자
where area = 'Seoul Branch Office' -- 원래 이름 (기능의 범위 지정) 지정 안 하면 다 바뀜 

Sales1 Team -> Sales First Team

update dept3 
set dname = 'Sales First Team'
where dcode = '1008';
-- select * from dept3
-- where dname = 'Sales1 Team';
select * from dept3
-- delete update 처리 -> 타겟을 명확하게 지정하고 진행 -> 식별자|ㅣ기본키|PK역할 컬럼을 기준으로 처리
-- 조건을 실수로 누락하면 전체 데이터가 다 적용됨 주의!!!


--테이블 복사
create table professor2
AS
select * from professor;

select * from professor2;

> bonus 를 받는 교수들의 보너스 금액을 + 100 (100원 인상)

update professor2
-- set bonus = 200
set bonus = bonus + 100
where bonus is not null;

select * from professor2;

바꾸기 전 확인
select *
from professor2
where bonus is not null;

교수번호 1001인 사람에게 bonus 10만원을 더 인상하자
update professor2
set bonus = bonus + 10
-- select * from professor2;
where profno = 1001;

-----------
TCL
transaction

우리가 수행하는 쿼리의 한 단위

begin 트랜잭션 시작
commit 확정
rollback 취소(되돌리기)

계좌송금
A - 100만  
B + 100만 
쿼리를 두개 다 적어야 된다.
둘 다 만족시켜야 처리가 된다.
그 과정을 합쳐서 트랜잭션이라고 한다.

이 과정이 세트로 발생해야 되는데 그래서 하나로 묶어서 트랜잭션이라고 한다.
결제 결제정보 -> 
상품 결제완료 -> 
배송 배송지정준비

문제가 생기면 롤백, 문제가 없으면 커밋

pgAdmin 툴로 접근해서 sql 쿼리를 실행하고 있는데 기본값 Auto commit(우리가 실행하는 게 전부 다 실행하게 돼서 저장이 되는 거다)
우리가 begin으로 하면 확정이 바로 안 된다. 보고 할 수 있다.

begin -> commit
begin -> rollback

1) rollback

select * from new_table2;

begin; -- 이 한줄을 실행하고 그 다음에 실행
insert into new_table2 (no, name, birth) values(12, 'name11', current_date);
select * from new_table2;
commit;
rollback; 

3) DDL 테이블 생성,수정,삭제
begin;
drop table new_table2;  -- drop table rollback은 포스트그레SQL이 제공하는 거라 다른 DB는 제공 안 해줄 수 있음 드랍하면 인생 끝날 수 있음
rollback;
select * from new_table2;

원자성 = 제일 작은 거라 쪼갤 수 없다
그러니 트랜잭션으로 다 묶자

------------------------
데이터 삭제
delete

delete from 테이블명
where 조건; -- 내가 조건을 빼먹으면 그 안에 있는 데이터가 다 날라간다

select *
from dept3;


select *

delete 
from dept3
where dcode = '0001';

begin;
select *
-- delete
from dept3
where dcode = '1003';
rollback;

--삭제
truncate vs delete
delete : DML where 조건 적용후 삭제 가능   특정 행만 삭제       상대적으로 느림 (그래도 빠름)
truncate : DDL 전체 포맷 삭제             전체 초기화          빠름

* 트랜잭션 적용시 rollback 가능 ( 오라클 DB의 경우 truncate 적용시 바로 적용 돼버려서 주의해야 된다.)
