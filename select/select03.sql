

/*
집합 연산자

조회결과를 집합 연산

합집합
	UNION      ( 합치면서 중복 제거)
	UNION ALL   (중복을 제거하지 않고 전체를 다 합친다))

교집합 
	INTERSECT

차집합 
	EXCEPT
*/

* 제약 조건
1. 컬럼 개수 동일
2. 컬럼 데이터 타입 동일
3. 컬럼명은 상관 없음


-- 101번 학과 학생, 102번 학과 학생의 종합 정보 조회
-- deptno1 주전공 deptno2 부전공

select *
from student
where deptno1 IN (101, 102)


SELECT *
FROM student
WHERE deptno1 = 101

UNION

SELECT *
FROM student
WHERE deptno1 = 102;

-- 101번 학과 + 102학과에서는 170 넘는 학생만
select *
from student
where deptno1 = 101

union all

select *
from student
where deptno1 = 102 AND height > 170;

select *
from student
where deptno1 = 101 OR (deptno1 = 102 AND height > 170);

-- 101학과 다니는 학생
-- 101학과 재직 중인 교수

SELECT studno, name, deptno1
FROM student
WHERE deptno1 = 101

UNION ALL

SELECT profno, name, deptno
FROM professor
WHERE deptno = 101;


-- dd
SELECT studno AS 식별번호, name AS 이름, deptno1 AS 학과
FROM student
WHERE deptno1 = 101

UNION ALL

SELECT profno, name, deptno
FROM professor
WHERE deptno = 101

ORDER BY 이름;

SELECT studno AS 식별번호, name AS 이름, deptno1 AS 학과
FROM student
WHERE deptno1 = 101

UNION ALL

SELECT profno, name, deptno
FROM professor
WHERE deptno = 101

ORDER BY 2;

