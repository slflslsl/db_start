-- select 컬럼 from 테이블;

조건 WHERE 절
필터링 기능.

-- ----------------
SELECT ...
FROM ...
WHERE ...
-- 순서를 맞춰야 됨
-- ----------------

select * from emp;

select * from emp where empno = 7369;

select *
from emp
where sal > 2500; -- sal 값이 2500보다 큰 경우만 모아서 보여주겠다

select ename
from emp
where sal > 2500; -- sal 값이 2500보다 큰 경우만 모아서 보여주겠다

select *
from emp
where job = 'SALESMAN'; -- 문자열은 따옴표 붙여줘야 인식함

-- 부서번호가 10번인 사원들의 정보를 조회해라
select *
from emp
where deptno = 10;

-- 부서 번호가 10번이 아닌 사원 정보
-- 10번 부서 아닌 다른 부서 사람들의 정보
select *
from emp
-- where deptno != 10;
where deptno <> 10;

-- AND OR
select *
from student
where weight >= 55; -- 몸무게 55 이상

-- 몸무게 55kg ~ 70kg
select * -- 열 뭐를 선택할 거냐 *은 열 전체 다
from student
where weight >= 55 AND weight <= 70; 

select * -- 열 뭐를 선택할 거냐 *은 열 전체 다
from student
where weight BETWEEN 55 AND 70; -- 55<대상<=70
--where weight >= 55 AND weight <= 70;

-- studet 학생 테이블 1~3학년만 조회 (1,2,3,4)
select *
from student
-- where grade >= 1 AND grade <= 3;
-- where grade BETWEEN 1 AND 3;
-- where grade = 1 OR grade = 2 OR grade = 3;
-- where grade <> 4;
-- where grade != 4;
-- where grade IN (1,2,3);

--NOT
-- 2학년 4학년만 조회
select *
from student
-- where grade IN (2,4);
-- -- where grade = 2 OR grade = 4;
-- where grade != 1 AND grade <> 3;
where grade NOT IN (1,3);

-- 패턴 검색
LIKE 패턴검색(문자)
	% : 0~n개 몇개든 가능
	_: 해당 위치에 한개

select *
from emp
-- where ename LIKE '%M%' -- 123M123 M123 123M
-- where ename Like 'M%';
-- where ename LIKE '%M';
where ename LIKE '__M%'  --JAMES

--null : 데이터가 없다, 비어있다.
select * from emp;

select *
from emp
-- where comm is null;
where comm is not null;

-- 날짜 비교
미래일수록 큰 값이고 
과거일수록 작은 값임

1201 과거 작음
1202 미래 큼

select *
from emp
where hiredate = '81/02/20';

select *
from emp
where hiredate <= '1981-04-05';

/*****************/
정렬
기본 조회는 정렬(순서)이 보장되지 않는다
order by ========== 정렬 용도
order by 정렬기준컬럼 [ASC(오름차순) | DESC(내림차순)]

select *
from emp;

SELECT ...
FROM ...
WHERE ...
ORDER BY ...

SELECT ...
FROM ...
ORDER BY ...

select *
from student
order by name ASC; -- 오름차순이 기본값이라 그냥 order by name; 이라고만 해도 됨

select *
from student
order by name DESC;

-- 학년 내림차순 정렬을 하되 학생들의 이름과 학년만 조회하자
select name, grade
from student
order by grade desc;

-- 1,2,3 학년 학생들만 조회를 할 건데 학생들만 이름, 학년, 키 정보만 조회할 거야 근데 키 내림차순으로 조회할 거야.
select name, grade, height
from student
where grade IN (1,2,3)
order by height desc;

select name, grade, height
from student
order by height, grade;

select name, grade, height
from student
order by grade desc, height;

select *
from student -- date 날짜도 정렬 가능함. 오름차순 = 작은값 -> 큰값 /  과거 -> 미래    날짜 내림차순 미래 -> 과거
order by birthday ASC;

--NULL 정렬
select *
from emp
-- order by comm;
order by comm desc;

select *
from emp
-- order by comm;
-- order by comm desc;
order by comm NULLS FIRST;

select *
from emp
where comm is not null
order by comm desc;


