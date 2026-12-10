서브쿼리 (sub-query)

select (쿼리 : 스칼라 서브쿼리)
from (쿼리 : 인라인 뷰)
where (쿼리 : 서브쿼리)
;

select * from emp;

-- 20번 부서 사람들만 조회
select * from emp
where deptno = 20;

-- 사번이 7844인 사원과 같은 부서 사람들을 조회

select * from emp
where deptno = 30;

select *
from emp
where deptno = (
select deptno
from emp
where empno = 7844

---------------------
select * from emp2;
select * from dept2;

포항 사무실에서 일하는 직원 목록을 조회하고 싶음

조인
select *
from emp2 e, dept2 d
where e.deptno = d.dcode
and d.area = 'Pohang Main Office';
서브쿼리

select *
from emp2
where deptno = (select dep
from dept2
where area = 'Pohang Main Office');

select dcode
from dept2
where area = 'Pohang Main Office';


select *
from emp2
where deptno in (select dcode
				from dept2
				where area = 'Pohang Main Office');

-- 포항 사무실에서 일하는 직원 목록 조회 + 0001번 부서를 제외하고
select *
from emp2
where deptno in (select dcode
				from dept2
				where area = 'Pohang Main Office')
and deptno <> '0001';

select *
from emp2
where deptno in (select dcode
				from dept2
				where area = 'Pohang Main Office'
				and deptno <> '0001');

select *
from emp2
where deptno in (select dcode
				from dept2
				where area = 'Pohang Main Office'
				and dcode = deptno);

SELECT *
FROM emp2
WHERE EXISTS (
    SELECT dcode
    FROM dept2
    WHERE area = 'Pohang Main Office'
    AND dcode = deptno
);

----------------
student

select * from student;

> 학번 9513 학생의 키보다 작은 학생들 조회

select height
from student
where studno = 9611;

select *
from student
where height < (select height
				from student
				where studno = 9611
)

> 2학년 중 제일 많이 나가는 몸무게보다,
전체 학생들 중 몸무게가 더 많이 나가는 학생 목록 조회

select *
from student
where weight > 제일 뚱뚱한 2학년 몸무게

select *
from student 
where grade = 2;

select MAX(weight)
from student
where grade = 2;

ANY
ALL

-- 학년별 가장 큰 몸무게
select grade, max(weight)
from student
group by grade;

select *
from student
where weight < ALL (
				select MAX(weight)
				from student
				group by grade);

select *
from student
where weight < ANY (
				select MAX(weight)
				from student
				group by grade);


비교군 < ANY (58 81 83 82)   < 83
비교군 < ALL (58 81 83 82)   < 58
비교군 > ANY (58 81 83 82)   > 58
비교군 > ALL (58 81 83 82)   > 83

서브쿼리 결과
>> 내부에 존재하는가 EXISTS
>> 단일행 비교 = < IN
>> 다중행 비교 IN, NOT IN, > ANY ALL
>>다중컬럼 비교 (컬럼수에 맞춰서) = in ....

-----------------------
각 학년별로 가장 큰 몸무게를 가진 학생들 조회

select *
from student
where (grade, weight) in (select grade, MAX(weight)  --(58 81 83 82)
				from student
				group by grade);

--------------
emp2 기준 전체 평균급여보다 많이 받는 직원들 조회
select *
from emp2
where pay > (select AVG(pay)
				from emp2);

select AVG(pay)
from emp2;

---------
emp2 특정 사람의 포지션의 평균급여
'AL Pacino' or 19960101

select position
from emp2;
where empno = 19960101;
-- where name = 'AL Pacino'

select AVG(pay)
from emp2
where position = (select position
					from emp2
					where empno = 19960101);

--emp2 기준, 각자 자기자신의 직급(position)의 평균급여보다 많이 받는 직원
select *
from emp2
where pay > select round(avg(pay))
			from emp2
			where position = 각자의 포지션;

select *
from emp2 A
where pay > (select round(avg(pay))
			from emp2 B
			where B.position = A.position)
			-- where position = 각자의 포지션;
-- emp2 기준    자신과 같은 고용형태(emp_type)의 평균급여보다 적게 받는 직원 목록 조회

select *
from emp2 A
where pay < (
	select AVG(pay)
	from emp2 B
	where B.emp_type = A.emp_type
);

select AVG(pay)
from emp2 B
where B.emp_type = 'Perment employee'
