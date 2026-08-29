SELECT h.mahd,v.mavt,v.tenvt,
v.dvt,c.giaban,v.giamua,c.sl,
(v.giamua * c.sl) AS trigiamua,
(c.giaban * c.sl) AS trigiaban
FROM hoadon h,vattu v,chitiethoadon c
WHERE v.mavt = c.mavt AND h.mahd = c.mahd




--cau19

SELECT h.mahd,v.mavt,v.tenvt,v.dvt,c.giaban,v.giamua,c.sl,(v.giamua*c.sl)AS 'Tri Gia Mua',(c.giaban*c.sl)AS'Tri Gia Ban'
FROM hoadon h,vattu v,chitiethoadon c
WHERE v.mavt = c.mavt AND h.mahd =c.mahd AND c.giaban>=v.giamua
-- Cau 2:
SELECT *
FROM khachhang k
WHERE k.diachi = 'TAN BINH'
-- Cau 5:
SELECT makh,tenkh,diachi
FROM khachhang
WHERE dt IS NULL AND email IS NULL

--cau 6
SELECT makh,tenkh,diachi,email
FROM khachhang
WHERE dt IS NOT NULL AND email IS not NULL
--cau 7
SELECT mavt,tenvt,dvt,giamua FROM vattu
--cau 8
SELECT mavt,tenvt,giamua FROM vattu
WHERE dvt='cai'
----cau 9
SELECT mavt,tenvt,dvt,giamua
FROM vattu 
WHERE giamua>25000
--cau 17:
--cau 1:
SELECT *
FROM khachhang
--Cau 3:
SELECT *
FROM khachhang k
WHERE k.diachi = 'BINH CHANH'
--Cau 12:
SELECT h.mahd,h.ngay,k.tenkh,k.diachi,k.dt
FROM hoadon h,khachhang k
WHERE h.makh=k.makh
--cau4:
SELECT makh, tenkh, diachi, email
FROM khachhang 
WHERE dt IS NULL
--cau13:
SELECT mahd, tenkh, diachi, dt
FROM khachhang k, hoadon h
WHERE k.makh = h.makh AND h.ngay = '05/25/2012'
SELECT * FROM hoadon


--CAU21
SELECT V.tenvt
FROM vattu v
WHERE V.mavt NOT IN(
	SELECT mavt
	FROM CHITIETHOADON	
)

SELECT H.mahd,h.ngay,K.tenkh,k.diachi,K.dt,V.tenvt,v.dvt,V.giamua,C.giaban,C.sl,
(V.giamua*C.sl)AS 'TRI GIA MUA',(C.giaban*C.sl) AS 'TRI GIA BAN'
FROM vattu v,chitiethoadon c,hoadon h,khachhang k
WHERE V.mavt=c.mavt
AND C.mahd=h.mahd
AND k.makh=h.makh
--CAU 23
SELECT H.mahd,h.ngay,K.tenkh,k.diachi,K.dt,V.tenvt,v.dvt,V.giamua,C.giaban,C.sl,
(V.giamua*C.sl)AS 'TRI GIA MUA',(C.giaban*C.sl) AS 'TRI GIA BAN'
FROM vattu v,chitiethoadon c,hoadon h,khachhang k
WHERE V.mavt=c.mavt
AND C.mahd=h.mahd
AND k.makh=h.makh AND DATEPART(MONTH,H.ngay)='05' AND DATEPART(YEAR,H.ngay)='2012'

--CAU 25
SELECT H.mahd,h.ngay,K.tenkh,k.diachi,K.dt,V.tenvt,v.dvt,V.giamua,C.giaban,C.sl,
(V.giamua*C.sl)AS 'TRI GIA MUA',(C.giaban*C.sl) AS 'TRI GIA BAN'
FROM vattu v,chitiethoadon c,hoadon h,khachhang k
WHERE V.mavt=c.mavt
AND C.mahd=h.mahd
AND k.makh=h.makh
AND (MONTH(H.ngay)BETWEEN '01' AND '03') AND YEAR(H.ngay)='2012'
--CAU 24:
SELECT H.mahd,h.ngay,K.tenkh,k.diachi,K.dt,V.tenvt,v.dvt,V.giamua,C.giaban,C.sl,
(V.giamua*C.sl)AS 'TRI GIA MUA',(C.giaban*C.sl) AS 'TRI GIA BAN'
FROM vattu v,chitiethoadon c,hoadon h,khachhang k
WHERE V.mavt=c.mavt
AND C.mahd=h.mahd
AND k.makh=h.makh 
AND k.makh=h.makh AND DATEPART(MONTH,H.ngay)='06' AND DATEPART(YEAR,H.ngay)='2012'
--26
SELECT h.mahd,h.ngay,k.tenkh,k.diachi,a.tong
FROM hoadon h,khachhang k,(
	SELECT c.mahd,SUM(c.giaban * c.sl ) as tong
	FROM chitiethoadon c
	GROUP BY c.mahd

) AS a
WHERE h.makh = k.makh AND a.mahd = h.mahd


SELECT * FROM hoadon
