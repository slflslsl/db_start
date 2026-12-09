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

SELECT
    deptno AS "부서",
    AVG(sal) AS "평균 급여" -- 4 마지막으로 모은 부서들의 부서별 평균 급여 계산함
FROM emp
WHERE sal >= 1500 -- 1 직원이 1500 이상인 직원 모으기 ( 급여가 1500 미만인 직원은 제외)
GROUP BY deptno -- 2 모은 직원들을 부서별로 그룹화
HAVING AVG(sal) >= 2500; -- 3 부서 별로 봤을 때 평균 급여가 2500 이상인 부서


--emp 전체 sal 급여 평균

select
	avg(sal) AS "급여 평균"
from emp


--emp 30번부서사람들 평균급여
select *
from emp

select
	deptno AS "부서번호",
	trunc(avg(sal)) AS "평균급여"
from emp
where deptno = 30
GROUP BY deptno;

--emp 각부서별 평균 급여
select
	deptno, avg(sal)
from emp
group by deptno;

--emp 각부서별 인원과 평균 급여
select
	deptno,
	count(*) 인원수,
	avg(sal) 평균급여
from emp
group by deptno;

--emp 각 직업별 평균 급여
select
	job, avg(sal)
from emp
group by job;


--emp 각 직업별 가장 높은 급여 얼마?
select
	job, max(sal)
from emp
group by job;


--emp 각 부서별 가장 높은 급여 얼마?
select
	deptno, max(sal)
from emp
group by deptno

-- -------------------------- 걍 문제 아닌 예시
SELECT
    deptno,
    COUNT(*) AS 인원수,
    AVG(sal) AS 평균급여
FROM emp
GROUP BY deptno;

-- --------------------------------------------
-- 다시 다른 문제

1. student 테이블을 참고해서 진행하세요.
학생들의 이름과 주민번호, 생일 그리고  jumin, birthday 참고해서 
태어난 날짜별로 분기를 표시하는 쿼리를 작성하세요.
태어난 월에 따라서 각 분기로 표시
1~3 1분기
4~6 2분기
7~9 3분기
10~12 4분기
select *
from student

select
	name AS "NAME",
	jumin AS "JUMIN",
	to_char(birthday, 'YY/MM/DD') AS "BIRTHDAY",
		case
			when extract(month from birthday) between 1 and 3 then '1분기'
			when extract(month from birthday) between 4 and 6 then '2분기'
			when extract(month from birthday) between 7 and 9 then '3분기'
			else '4분기'
		end AS "분기"
from student

SELECT
    name AS "NAME",
    jumin AS "JUMIN",
    to_char(birthday, 'YY/MM/DD') AS "BIRTHDAY",
    CEIL(EXTRACT(MONTH FROM birthday) / 3.0) || '분기' AS "분기"
FROM student;



2.
emp 테이블을 조회하여 empno , ename , sal , LEVEL(급여등급)을 출력하세요.
단 급여등급은 sal 을 기준으로
1 - 1000 이면 Level 1,
1001 - 2000 이면 Level 2,
2001 - 3000 이면 Level 3,
3001 - 4000 이면 Level 4 ,
4001 보다 많으면 Level 5 로 출력하세요.
select *
from emp

SELECT
    empno AS "EMPNO",
    ename AS "ENAME",
    sal AS "SAL",
    CASE
        WHEN sal BETWEEN 1 AND 1000 THEN 'Level 1'
        WHEN sal BETWEEN 1001 AND 2000 THEN 'Level 2' 
        WHEN sal BETWEEN 2001 AND 3000 THEN 'Level 3'
        WHEN sal BETWEEN 3001 AND 4000 THEN 'Level 4'
        ELSE 'Level 5'
    END AS "급여등급"
FROM emp;

기타 복수행 함수

-- emp 부서와 직업별 평균 급여와 사원수
select 
	deptno, job, avg(sal), count(*)
from emp
group by deptno, job;

--emp 부서별 평균 급여와 사원수
select 
	deptno, avg(sal), count(*)
from emp
group by deptno, job

--emp 전체 평균 급여와 사원수
select
	avg(sal), count(*)
from emp;

-- ------------------------------------------------ 위 3개 결과를 하나로
-- emp 부서와 직업별 평균 급여와 사원수
select 
	deptno, job, avg(sal) 평균급여, count(*) 사원수
from emp
group by deptno, job
union all
--emp 부서별 평균 급여와 사원수
select 
	deptno, null, avg(sal), count(*)
from emp
group by deptno, job
union all
--emp 전체 평균 급여와 사원수
select
	null, null, avg(sal), count(*)
from emp
order by deptno, job;
-- order by 1, 2;

-- 위 같은 개고생 안 하게 해주는 함수

group by ROLLUP
-- 
select deptno, job, avg(sal) 평균급여, count(*) 사원수
from emp
group by ROLLUP(deptno, job);
-- group by rollup(1, 2);

group by ROLLUP(job, deptno, empno)
group by ROLLUP job, deptno  두개 돌고
group by job (하나 돌고)
() 전체로 돌고

select deptno, job, avg(sal) 평균급여, count(*) 사원수
from emp
group by cube(deptno, job)
order by 1,2;

roll up
1 deptno, job
2 deptno
3 ()

cube
1 deptno, job
2 deptno
3         job -- 균형있게

/********************/
순위 RANK() OVER (order by 정렬기준)
그룹 단위 그룹 내 순위 RANK() OVER (partition by order by 정렬기준)

DENSE_RANK()

select
	ename,
	sal
from emp
order by sal desc;

SELECT
    ename,
    sal,
    RANK() OVER (ORDER BY sal DESC) AS "RANK", 
    DENSE_RANK() OVER (ORDER BY sal) AS "DENSE_RANK"
FROM emp;


SELECT
    deptno,
    job,
    AVG(sal) AS 평균급여,
    COUNT(*) AS 사원수
FROM emp
GROUP BY deptno, job
ORDER BY deptno, job;

SELECT
    deptno,
    job,
    AVG(sal) AS 평균급여,
    COUNT(*) AS 사원수
FROM emp
GROUP BY ROLLUP(deptno, job)
ORDER BY deptno, job;

SELECT
    deptno,
    job,
    AVG(sal) AS 평균급여,
    COUNT(*) AS 사원수
FROM emp
GROUP BY CUBE(deptno, job)
ORDER BY deptno, job;

/*emp2 테이블을 기준으로 아래 정보를 출력
사원들 중에 70년대 생이면서 지역번호를 기준으로 서울(02), 경기도(031)에 거주하는
사원들의 정보를 아래와 같이 출력하시오.
사번, 이름, 생년월일, 취미, 급여(pay), 성과급(급여의 150%)
, 직원분류(단, 가족과 같은 직원이라서 family로 표기)  [※뒤쪽 문구를 family 로 변경]
,전화번호, 급여수준
(단, 급여수준은 아래와 같이 분류)
3500만 1원 ~ 4500만 : '하'
4500만 1원 ~ 6천만 : '중"
6000만 1원 이상 : '상'
그 외... : '화이팅'
*/
select *
from emp2

SELECT
	empno AS "사번",
	name AS "이름",
	to_char(birthday, 'YY/MM/DD') AS "생년월일",
	hobby AS "취미",
	pay AS "급여",
	ROUND(pay * 1.5) AS "성과급",
	CASE
		WHEN STRPOS(emp_type, ' ') > 0
			THEN SUBSTR(emp_type, 1, STRPOS(emp_type, ' ') - 1) || ' family'
		ELSE emp_type
	END AS "직원 분류",
	tel AS "TEL",
	CASE
		WHEN pay > 35000000 AND pay <= 45000000 THEN '하'
		WHEN pay > 45000000 AND pay <= 60000000 THEN '중'
		WHEN pay > 60000000 THEN '상'
		ELSE '화이팅'
	END AS "급여수준"
FROM emp2
WHERE EXTRACT('year' FROM birthday) BETWEEN 1970 AND 1979
  AND SUBSTR(tel, 1, STRPOS(tel, ')') - 1) IN ('02', '031');


