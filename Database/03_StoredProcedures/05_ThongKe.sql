USE QL_BanHang;
GO
CREATE PROCEDURE usp_ThongKe_DoanhThu @TuNgay DATETIME,@DenNgay DATETIME
AS SELECT ISNULL(SUM(ct.SoLuong*ct.DonGia),0) AS DoanhThu
FROM HoaDon hd JOIN ChiTietHoaDon ct ON ct.MaHD=hd.MaHD
WHERE hd.TrangThai=N'Đã duyệt' AND hd.NgayDuyet>=@TuNgay AND hd.NgayDuyet<DATEADD(DAY,1,CAST(@DenNgay AS DATE));
GO
CREATE PROCEDURE usp_ThongKe_HangBanChay @TuNgay DATETIME,@DenNgay DATETIME
AS SELECT ct.MaHH,hh.TenHH,SUM(ct.SoLuong) AS SoLuongBan,SUM(ct.SoLuong*ct.DonGia) AS DoanhThu
FROM HoaDon hd JOIN ChiTietHoaDon ct ON ct.MaHD=hd.MaHD JOIN HangHoa hh ON hh.MaHH=ct.MaHH
WHERE hd.TrangThai=N'Đã duyệt' AND hd.NgayDuyet>=@TuNgay AND hd.NgayDuyet<DATEADD(DAY,1,CAST(@DenNgay AS DATE))
GROUP BY ct.MaHH,hh.TenHH ORDER BY SoLuongBan DESC;
GO
