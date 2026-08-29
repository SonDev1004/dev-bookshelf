ALTER PROC sp_getAllHoaDonMax
AS
BEGIN
	DECLARE @SumHD TABLE (MHD NVARCHAR(10),Total BIGINT);
	DECLARE	@TotalMAX BIGINT;
	
	INSERT INTO @SumHD(MHD, Total)
	SELECT c.mahd, Sum(c.sl* c.giaban)  
	FROM chitiethoadon c
	GROUP BY c.mahd;
	
	SET @TotalMAX=(SELECT MAX(a.Total) 
	               FROM @SumHD a
	);
	
	SELECT h.ngay, k.tenkh, k.diachi, k.dt, k.email, s.Total 
	FROM hoadon h, khachhang k,@SumHD s
	WHERE h.mahd=s.MHD AND h.makh=k.makh AND s.Total=@TotalMAX
	
	
	
END

EXEC  sp_getAllHoaDonMax

ALTER TRIGGER trigTotalHD
ON chitiethoadon FOSELECT     chitiethoadon.sl, chitiethoadon.giaban, hoadon.ngay, hoadon.tongtg, khachhang.tenkh
FROM         chitiethoadon INNER JOIN
                      hoadon ON chitiethoadon.mahd = hoadon.mahd INNER JOIN
                      khachhang ON hoadon.makh = khachhang.makh INNER JOIN
                      vattu ON chitiethoadon.mavt = vattu.mavtR INSERT
AS
BEGIN
	UPDATE hoadon 
	SET tongtg=isnull(hoadon.tongtg,0)+a.sl*a.giaban
	FROM INSERTED a
	WHERE hoadon.mahd=a.mahd
	
	IF EXISTS(SELECT * FROM INSERTED WHERE sl>=100)
	BEGIN
		UPDATE chitiethoadon
		SET			
			khuyenmai =chitiethoadon.giaban/10
		FROM INSERTED 
		WHERE chitiethoadon.mahd=INSERTED.mahd AND chitiethoadon.mavt=INSERTED.mavt
			
	END 

END

SELECT *
FROM hoadon h
where h.mahd NOT IN(SELECT c.mahd FROM chitiethoadon c)

INSERT INTO hoadon
(
	mahd,
	ngay,
	makh
	
)
VALUES
(
'hd0013',
	GETDATE(),
	'KH01'
	
)

INSERT INTO chitiethoadon
(
	mahd,
	mavt,
	sl,
	
	giaban
)
VALUES
(
	'hd001',
	'vt07',
	125,
	150000
	
)
SELECT * FROM chitiethoadon c
SELECT * FROM hoadon h
SELECT * FROM vattu v