문제 1
select *
from dept
order by deptno, dname, loc desc;

문제2
select 
	name || ' (' || id || ')' AS "교수정보",
	position AS "POSITTION",
	TO_CHAR(hiredate, 'YY/MM/DD') AS "입사일자",
	email AS "이메일"
from professor
order by profno;

