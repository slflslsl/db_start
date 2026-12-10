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

select s.name 학생이름, s.deptno1 학생학과번호, d.dname 학생의학과명, p.name 교수명, p.deptno 교수의학과번호
from student s, department d, professor p
where s.deptno1 = d.deptno
and s.profno = p.profno;

select s.name, s.deptno1, p.name, p.deptno, d.dname
from student s, department d, professor p
where s.profno = p.profno
and p.deptno = d.deptno;

3) 학생명, 학생학과번호, 학생의학과명, 교수명, 교수학과번호, 교수의 학과명
SELECT
    s.name AS "학생명",
    s.deptno1 AS "학생학과번호",
    ds.dname AS "학생의학과명",
    p.name AS "교수명",
    p.deptno AS "교수학과번호",
    dp.dname AS "교수의 학과명"
FROM student s, professor p, department ds, department dp
WHERE s.profno = p.profno
AND s.deptno1 = ds.deptno
AND p.deptno = dp.deptno;

------------
조인
inner join
outer join

등가조인 = 조인 연결 조건이 같다
비등가조인 = 조인 연결 조건이 같은 게 아니라 다른 비교 조건으로 연결

select * from customer
select * from gift;

point 누적점수 -> gift g_start와 g_end 사이에 들어가는 기준으로 연결(사은품 수령)

select c.gname AS "고객 이름", g.gname AS "사은품"
from customer c, gift g
-- where c.point >= g.g_start AND c.point <= g.g_end;
where c.point between g.g_start and g.g_end;

self join
그냥 조인인데
table a, table b 조인
table A, table A 같은 테이블을 대상으로 조회 -> 셀프조인


-- mgr 컬럼 = 매니저 ( 내 직속 상사의 번호는 mgr 컬럼의 값인 번호로 조회하면 된다 )
select *
from emp;

select e1.empno, e1.ename, e1.mgr, e2.empno, e2.ename
from emp e1, emp e2 -- 자기 자신 N개를 불러옴 ex) emp, emp ##### null 상사가 없는 앤 제외됨 이너 조인이라서
where e1.mgr = e2.empno; -- mrg이랑 empno 연결

select e1.empno, e1.ename, e1.mgr, e2.empno, e2.ename
from emp e1 left outer join emp e2 -- 자기 자신 N개를 불러옴 ex) emp, emp #### 이건 아우터 조인이라 null인 상사가 없는 애도 출력됨
on e1.mgr = e2.empno; -- mrg이랑 empno 연결

select *
from emp2

select e1.empno, e1.name, e1.pempno, e2.empno, e2.name
from emp2 e1, emp2 e2
where e1.pempno = e2.empno
order by e1.empno, e1.name, e1.pempno, e2.empno, e2.name;

1.
student, score, hakjum 테이블을 활용하여 다음 정보를 출력하세요.
각 학생 별로 점수가 몇점이고 그 점수가 어떤 학점인지를 확인하고 싶습니다.

학번 이름 점수 학점 순으로 조회하세요.
select *
from student -- 학생
select *
from score -- 점수
select *
from hakjum -- 학점

select
	stu.studno AS "학번",
	stu.name AS "이름",
	sco.total AS "점수",
	hkj.grade AS "학점"
from student stu, score sco, hakjum hkj
where stu.studno = sco.studno
and sco.total between min_point and max_point
ORDER BY sco.total DESC;


2.
student, score, hakjum 테이블을 활용하여 다음 정보를 출력하세요.
각 학생 별로 점수가 몇점이고 그 점수가 어떤 학점인지를 확인하고 싶습니다.

학번 이름 점수 학점 순으로 조회하세요.

위 내역에서 101, 102 학과에 속한 학생들의 정보만 보여주세요.
select *
from student -- 학생
select *
from score -- 점수
select *
from hakjum -- 학점

select
	stu.studno AS "학번",
	stu.name AS "이름",
	sco.total AS "점수",
	hkj.grade AS "학점"
from student stu, score sco, hakjum hkj
where stu.studno = sco.studno
and sco.total between min_point and max_point
and stu.deptno1 in (101, 102)
ORDER BY sco.total DESC;



3.
--학생 테이블(student)과 학과 테이블(department) , 교수 테이블(professor) 을 Join하여
--301학과 속한 교수를 제외한 교수를 지도교수로 두고 있는
--학생의 이름과 학생의 학년, 
-- 학생의 지도교수 이름, 
-- 지도교수의 학과 번호, 
-- 지도교수가 속한 학과이름
-- 을 출력하세요.
select *
from student
select *
from department
select *
from professor

select 
	s.name AS "NAME",
	s.grade AS "GRADE",
	p.name AS "NAME_1",
	p.deptno AS "DEPTNO",
	d.dname AS "DNAME"
from student s, professor p, department d
where s.profno = p.profno
and p.deptno = d.deptno
and p.deptno <> 301

select 
    s.name AS "NAME",
    s.grade AS "GRADE",
    p.name AS "NAME_1",
    p.deptno AS "DEPTNO",
    d.dname AS "DNAME"
from 
	student s 
	    inner join professor p
	        on s.profno = p.profno
	    inner join department d
	        on p.deptno = d.deptno
where
    p.deptno <> 301;