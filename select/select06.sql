-- NULL 값을 기본값으로 대체

SELECT
    sal,
    comm,
    (sal * 12) + comm AS 연봉,  -- NULL 때문에 계산 결과도 NULL
    COALESCE(comm, 0) AS comm_보정,
    (sal * 12) + COALESCE(comm, 0) AS 연봉_보정
FROM emp;


-- NULL 여부에 따라 나눠서 계산

SELECT
    sal,
    comm,
    sal * 12 + comm AS 연봉
FROM emp
WHERE comm IS NOT NULL

UNION ALL

SELECT
    sal,
    comm,
    sal * 12 AS 연봉
FROM emp
WHERE comm IS NULL;


-- COALESCE 테스트

SELECT
    COALESCE(NULL, 10),
    COALESCE(5, 10),
    COALESCE(NULL, 10, 20, 30),
    COALESCE(NULL, NULL, 20, 30);

-- CASE 기본 형태

-- CASE 값
--     WHEN 비교값 THEN 결과1
--     WHEN 비교값 THEN 결과2
--     ELSE 결과3
-- END


-- CASE 값 비교

SELECT
    CASE 10
        WHEN 1 THEN '1이다'
        WHEN 5 THEN '5이다'
        WHEN 10 THEN '10이다'
        ELSE '모르겠다'
    END;


-- 부서 번호에 따른 결과

SELECT
    deptno,
    CASE deptno
        WHEN 10 THEN '10번 부서네'
        ELSE '10번 부서가 아니네'
    END AS 부서명
FROM emp;

SELECT
    grade,
    CASE grade
        WHEN 1 THEN '저학년'
        WHEN 2 THEN '저학년'
        WHEN 3 THEN '고학년'
        WHEN 4 THEN '고학년'
    END AS 학년구분1,

    CASE
        WHEN grade IN (1, 2) THEN '저학년'
        WHEN grade BETWEEN 3 AND 4 THEN '고학년'
        ELSE '몇 학년?'
    END AS 학년구분2,

    grade AS 학년
FROM student;

SELECT
    sal,
    comm,

    CASE
        WHEN comm IS NULL THEN sal * 12
        WHEN comm IS NOT NULL THEN sal * 12 + comm
    END AS 연봉1,

    CASE comm
        WHEN NULL THEN sal * 12
        ELSE sal * 12 + comm
    END AS 연봉2

FROM emp;

SELECT
    sal,
    CASE
        WHEN sal > 2000 THEN
            CASE
                WHEN sal > 4000 THEN '엄청 많이 받네'
                ELSE '2천보단 많이 받네'
            END
        ELSE '2000보다 적게 받네'
    END AS sal_msg
FROM emp;