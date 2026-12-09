join 조인

-> join 기준 -> 해당 기준을 연결하여 여러 테이블 데이터를 합쳐서 조회

select *
-- from emp, dept
from emp E, dept D
-- where --join 기준 조건
where
	E.deptno = D.deptno;

select E.empno, E.ename, E.sal, D.deptno, D.dname, D.loc
from emp E, dept D
where
	E.deptno = D.deptno;

select E.empno, E.ename, E.sal, D.deptno, D.dname, D.loc
from emp E INNER JOIN dept D
ON E.deptno = D.deptno;

-- emp dept 조인 + 부서번호가 20, 30번 부서만 조회
select E.empno, E.ename, E.sal, D.deptno, D.dname, D.loc
from emp E, dept D
where
	E.deptno = D.deptno -- 조인 때문에 걸려있는 조건
AND E.deptno IN (20, 30); -- 추가적으로 걸어주는 조건 (AND 박고 하면 됨)

select E.empno, E.ename, E.sal, D.deptno, D.dname, D.loc
from emp E INNER JOIN dept D
ON E.deptno = D.deptno
where E.deptno IN (20, 30); -- 얜 where 아직 안 썼으니 그냥 WHERE 박고 하면 됨

-------------------------------------
select *
from emp e, dept
-- 조인 조건 없음 -> 카티션 곱
;
-- 조인 조건을 잘 쓰자 
----------------- 

select * from student;
select * from professor;

select s.name 학생명, p.name 교수명, s.studno, p.profno
from student s, professor p
where s.profno = p.profno;

select s.name 학생명, p.name 교수명, s.studno, p.profno
from student s INNER JOIN professor p
ON s.profno = p.profno;

/**** ---------------- ***********/
INNER JOIN   VS      OUTER JOIN

select s.name 학생명, p.name 교수명, s.studno, p.profno
from student s, professor p
where s.profno = p.profno;

select count(*)  --- 15개
from student s, professor p
where s.profno = p.profno;

select count(*) from student; -- 20명
select count(*) from professor; -- 16명

select * from student; -- 확인해보니 null이 5개 있어서 저기에 위에 15명 나온거임

-----
inner join -> 조인 기준에 따라서 합침 (profno와 같은가?) -> profno null이면 합침 불가 -> 제외
(*inner join시 null은 제외)

outer join -> 합치는 기준이 null인 데이터(행)도 그대로 보존해서 합친다는 게 차이점

select *
-- from student s left outer join professor p   -- 같 기준 A
-- from professor p left outer join student s   -- 같은 기준 B
-- from professor p right outer join student s  -- 같 기준 A
from student s right outer join professor p   -- 같은 기준 B
on s.profno = p.profno;


-- join의 결과 개수

select * from student; -- > 20명
select * from professor; --> 16명

--inner
select count(*) --> 15개
from student s, professor p -- -> 20명중 5개가 null
where s.profno = p.profno;

--outer
select count(*) --> 20개
from student s left outer join professor p 
on s.profno = p.profno;

-- 학생과 교수의 관계 N : 1의 관계 // 교수 하나당 학생 여러명 profno 1001인 교수를 지도교수로 둔 학생이 여러명일 수 있음 
select count(*) --> 22개
from professor p  left outer join student s
on s.profno = p.profno;
-- 교수는 16명인데 지도학생이 없는 null을 보존하고 조인 조건에 맞춰서 교수 데이터가 복제되면서 조인 

select * --> 22개
from professor p  left outer join student s
on s.profno = p.profno
order by p.profno;

-- 지도학생이 없는 교수의 수는?
select count(*)
-- select *
from professor p left outer join student s
on s.profno = p.profno
where s.studno is null
-- order by p.profno;

---------------------
full outer join : 양쪽 모두 유지하는 형태로 만드는 것
select *
from professor p full outer join student s
on s.profno = p.profno

-- 조인 join 2

select * from student;
select * from professor;
select * from department;

select s.name, s.deptno1, d.dname, d.build
from student s, department d
where s.deptno1 = d.deptno;

select *
from professor p, department d
where p.deptno = d.deptno;

-- 학생, 학생의 지도교수, 학생의 학과 정보
select *
from student s, professor p, department d
where s.profno = p.profno
 and s.deptno1 = d.deptno;

 select s.studno, s.name, p.profno, p.name, d.dname
from student s, professor p, department d
where s.profno = p.profno
 and s.deptno1 = d.deptno

 select s.studno, s.name, p.profno, p.name, d.dname
from student s, professor p, department d
where s.profno = p.profno
 and s.deptno1 = d.deptno

select s.studno, s.name, p.profno, p.name, d.dname
from student s inner join professor p
	on s.profno = p.profno
inner join department d
on s.deptno1 = d.deptno;

-- 학생이 101번 학과 다니는 학생
 select s.studno, s.name, p.profno, p.name, d.dname, s.deptno1
from student s, professor p, department d
where s.profno = p.profno
 and s.deptno1 = d.deptno
 and s.deptno1 = 101;

 ----------
집에서 조작해볼 것들
SELECT s.name, p.name -- 학생 이름과 교수 이름을 출력한다.
FROM student s --student 테이블을 가져오고 s라고 이름 붙인다
INNER JOIN professor p -- inner join 의미 : 다른 테이블과 일치하는 데이터끼리 연결
ON s.profno = p.profno; --  연결 기준이 필요해서 이걸 쓰는 거 ON // 학생 테이블의 교수번호와 교수 테이블의 교수번호가 같은 행끼리 연결하라는 뜻.

SELECT s.name, d.dname
FROM student s
INNER JOIN department d
ON s.deptno1 = d.deptno;

SELECT s.name, p.name, d.dname
FROM student s
INNER JOIN professor p 
ON s.profno = p.profno
INNER JOIN department d
ON s.deptno1 = d.deptno;