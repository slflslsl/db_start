TO_CHAR 문자로 바꿔라  to_char(값, '형식')
TO_DATE 날짜로 바꿔라 to_date(값, '형식')
TO_NUMBER 숫자로 바꿔라 to_NUMBER(값, '형식')

::타입 postgresql 형변환 연산자    ::int ::text ::date ::numeric

CAST(값 AS 타입) SQL 형변환

select 2 + 3;
select 2 + '3';    --자동형 변환(암묵적/묵시적) : '4' 숫자로 바꿔서 계산
select 2 || '4';
select 2 + '4'::int;     -- 명시적 형변환
select 2 + CAST('4' AS int) -- 명시적 형변환

select * from emp;
select sal + 500 from emp;

select * from student;
select jumin::numeric + 500 from student;

select
	12345,
	12345::text,
	CURRENT_DATE,
	TO_CHAR(CURRENT_DATE, 'YYYY'),
	TO_CHAR(CURRENT_DATE, 'YY'),
	TO_CHAR(CURRENT_DATE, 'MM'),
	TO_CHAR(CURRENT_DATE, 'DD'),
	TO_CHAR(CURRENT_DATE, 'YY/MM/DD'),
	TO_CHAR(CURRENT_DATE, 'YY-MM-DD'),
	TO_CHAR(CURRENT_DATE, 'YY년 MM월 DD일'),
	TO_CHAR(CURRENT_DATE, 'Day'), --요일
	TO_CHAR(CURRENT_DATE, 'Q')   -- 분기
	
select 
	TO_CHAR(birthday, 'YY' ),
	TO_CHAR(birthday, 'DD' ),
	TO_CHAR(birthday, 'MM' )
from student;

select 
	TO_CHAR(CURRENT_DATE, 'YYYY-MM-DD HH24:MI:SS'),
	TO_CHAR(CURRENT_TIMESTAMP, 'YYYY-MM-DD HH24:MI:SS'),
	TO_CHAR(NOW(), 'YYYY-MM-DD HH24:MI:SS'),
	TO_CHAR(NOW(), 'YYYY-MM-DD HH:MI:SS'),
	TO_CHAR(NOW(), 'YYYY-MM-DD AM HH:MI:SS')

select 
	'12345'::int,
	TO_NUMBER('12345', '99999'),
	TO_NUMBER('12345', '999'),
	'123456978'::int,
	-- '123456789123444456789'::int
	'123456789123444456789'::numeric, -- 정수 + 소수
	5/2.0,
	5/2,
	5/2::numeric,
	TO_NUMBER('12a345', '99999'),
	TO_NUMBER('12,345', '99,999')

select
	TO_CHAR(12345, '99999'),
	TO_CHAR(12345, '099999999'),
	TO_CHAR(12345, '99999999.99'),
	TO_CHAR(12345, '999,999.99'),
	TO_CHAR(12345, 'FM9,999,999,999') -- FM = 앞쪽 공백을 제거해줌

SELECT
    '2025-11-23' || 3,
    '2025-11-23'::date + 3,
    '2025-11-23'::date + 5,
    '20251123'::date + 5,
    '2025/11/23'::date + 5,
    TO_DATE('2025-03-04', 'YYYY-MM-DD'),
    TO_DATE('2025, 03, 04', 'YYYY, MM, DD');

SELECT
    '2026-03-23',
    SUBSTR('2026-03-23', 6, 2),
    TO_DATE('2026-03-23', 'YYYY-MM-DD'),
    '2026-03-23'::date,
    TO_CHAR('2026-03-23'::date, 'MM');

-- 이번달의 마지막달 조회
--담달 1일에서 -1일하면 됨

SELECT
    CURRENT_DATE,
    CURRENT_DATE + INTERVAL '1 month',
    DATE_TRUNC('month', CURRENT_DATE + INTERVAL '1 month')::date - 1 AS "이번달마지막날";

	