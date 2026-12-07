--DB 함수

-- 단일행 함수, 복수행 함수


-- 행 하나에 적용해서 행마다 결과가 나오는 함수 : 단일행 함수 ( 문자, 숫자, 날짜, 형변환 ... )



SELECT initcap('abc'); 

select ename, initcap(ename) from emp;

select name, LOWER(name), UPPER(name) from student;

select name, LENGTH(name) from student;

select LENGTH('abcd'), OCTET_LENGTH('abcd'),		--사이즈 몇바이트  (오라클DB기준:LENGTHB)
       LENGTH('한글'), OCTET_LENGTH('한글');	--한글은 한글자에 3바이트
		


-- emp 직원이름이 5글자 이상한 직원들은?
select *
from emp
where LENGTH(ename) >= 5;


SELECT '아침'||'점심',
	CONCAT('아침', '점심');


--     SUBSTR(대상값|컬럼, 시작지점(1~), 자릿수)
SELECT SUBSTR('abcdefg', 1, 3);
select SUBSTR(name, 3, 5) from student;

SELECT
	LEFT('abcdefg', 3),
	RIGHT('abcdefg', 3);

	--뒤에서 4번째부터 2글자    -4, 2 XXX
select 
	RIGHT('abcdefg', 4),
	LEFT(RIGHT('abcdefg', 4), 2),
	SUBSTR(RIGHT('abcdefg', 4), 1, 2);


--특정 대상의 시작위치
select
	'2026-02-14 10:11:36',
	STRPOS('2026-02-14 10:11:36', '-'),
	POSITION(':' IN '2026-02-14 10:11:36'),
	STRPOS('2026-02-14 10:11:36', '-'),
	SUBSTR('2026-02-14 10:11:36', 5+1),
	SUBSTR('2026-02-14 10:11:36', (STRPOS('2026-02-14 10:11:36', '-'))+1),
	STRPOS(SUBSTR('2026-02-14 10:11:36', (STRPOS('2026-02-14 10:11:36', '-'))+1), '-'),
	STRPOS('2026-02-14 10:11:36', '-') + STRPOS(SUBSTR('2026-02-14 10:11:36', (STRPOS('2026-02-14 10:11:36', '-'))+1), '-')
	-- 5													3
	; --두번째 - 표시 위치값

-- split_part(대상값, 구분자, 몇번째)  
select 
	'2026-02-14';

SELECT LENGTH('hello');

SELECT name, LENGTH(name)
FROM student;

SELECT COUNT(*)
FROM student;

SELECT
    LOWER('HELLO'),
    UPPER('hello'),
    INITCAP('hello');

SELECT name, UPPER(name)
FROM student;

SELECT
    LENGTH('한글'),
    OCTET_LENGTH('한글');

SELECT
    LENGTH('ho'),
    OCTET_LENGTH('ho');


SUBSTR(문자열, 시작 위치, 가져올 글자 수)
SELECT SUBSTR('abcdefg', 1, 3); 
SELECT SUBSTR('abcdefg', 3, 2);

SELECT
    LEFT('abcdefg', 3),
    RIGHT('abcdefg', 3);

SELECT STRPOS('abcdefg', 'd'); -- 뒷글자가 몇번쨰에 있느냐


SELECT STRPOS('2026-02-14', '-'); -- 첫번째 -는 5번째에 있음

SELECT POSITION('-' IN '2026-02-14'); 

SELECT SUBSTR('2026-02-14', 6, 2);

SELECT
    STRPOS('2026-02-14', '-') + 1;

SELECT SUBSTR(
    '2026-02-14',
    STRPOS('2026-02-14', '-') + 1,
    2
);

SELECT SPLIT_PART('2026-02-14', '-', 1);
SELECT SPLIT_PART('2026-02-14', '-', 2);
SELECT SPLIT_PART('2026-02-14', '-', 3);


-- -------------------------------------------------------
-- 지역번호
SELECT 
    tel,
    SPLIT_PART(tel, ')', 1),
    STRPOS(tel, ')'),
    SUBSTR(tel, 1, 3),
    SUBSTR(tel, 1, STRPOS(tel, ')') - 1)
FROM student;

--LPAD RPAD 왼쪽 오른쪽으로 묶기
SELECT
    LPAD('문자', 10, '-'),
    LPAD('abc', 8, '*'),
    LPAD(5::text, 2, '0'),
    LPAD(5::text, 3, '0'),
    LPAD(19::text, 2, '0');


--공백 / 특정문자 양쪽 제거

select '*' || ' abcd ' || '*'
select '*' || TRIM('abcd') || '*'
select '*' || LTRIM(' abcd ') || '*'
select 
	LTRIM('**abcd**', '*'),
	RTRIM('//abcd//', '/');

--replace(대상, 찾는값, 바꿀값)

select
	replace('abcde', 'c', '!');

select 
	birthday,
	replace(birthday::text, '-', '/')
from student;

-- --------------------------------------
숫자
-- 숫자
SELECT
    ROUND(1.123), -- 반올림
    ROUND(1.789),
    ROUND(1.789, 1), -- 소수점 첫 번째 수까지 반올림
    ROUND(1.7891234, 3),
    ROUND(1.7891234, 0),
    ROUND(3421.7891234, -1),
    ROUND(3421.7891234, -2),
    TRUNC(1.7891234, 2), -- 버림
    TRUNC(1.7891234),
    MOD(15, 4), -- 나머지 연산자
    15 % 4,
    CEIL(123.123), -- 가장 인접한 큰 정수
    FLOOR(123.123), -- 가장 인접한 작은 정수
    POWER(2, 5), -- 제곱함수
    POWER(2, 5), -- 제곱함수 2의 5제곱
    POWER(3, 4); -- 3의 4제곱

-- 주의사항 나누기
select
	7/2, -- 정수 / 정수 = 결과도 정수(소수점 자리수 손실)
	7/2.0, --2.0 실수형 제시
	7::numeric/2  -- numeric 자료형 변환

select
	ROW_NUMBER() OVER() 행번호, --행 번호를 같이 보여줄 수 있음
	CEIL(ROW_NUMBER() OVER() / 3.0 ) 그룹번호,
	CEIL(ROW_NUMBER() OVER() / 4.0 ) 팀번호,
	empno,
	ename
from emp;
-- ----------------------------
날짜

select
	current_date, --현재날짜
	NOW() --현재 날짜 + 시간
	current_timestamp
;

SELECT -- 날짜의 간격 / 기간
    AGE('2026-05-15', '2026-12-05'),
    AGE('2026-12-05', '2026-05-15'),
    '2026-12-05'::date - '2026-05-15'::date -- date 날짜로 타입 변환
	-- 일수 단위의 차이
;

--월 단위
select
	extract(month from AGE('2026-12-05', '2026-05-15')),
	extract(month from AGE('2026-12-05', '2024-05-15')), -- 진짜 월 차이만 내서 6 나옴
	extract(year from AGE('2026-12-05', '2024-05-15')),
	extract(day from AGE('2026-12-05', '2024-05-15')),
	extract(year from AGE('2026-12-05', '2024-05-15')) * 12 + extract(month from AGE('2026-12-05', '2024-05-15')),
	AGE(current_date, '2024-05-15')
;

select
	current_date + INTERVAL '3 months',
	current_date + INTERVAL '6 months',
	current_date + INTERVAL '9 months',
	current_date - INTERVAL '4 months',
	(current_date + INTERVAL '3 days')::date -- 시간 제외하고 날짜만
;

select
    NOW(),
    current_timestamp,
    DATE_TRUNC('day', now()),
    DATE_TRUNC('month', now()),
    DATE_TRUNC('year', now()),
    current_date + 7, -- date 타입 + 연산 일단위 계산
    current_date + INTERVAL '7 days',
    DATE_TRUNC('month', current_date + interval '1 month'), --다음달의 첫날,
    ((DATE_TRUNC('month', current_date)) - interval '1 day')::date, --저번달의 마지막날
    (DATE_TRUNC('month', current_date))::date - 1
;

-- current_date
-- current_timestamp

select 
    hiredate,
    extract(year from hiredate),
    extract(month from hiredate),
    extract(day from hiredate),
    AGE(current_date, hiredate) -- 오늘 기준 근속일
from emp;