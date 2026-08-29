SELECT Ename
FROM EMP
WHERE comm = '0' OR comm IS NULL
INSERT INTO DEpt(DeptNo,dname,Loc)
VALUES('3','Thuc Hanh','Tp.HCM')
INSERT INTO EMP(empno,EName,[Job],Mgr,HireDate,Sal,Comm,DeptNo)
VALUES ('4','sang','it','2','12/3/1992','400',NULL,'2')

INSERT INTO EMP(empno,EName,[Job],Mgr,HireDate,Sal,Comm,DeptNo)
VALUES ('6','sang map','it','2','12/3/1992','400',NULL,'2')

SELECT * FROM emp

SELECT Dname
FROM Dept
WHERE DeptNo IN (
SELECT Deptno
FROM EMP
GROUP BY DeptNo
having COUNT(EMpNo)=(
SELECT  top 1 COUNT(EmpNo)
FROM EMP
GROUP BY deptNo
ORDER BY count(EMpNo) DESC))

SELECT dname
FROM dept
WHERE dept.loc='ho chi minh'

INSERT INTO dept(DeptNo, Dname, Loc) VALUes('3','tden','ho chi minh')


SELECT empno,ename
FROM EMP
WHERE empno NOT IN(

SELECT mgr 
FROM EMP
)
SELECT dname, COUNT(empno) AS tongnhanvien
FROM DEPT D,EMP E
WHERE D.deptno = e.DeptNo
GROUP BY dname 

SELECT dname, COUNT(empno)
FROM DEPT D,EMP E
WHERE D.deptno = e.DeptNo


SELECT dname, COUNT(empno)
FROM DEPT D,EMP E
WHERE D.deptno = e.DeptNo

SELECT ename
FROM emp
WHERE mgr IS NULL


SELECT ename,hiredate
FROM EMP
WHERE hiredate=(SELECT MIN(hiredate) FROM emp)
INSERT INTO emp(empno,ename,hiredate) VALUEs(88,'linh','20/11/2001')
INSERT INTO emp(empno,ename,hiredate) VALUEs(100,'linh','10/11/1998')

SELECT DeptNo, SUM(isnull(sal,0) + ISNULL(comm,0))
FROM EMP
GROUP BY DeptNo
SELECT DeptNo, SUM(sal + ISNULL(comm,0))
FROM EMP
GROUP BY DeptNo




SELECT COUNT(empno) AS soluongnhanvienfinance
FROM EMP 
WHERE deptno=
(SELECT deptno FROM dept WHERE dname='finance')
INSERT INTO emp(empno,deptno,ename) VALUES(24,34,'gds')
INSERT INTO dept(dname,loc,deptno) VALUES('finance','hochiminh',34)




SELECT
	Dept.DeptNo,SUM(sal+ISNULL(comm,0)*12) AS luongcaonhat
FROM Dept,EMP 
WHERE Dept.DeptNo=EMP.EmpNo
GROUP BY Dept.DeptNo
HAVING (SUM(sal+ISNULL(comm,0))*12)=(SELECT MAX(b.A) 
										FROM 
										(SELECT DeptNo, SUM(sal+ISNULL(comm,0)*12) AS A 
										FROM EMP
										GROUP BY DeptNo ) AS b
)

--tinh thu nhap binh quan cua cac nhan vien o tung fong ban

SELECT Dept.Dname,ISNULL( AVG(emp.Sal + ISNULL(emp.Comm,0)),0) AS 'thunhaptrungbinh'
FROM emp,dept
WHERE emp.DeptNo = dept.DeptNo
GROUP BY(dept.Dname)

-- Liet ke nhan vien co luong lon hon luong trung binh cua cac nhan vien
SELECT EmpNo
FROM EMP
WHERE ISNULL((Sal+COMM),0)>(SELECT isnull(AVG(Sal+Comm),0) 
                  FROM EMP		
)
INSERT INTO EMP(EmpNo,Sal,Comm)
VALUES('151','300000','100000')
--cau19:
SELECT Ename, sal FROM EMP
WHERE sal = (select MIN(sal) FROM Emp)
--cau 21:
SELECT TOP 3 sal,Ename FROM EMP
ORDER BY sal DESC


SELECT sal,deptno,empno
FROM emp
WHERE sal IN( SELECT min(sal)FROM emp,dept WHERE emp.deptno=dept.deptno)


SELECT  nv.Ename 
FROM EMP nv 
WHERE (nv.sal+nv.Comm)>(SELECT (EMP.Sal+EMP.Comm) 
                        FROM EMP 
                        WHERE EMP.EmpNo=nv.Mgr)
                      
 SELECT ename
 FROM emp    
 WHERE deptno IN
 ( SELECT deptno,(sal+ISNULL(comm,0)) FROM emp 
                  GROUP BY deptno ,sal,comm
                  HAVING (sal+ISNULL(comm,0))=(SELECT min(sal+ISNULL(comm,0))
                                              FROM emp GROUP BY deptno) 
                      
                     