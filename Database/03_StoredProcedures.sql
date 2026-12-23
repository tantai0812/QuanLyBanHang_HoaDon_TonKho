
USE QL_BanHang;
GO
CREATE PROCEDURE sp_DangNhap @TenDangNhap VARCHAR(50), @MatKhauHash CHAR(64)
AS SELECT MaNV,HoTen,VaiTro FROM NhanVien
WHERE TenDangNhap=@TenDangNhap AND MatKhauHash=@MatKhauHash AND TrangThai=N'Hoạt động';
GO
CREATE PROCEDURE sp_ThemLoaiHang @TenLoai NVARCHAR(100)
AS BEGIN
 IF EXISTS(SELECT 1 FROM LoaiHang WHERE TenLoai=@TenLoai) BEGIN RAISERROR(N'Tên loại hàng đã tồn tại',16,1); RETURN; END
 INSERT INTO LoaiHang(TenLoai) VALUES(@TenLoai);
END;
GO
CREATE PROCEDURE sp_XoaLoaiHang @MaLoai INT
AS BEGIN
 IF EXISTS(SELECT 1 FROM HangHoa WHERE MaLoai=@MaLoai) BEGIN RAISERROR(N'Loại hàng đã có hàng hóa, không xóa được',16,1); RETURN; END
 DELETE FROM LoaiHang WHERE MaLoai=@MaLoai;
END;
GO
CREATE PROCEDURE sp_ThemHangHoa @MaHH VARCHAR(20),@TenHH NVARCHAR(150),@MaLoai INT,@DonViTinh NVARCHAR(20),@DonGia DECIMAL(18,0),@TonToiThieu INT
AS INSERT INTO HangHoa(MaHH,TenHH,MaLoai,DonViTinh,DonGia,TonKho,TonToiThieu,DangKinhDoanh)
VALUES(@MaHH,@TenHH,@MaLoai,@DonViTinh,@DonGia,0,@TonToiThieu,1);
GO
CREATE PROCEDURE sp_NhapHang @MaHH VARCHAR(20),@SoLuong INT,@DonGiaNhap DECIMAL(18,0),@MaNV INT,@NhaCungCap NVARCHAR(150)=NULL
AS BEGIN
 BEGIN TRANSACTION;
 INSERT INTO PhieuNhap(MaHH,SoLuong,DonGiaNhap,MaNV,NhaCungCap) VALUES(@MaHH,@SoLuong,@DonGiaNhap,@MaNV,@NhaCungCap);
 UPDATE HangHoa SET TonKho=TonKho+@SoLuong WHERE MaHH=@MaHH;
 COMMIT TRANSACTION;
END;
GO
CREATE PROCEDURE sp_LapHoaDon @MaKH INT=NULL,@MaNVLap INT,@MaHD INT OUTPUT
AS BEGIN
 INSERT INTO HoaDon(MaKH,MaNVLap,TrangThai) VALUES(@MaKH,@MaNVLap,N'Chờ duyệt');
 SET @MaHD=SCOPE_IDENTITY();
END;
GO
CREATE PROCEDURE sp_ThemChiTietHoaDon @MaHD INT,@MaHH VARCHAR(20),@SoLuong INT
AS BEGIN
 DECLARE @DonGia DECIMAL(18,0);
 SELECT @DonGia=DonGia FROM HangHoa WHERE MaHH=@MaHH AND DangKinhDoanh=1;
 IF @DonGia IS NULL BEGIN RAISERROR(N'Mặt hàng không tồn tại hoặc đã ngừng kinh doanh',16,1); RETURN; END
 INSERT INTO ChiTietHoaDon(MaHD,MaHH,SoLuong,DonGia) VALUES(@MaHD,@MaHH,@SoLuong,@DonGia);
END;
GO
CREATE PROCEDURE sp_DuyetHoaDon @MaHD INT,@MaNVDuyet INT
AS BEGIN
 IF NOT EXISTS(SELECT 1 FROM NhanVien WHERE MaNV=@MaNVDuyet AND VaiTro=N'Chủ cửa hàng' AND TrangThai=N'Hoạt động')
 BEGIN RAISERROR(N'Chỉ chủ cửa hàng được duyệt hóa đơn',16,1); RETURN; END
 IF NOT EXISTS(SELECT 1 FROM HoaDon WHERE MaHD=@MaHD AND TrangThai=N'Chờ duyệt')
 BEGIN RAISERROR(N'Hóa đơn không ở trạng thái Chờ duyệt',16,1); RETURN; END
 IF EXISTS(SELECT 1 FROM ChiTietHoaDon ct JOIN HangHoa hh ON hh.MaHH=ct.MaHH WHERE ct.MaHD=@MaHD AND hh.TonKho<ct.SoLuong)
 BEGIN RAISERROR(N'Không đủ tồn kho để duyệt hóa đơn',16,1); RETURN; END
 BEGIN TRANSACTION;
 UPDATE hh SET hh.TonKho=hh.TonKho-ct.SoLuong FROM HangHoa hh JOIN ChiTietHoaDon ct ON ct.MaHH=hh.MaHH WHERE ct.MaHD=@MaHD;
 UPDATE HoaDon SET TrangThai=N'Đã duyệt',MaNVDuyet=@MaNVDuyet,NgayDuyet=GETDATE() WHERE MaHD=@MaHD;
 COMMIT TRANSACTION;
END;
GO
CREATE PROCEDURE sp_HuyHoaDon @MaHD INT,@MaNVHuy INT,@LyDoHuy NVARCHAR(300)
AS BEGIN
 DECLARE @TrangThai NVARCHAR(20);
 SELECT @TrangThai=TrangThai FROM HoaDon WHERE MaHD=@MaHD;
 IF @TrangThai IS NULL OR @TrangThai=N'Đã hủy' BEGIN RAISERROR(N'Hóa đơn không hủy được',16,1); RETURN; END
 IF @LyDoHuy IS NULL OR LTRIM(@LyDoHuy)='' BEGIN RAISERROR(N'Phải nhập lý do hủy',16,1); RETURN; END
 IF @TrangThai=N'Đã duyệt' AND NOT EXISTS(SELECT 1 FROM NhanVien WHERE MaNV=@MaNVHuy AND VaiTro=N'Chủ cửa hàng')
 BEGIN RAISERROR(N'Chỉ chủ cửa hàng được hủy hóa đơn Đã duyệt',16,1); RETURN; END
 BEGIN TRANSACTION;
 IF @TrangThai=N'Đã duyệt'
  UPDATE hh SET hh.TonKho=hh.TonKho+ct.SoLuong FROM HangHoa hh JOIN ChiTietHoaDon ct ON ct.MaHH=hh.MaHH WHERE ct.MaHD=@MaHD;
 UPDATE HoaDon SET TrangThai=N'Đã hủy',MaNVHuy=@MaNVHuy,NgayHuy=GETDATE(),LyDoHuy=@LyDoHuy WHERE MaHD=@MaHD;
 COMMIT TRANSACTION;
END;
GO
CREATE PROCEDURE sp_TraCuuHoaDon @TuKhoa NVARCHAR(100)=NULL
AS SELECT hd.MaHD,hd.NgayLap,kh.HoTen AS KhachHang,hd.TrangThai,
SUM(ct.SoLuong*ct.DonGia) AS TongTien
FROM HoaDon hd LEFT JOIN KhachHang kh ON kh.MaKH=hd.MaKH
JOIN ChiTietHoaDon ct ON ct.MaHD=hd.MaHD
WHERE @TuKhoa IS NULL OR kh.HoTen LIKE N'%'+@TuKhoa+N'%' OR CAST(hd.MaHD AS VARCHAR)=@TuKhoa
GROUP BY hd.MaHD,hd.NgayLap,kh.HoTen,hd.TrangThai;
GO
CREATE PROCEDURE sp_ThongKeDoanhThu @TuNgay DATETIME,@DenNgay DATETIME
AS SELECT SUM(ct.SoLuong*ct.DonGia) AS DoanhThu
FROM HoaDon hd JOIN ChiTietHoaDon ct ON ct.MaHD=hd.MaHD
WHERE hd.TrangThai=N'Đã duyệt' AND hd.NgayDuyet BETWEEN @TuNgay AND @DenNgay;
GO
CREATE PROCEDURE sp_CanhBaoTonKho
AS SELECT MaHH,TenHH,TonKho,TonToiThieu FROM HangHoa
WHERE DangKinhDoanh=1 AND TonKho<=TonToiThieu;
GO

SELECT 'NhanVien' AS Bang, COUNT(*) AS SoDong FROM NhanVien
UNION ALL SELECT 'LoaiHang', COUNT(*) FROM LoaiHang
UNION ALL SELECT 'KhachHang', COUNT(*) FROM KhachHang
UNION ALL SELECT 'HangHoa', COUNT(*) FROM HangHoa
UNION ALL SELECT 'HoaDon', COUNT(*) FROM HoaDon
UNION ALL SELECT 'ChiTietHoaDon', COUNT(*) FROM ChiTietHoaDon
UNION ALL SELECT 'PhieuNhap', COUNT(*) FROM PhieuNhap;

