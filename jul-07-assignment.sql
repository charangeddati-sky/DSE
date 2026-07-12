1. desc emply;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 EID                                                NUMBER
 ENAME                                              VARCHAR2(20)
 SALARY                                             NUMBER
 ADDRESS                                            VARCHAR2(20)
 DEPT                                               VARCHAR2(20)

 
SQL> select *
  2  from emply;

       EID ENAME                    SALARY ADDRESS
---------- -------------------- ---------- --------------------
DEPT
--------------------
       101 rahul                     10000 guntur
cse

       102 shreyas                   20000 vijaywada
it

       103 rohit                     30000 mumbai
mech


       EID ENAME                    SALARY ADDRESS
---------- -------------------- ---------- --------------------
DEPT
--------------------
       104 manish                    40000 kolkata
cse

       105 surya                     50000 mumbai
mech

       106 harshit                   60000 pune
arts

2.  desc department;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 D_ID                                               NUMBER
 D_NAME                                             VARCHAR2(20)
 D_ADDRESS                                          VARCHAR2(20)

  select *
  from department;

      D_ID D_NAME               D_ADDRESS
---------- -------------------- --------------------
         1 sanjay               tenali
         2 charan               tenali

3. select ename,dept_id
    from emp1
    where eid=7788;
