
// conditonal and control statement based programs


1. SET SERVEROUTPUT ON;

ACCEPT P_EMPNO NUMBER PROMPT 'Enter Employee Number : '
ACCEPT P_ENAME CHAR PROMPT 'Enter Employee Name   : '
ACCEPT P_SAL NUMBER PROMPT 'Enter Salary          : '

DECLARE
    V_COUNT NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO V_COUNT
    FROM EMP
    WHERE EMPNO=&P_EMPNO;

    IF V_COUNT=0 THEN

        INSERT INTO EMP(EMPNO,ENAME,SAL)
        VALUES(&P_EMPNO,'&P_ENAME',&P_SAL);

        DBMS_OUTPUT.PUT_LINE('Employee Inserted Successfully.');

    ELSE

        UPDATE EMP
        SET ENAME='&P_ENAME',
            SAL=&P_SAL
        WHERE EMPNO=&P_EMPNO;

        DBMS_OUTPUT.PUT_LINE('Employee Updated Successfully.');

    END IF;

    COMMIT;

END;
/

2. SET SERVEROUTPUT ON;

ACCEPT NUM NUMBER PROMPT 'Enter Number : '

DECLARE
    V_NUM NUMBER:=&NUM;
BEGIN

    IF MOD(V_NUM,2)=0 THEN
        DBMS_OUTPUT.PUT_LINE(V_NUM||' is EVEN');
    ELSE
        DBMS_OUTPUT.PUT_LINE(V_NUM||' is ODD');
    END IF;

END;
/

3. SET SERVEROUTPUT ON;

ACCEPT P_EMPNO NUMBER PROMPT 'Enter Employee Number : '

DECLARE

    V_DEPTNO EMP.DEPTNO%TYPE;
    V_COMM EMP.COMM%TYPE;

BEGIN

    SELECT DEPTNO,NVL(COMM,0)
    INTO V_DEPTNO,V_COMM
    FROM EMP
    WHERE EMPNO=&P_EMPNO;

    IF V_DEPTNO=10 THEN

        UPDATE EMP
        SET SAL=SAL+(SAL*10/100)
        WHERE EMPNO=&P_EMPNO;

        DBMS_OUTPUT.PUT_LINE('Salary Updated by 10%');

    ELSIF V_DEPTNO=20 THEN

        UPDATE EMP
        SET SAL=SAL+(SAL*15/100)
        WHERE EMPNO=&P_EMPNO;

        DBMS_OUTPUT.PUT_LINE('Salary Updated by 15%');

    ELSE

        UPDATE EMP
        SET SAL=SAL+NVL(COMM,0)
        WHERE EMPNO=&P_EMPNO;

        DBMS_OUTPUT.PUT_LINE('Salary Updated using Commission.');

    END IF;

    COMMIT;

END;
/

4. CREATE TABLE MYTABLE1
(
    RESULT NUMBER
);

SET SERVEROUTPUT ON;

DECLARE

    I NUMBER;

BEGIN

    FOR I IN 1..10 LOOP

        IF I=6 OR I=8 THEN
            CONTINUE;
        END IF;

        INSERT INTO MYTABLE1
        VALUES(I);

    END LOOP;

    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Records Inserted Successfully.');

END;
/


// explict cursors

5. SET SERVEROUTPUT ON;

ACCEPT P_JOB CHAR PROMPT 'Enter Job : '

VARIABLE REC_COUNT NUMBER;

BEGIN

    DELETE FROM EMP
    WHERE JOB = UPPER('&P_JOB');

    :REC_COUNT := SQL%ROWCOUNT;

    DBMS_OUTPUT.PUT_LINE('Number of Records Deleted = '||:REC_COUNT);

    COMMIT;

END;
/

PRINT REC_COUNT;

6. SET SERVEROUTPUT ON;

ACCEPT N NUMBER PROMPT 'Enter Top N Salaries : '

DECLARE

    CURSOR C1 IS
    SELECT EMPNO,ENAME,SAL
    FROM EMP
    ORDER BY SAL DESC;

    V_EMPNO EMP.EMPNO%TYPE;
    V_ENAME EMP.ENAME%TYPE;
    V_SAL EMP.SAL%TYPE;

    CNT NUMBER:=0;

BEGIN

    OPEN C1;

    LOOP

        FETCH C1 INTO V_EMPNO,V_ENAME,V_SAL;

        EXIT WHEN C1%NOTFOUND;

        CNT:=CNT+1;

        EXIT WHEN CNT>&N;

        DBMS_OUTPUT.PUT_LINE(
        V_EMPNO||'   '||
        RPAD(V_ENAME,10)||'   '||
        V_SAL);

    END LOOP;

    CLOSE C1;

END;
/

7. SET SERVEROUTPUT ON;

DECLARE

    CURSOR C1 IS
    SELECT EMPNO,ENAME,SAL
    FROM EMP
    WHERE SAL >
    (
        SELECT AVG(SAL)
        FROM EMP
    );

    R C1%ROWTYPE;

BEGIN

    OPEN C1;

    LOOP

        FETCH C1 INTO R;

        EXIT WHEN C1%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(
        R.EMPNO||'  '||
        RPAD(R.ENAME,10)||'  '||
        R.SAL);

    END LOOP;

    CLOSE C1;

END;
/

8. SET SERVEROUTPUT ON;

DECLARE

    CURSOR C1 IS
    SELECT ENAME,SAL,HIREDATE
    FROM EMP
    WHERE SAL>2000
    AND HIREDATE>TO_DATE('15-JUN-1981','DD-MON-YYYY');

    V_NAME EMP.ENAME%TYPE;
    V_SAL EMP.SAL%TYPE;
    V_DATE EMP.HIREDATE%TYPE;

BEGIN

    OPEN C1;

    LOOP

        FETCH C1 INTO V_NAME,V_SAL,V_DATE;

        EXIT WHEN C1%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(
        V_NAME||
        ' earns '||
        V_SAL||
        ' and joined the organization on '||
        TO_CHAR(V_DATE,'DD-MON-YYYY')
        );

    END LOOP;

    CLOSE C1;

END;
/

9. SET SERVEROUTPUT ON;

DECLARE

    CURSOR C1 IS
    SELECT ENAME,
           TO_CHAR(HIREDATE,'DD-MM-RRRR') HDATE,
           TO_CHAR(HIREDATE,'DAY') DAYNAME
    FROM EMP
    ORDER BY TO_CHAR(HIREDATE,'D');

    V_NAME EMP.ENAME%TYPE;
    V_DATE VARCHAR2(20);
    V_DAY VARCHAR2(20);

BEGIN

    OPEN C1;

    LOOP

        FETCH C1 INTO V_NAME,V_DATE,V_DAY;

        EXIT WHEN C1%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(
        RPAD(V_NAME,10)||'  '||
        V_DATE||'  '||
        V_DAY);

    END LOOP;

    CLOSE C1;

END;
/

10. SET SERVEROUTPUT ON;

DECLARE

    CURSOR C1 IS
    SELECT ENAME,
           NVL(TO_CHAR(COMM),'No Commission') COMM
    FROM EMP;

    V_NAME EMP.ENAME%TYPE;
    V_COMM VARCHAR2(30);

BEGIN

    OPEN C1;

    LOOP

        FETCH C1 INTO V_NAME,V_COMM;

        EXIT WHEN C1%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(
        RPAD(V_NAME,10)||'  '||
        V_COMM);

    END LOOP;

    CLOSE C1;

END;
/
