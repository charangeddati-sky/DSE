1. 
SQL> select max(salary) as MAX_SALARY,
  2  min(salary) as MIN_SALARY,
  3  sum(salary) as TOTAL,
  4  avg(salary) as AVG_SALARY
  5  from emp1;

MAX_SALARY MIN_SALARY      TOTAL AVG_SALARY
---------- ---------- ---------- ----------
     30000        800      53050      10610

2. 
SQL> select round(max(salary)),
  2  round(min(salary)),
  3  round(sum(salary)),
  4  round(avg(salary))
  5  from emp1;

ROUND(MAX(SALARY)) ROUND(MIN(SALARY)) ROUND(SUM(SALARY)) ROUND(AVG(SALARY))
------------------ ------------------ ------------------ ------------------
             30000                800              53050              10610


3. 
SQL> select min(salary),
  2  max(salary),
  3  sum(salary),
  4  avg(salary)
  5  from emp1
  6  GROUP BY job;

MIN(SALARY) MAX(SALARY) SUM(SALARY) AVG(SALARY)
----------- ----------- ----------- -----------
        800        1300        2100        1050
      20000       20000       20000       20000
      30000       30000       30000       30000
        950         950         950         950




4. 
SQL> select count(*)
  2  from emp1
  3  where job='clerk';

  COUNT(*)
----------
         2


5. SELECT COUNT(*) AS "NUMBER OF MANAGERS"
FROM emp1
WHERE job = 'manager';



SQL> select max(salary)-min(salary) as DIFFERENCE
  2  from emp1;

DIFFERENCE
----------
     29200