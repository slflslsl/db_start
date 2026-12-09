------------------
복수행(다중행) 함수 (집계처리)

select *
from emp;

select count(*)   --행이 12개임
from emp;

 count(대상) 대상에 따라서 개수를 계산함 (NULL 제외)
 						* 전체    , 기본키(primary key, PK - 중복X 유니크값, NULL이 아닌 값이 존재)

select 
	count(empno), -- 12
	count(ename), -- 12
	count(empno), -- 12
	count(mgr), -- null을 안 세서 11
	count(comm) -- null을 안 세서 4
from emp;

select
	count(*) --전부 셀게
from emp --emp에서
where comm is not null; -- comm 열에서 null이 아닌 것을 찾겠다

select
	count(*) -- 전부 셀게
from emp --emp에서
where comm is null; -- comm 열에서 null인 것을 찾겠다

select count(*) -- 전부 셀게
from student -- student에서
where grade = 4; -- 4학년인 학생은 몇명이야?

-- ------------------------------------------------------------------
수치 집계
SUM / AVG / MAX / MIN / STDDEV / VARIANCE

-- 총직원의 수, 전체급여 합계, 전체 성과금(comm) 합계
select 
	count(*), sum(sal), sum(comm)
from emp;

-- 10, 20부서에 다니는 사람들만, 총직원수, 전체급여 합계
select count(*), sum(sal), '1020부서' --리터럴값
from emp
where deptno in (10, 20);

select
	count(height),
	count(studno),
	sum(height),
	avg(height),
	max(height),
	min(height),
	stddev(height), -- 표준편차
	variance(height), -- 분산
	AVG(weight)
from student

/*------------------*/
그룹화 group by

입력 순서
select ...
from ...
where ...
group by 컬럼대상을 지정(지정된 컬럼으로 그룹 지어서 계산)
				* 그냥 쓰면 count를 COMM열 같은 거에 사용 못하지만 GROUP BY에 지정한 컬럼은 SELECT 조회로 사용이 가능하다
HAVING -- 얜 얜 GROUP BY랑 세트라 GROUP BY 없이 나오는 경우가 없음		
order by ...

--학생들 학년별 평균키 
select '1학년', AVG(height) -- 평균(키)
from student --학생인
where grade = 1 -- 1학년의
union ALL
select '2학년', AVG(height) -- 평균(키)
from student --학생인
where grade = 2 -- 2학년의
union ALL
select '3학년', AVG(height) -- 평균(키)
from student --학생인
where grade = 3 -- 3학년의
union ALL
select '4학년', AVG(height) -- 평균(키)
from student --학생인
where grade = 4; -- 4학년의

select grade AS "학년", AVG(height) AS "키", count(*), AVG(weight) -- 키의 평균을 구한다
from student
group by grade --grade(학년)가 같은 것들끼리 모아서
order by grade; -- 학년(grade) 순서 안 이쁘니까 정렬

select
	studno, count(*)
from student
group by studno; -- 같은 게 없으면 다 하나로 묶음 ex) count = 1

-- 1,2,3학년만 학년별 평균키    학년 기준 내림차순 정렬

select grade AS "학년", AVG(height) AS "평균키"
from student
where grade in (1,2,3)
group by grade
order by grade desc; -- 어지간하면 숫자말고 컬럼명으로 정렬 ㄱ


emp
1) 급여가 2000 이상인 직원들을 대상으로 부서별 평균 급여를 계산하라.
2) 각 부서 중 평균급여가 2000 이상인 부서의 부서별 평균 급여를 계산하라.

1) 풀이순서 
select *
from emp
where sal >= 2000;

select
	deptno, avg(sal)
from emp
where sal >= 2000
group by deptno;

2)
select
	deptno, avg(sal) AS "grup by의 집계 결과"
from emp
group by deptno
having avg(sal) >= 2000; -- group by의 집계 결과를 보려는 거라면 조건 HAVING절에서 가능하다.

student
학생의 학년별 평균 몸무게를 구할 건데
평균 몸무게가 65키로 이상인 사람만 구해라.

select 
	grade, avg(weight)
from student
-- where weight >= 65
group by grade
having avg(weight) >= 65; -- ************* group by를 쓸 땐 where 대신 where 용도로 having by를 쓴다

student
4학년을 제외하고 
학생 학년별 평균 몸무게를 구할 건데
평균 몸무게의 경우에는,
65키로 이상인 사람만
학년별로, 오름차순으로 정렬해라.

select 
	grade, avg(weight)
from student
where grade <> 4
group by grade
having avg(weight) >= 65 -- ************* group by를 쓰고 평균(avg) 등등을 구할 땐 where 대신 where 용도로 having by를 쓴다
order by grade;

select
	deptno, avg(sal)
from emp
group by deptno;

select job, avg(sal)
from emp
group by job;

select deptno, job, avg(sal)
from emp
group by deptno, job; --  부서별로 나눈 걸 확인 가능

select deptno, job, avg(sal)
from emp
group by deptno, job --  부서별로 나눈 걸 확인 가능
order by job, deptno desc;