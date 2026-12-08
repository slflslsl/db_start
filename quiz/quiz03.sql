--1.
--Student 테이블에서 모든 학생들의 이름과 태어난 생일 년도, 생일 월, 생일 일 을 구분해서 출력하세요.
select *
from student

select
	name AS 이름,
	TO_CHAR(birthday, 'YY') AS 년도,
	TO_CHAR(birthday, 'MM') AS 월,
	TO_CHAR(birthday, 'DD') AS 일
from student

--2.
--Student 테이블의 tel 컬럼을 사용하여 1 전공번호(deptno1)가 201번인
--학생의 이름과 전화번호, ‘)‘ 가 나오는 위치를 출력하세요.
select
	name AS "NAME",
	tel AS "TEL",
	STRPOS(tel, ')') AS "괄호위치"
from student
WHERE deptno1 = 201;


--3.
--Student 테이블에서 1 전공이 101번인 학생들의 tel 컬럼을 조회하여
-- 3 이 첫 번째로 나오는 위치를 이름과 전화번호와 함께 출력하세요.
select
	name As "NAME",
	tel AS "TELL",
	STRPOS(tel, '3') AS "첫3위치"
from student
WHERE deptno1 = 101;

--4.
Student 테이블을 참조해서 아래 화면과 같이 1 전공이(deptno1 컬럼) 201번인 학생의 이름과 전화번호와 지역번호를 출력하세요.
단 지역번호는 숫자만 나와야 합니다.
select
	name AS "NAME",
	tel AS "TEL",
	SUBSTR(tel, 1, STRPOS(tel, ')') - 1) AS "지역번호"
from student
WHERE deptno1 = 201;

학생 student
교수 professor

--1. 학생들 중에 키가 160~175인 학생들의 학번/이름/아이디 와
-- 교수들 중에 101/102/103/201 학과에 속하면서 보너스를 받지 않는 교수들의
-- 교수번호/이름/아이디 를 모두 취합해서 한번에 보여주시오.

select
	studno "번호",
	name "이름",
	id "아이디"
from student
where height BETWEEN 160 AND 175

union all

select
	profno "번호",
	name "이름",
	id "아이디"
from professor
where deptno IN (101, 102, 103, 201) AND bonus IS NULL;

select *
from student

--2.학생들의 이름, 아이디, 주민번호를 아래와 같은 형태로 정리해서 보여주시오.

select
	'이름:' || name AS 이름,
	'아이디:' || id AS 아이디,
	'주민번호:' || substr(jumin, 1, 6) || '-' || substr(jumin, 7, 7) AS 주민번호
from student

--1.
emp 테이블에서 20 번 부서에 소속된 직원들의 이름과 3-4 번째
글자만 '-' 으로 변경해서 출력하세요 .

select
	ename AS "ENAME",
	replace(ename, SUBSTR(ename, 3, 2), '--') AS "REPLACE"
from emp
WHERE deptno = 20;

select *
from emp;

--2.
Student 테이블에서 1전공(deptno1)이 101 번인 학생들의 이름과
주민등록번호를 출력하되 주민등록번호의 뒤 7자리는 ‘-’ 과 '/' 로 표시되게
출력하세요.

select
	name AS "NAME",
	substr(jumin, 1, 6) || '-/-/-/-' AS "주민뒷자리숨김"
from student
where deptno1 = 101;

--3,
Student 테이블에서 아래 그림과 같이 
1 전공이 102 번인 학생들의 이름과 전화번호, 전화번호에서 국번 부분만 ‘*’ 처리하여 출력하세요.
단 모든 국번은 3자리로 간주합니다.

++Option
응용) 가운데 자리 숫자의 자리수에 맞춰서 *로 바꾸기
  3자리 -> ***
  4자리 -> ****
  
 select 
 	name AS "NAME",
	tel AS "TEL",
	replace(tel, substr(tel, 5, 3), '***') AS "REPLACE"
 from student
 where deptno1 = 102;

SELECT
    name AS "NAME",
    tel AS "TEL",
    SUBSTR(tel, 1, STRPOS(tel, ')'))
    || REPEAT('*', STRPOS(tel, '-') - STRPOS(tel, ')') - 1)
    || SUBSTR(tel, STRPOS(tel, '-')) AS "REPLACE"
FROM student
WHERE deptno1 = 102;

 select *
 from student

--4.
Student 테이블에서 아래와 같이 deptno1 이
101 번인 학과 학생들의 이름과 전화번호와 전화번호에서
지역번호와 국번을 제외한 나머지 번호(끝 4자리 번호)를 * 로 표시해서 출력하세요.

--4.
Student 테이블에서 아래와 같이 deptno1 이
101 번인 학과 학생들의 이름과 전화번호와 전화번호에서
지역번호와 국번을 제외한 나머지 번호(끝 4자리 번호)를 * 로 표시해서 출력하세요.

select
	name AS "NAME",
	tel AS "TEL",
	LEFT(tel, LENGTH(tel) - 4) || '****' AS "REPLACE"
from student
where deptno1 = 101;

select *
from student

1.
Professor 테이블에서 201번 학과 교수들의 
이름과
급여, 
bonus , 
총 연봉을
아래와 같이 출력하세요. 
단 총 연봉은 (pay*12+bonus) 로 계산하고
bonus 가 없는 교수는 0으로 계산하세요.

SELECT
    profno AS "PROFNO",
    name AS "NAME",
    pay AS "PAY",
    bonus AS "BONUS",
	to_char(
    CASE
        WHEN bonus IS NULL THEN pay * 12
        ELSE pay * 12 + bonus
    END, 'FM999,999'
	) AS "TOTAL"
FROM professor
WHERE deptno = 201;

select *
from professor

2.
아래 화면과 같이 
emp 테이블에서 deptno 가 30 번인 사원들을 조회하여
comm 값이 있을 경우 'Exist' 을 출력하고 comm 값이 null 일 경우 'NULL' 을 출력하세요.

select
	empno AS "EMPNO",
	ename AS "ENAME",
	round(comm, 0) AS "COMM",
	case
		when comm is null then 'NULL'
		else 'Exist'
	end
	AS "NVL2"
from emp
where deptno = 30;

select *
from emp;