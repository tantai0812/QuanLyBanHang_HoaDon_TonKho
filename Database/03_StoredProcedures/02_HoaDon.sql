USE QL_BanHang;
GO
CREATE PROCEDURE usp_HoaDon_Them @MaKH INT=NULL,@MaNVLap INT,@GhiChu NVARCHAR(300)=NULL
AS BEGIN
 INSERT INTO HoaDon(MaKH,MaNVLap,GhiChu) VALUES(@MaKH,@MaNVLap,@GhiChu);
 SELECT SCOPE_IDENTITY() AS MaHD;
END;
GO
CREATE PROCEDURE usp_ChiTietHoaDon_Them @MaHD INT,@MaHH VARCHAR(20),@SoLuong INT
AS BEGIN
 IF @SoLuong<=0 BEGIN RAISERROR(N'Số lượng phải lớn hơn 0',16,1); RETURN; END
 IF NOT EXISTS(SELECT 1 FROM HoaDon WHERE MaHD=@MaHD AND TrangThai=N'Chờ duyệt')
 BEGIN RAISERROR(N'Chỉ thêm hàng vào hóa đơn Chờ duyệt',16,1); RETURN; END
 DECLARE @DonGia DECIMAL(18,0);
 SELECT @DonGia=DonGia FROM HangHoa WHERE MaHH=@MaHH AND DangKinhDoanh=1;
 IF @DonGia IS NULL BEGIN RAISERROR(N'Mặt hàng không tồn tại hoặc đã ngừng kinh doanh',16,1); RETURN; END
 INSERT INTO ChiTietHoaDon(MaHD,MaHH,SoLuong,DonGia) VALUES(@MaHD,@MaHH,@SoLuong,@DonGia);
END;
GO
CREATE PROCEDURE usp_HoaDon_Sua @MaHD INT,@MaKH INT=NULL,@GhiChu NVARCHAR(300)=NULL
AS BEGIN
 IF NOT EXISTS(SELECT 1 FROM HoaDon WHERE MaHD=@MaHD AND TrangThai=N'Chờ duyệt')
 BEGIN RAISERROR(N'Chỉ sửa được hóa đơn Chờ duyệt',16,1); RETURN; END
 UPDATE HoaDon SET MaKH=@MaKH,GhiChu=@GhiChu WHERE MaHD=@MaHD;
END;
GO
CREATE PROCEDURE usp_HoaDon_Duyet @MaHD INT,@MaNVDuyet INT
AS BEGIN
 IF NOT EXISTS(SELECT 1 FROM NhanVien WHERE MaNV=@MaNVDuyet AND VaiTro=N'Chủ cửa hàng' AND TrangThai=N'Hoạt động')
 BEGIN RAISERROR(N'Chỉ chủ cửa hàng được duyệt hóa đơn',16,1); RETURN; END
 IF NOT EXISTS(SELECT 1 FROM HoaDon WHERE MaHD=@MaHD AND TrangThai=N'Chờ duyệt')
 BEGIN RAISERROR(N'Hóa đơn không ở trạng thái Chờ duyệt',16,1); RETURN; END
 IF NOT EXISTS(SELECT 1 FROM ChiTietHoaDon WHERE MaHD=@MaHD)
 BEGIN RAISERROR(N'Hóa đơn chưa có mặt hàng, không duyệt được',16,1); RETURN; END
 IF EXISTS(SELECT 1 FROM ChiTietHoaDon ct JOIN HangHoa hh ON hh.MaHH=ct.MaHH WHERE ct.MaHD=@MaHD AND hh.TonKho<ct.SoLuong)
 BEGIN RAISERROR(N'Không đủ tồn kho để duyệt hóa đơn',16,1); RETURN; END
 SET XACT_ABORT ON;
 BEGIN TRY
  BEGIN TRANSACTION;
  UPDATE hh SET hh.TonKho=hh.TonKho-ct.SoLuong FROM HangHoa hh JOIN ChiTietHoaDon ct ON ct.MaHH=hh.MaHH WHERE ct.MaHD=@MaHD;
  UPDATE HoaDon SET TrangThai=N'Đã duyệt',MaNVDuyet=@MaNVDuyet,NgayDuyet=GETDATE() WHERE MaHD=@MaHD;
  COMMIT TRANSACTION;
 END TRY
 BEGIN CATCH IF @@TRANCOUNT>0 ROLLBACK TRANSACTION; THROW; END CATCH
END;
GO
CREATE PROCEDURE usp_HoaDon_Huy @MaHD INT,@MaNVHuy INT,@LyDoHuy NVARCHAR(300)
AS BEGIN
 DECLARE @TrangThai NVARCHAR(20);
 SELECT @TrangThai=TrangThai FROM HoaDon WHERE MaHD=@MaHD;
 IF @TrangThai IS NULL OR @TrangThai=N'Đã hủy' BEGIN RAISERROR(N'Hóa đơn không hủy được',16,1); RETURN; END
 IF @LyDoHuy IS NULL OR LTRIM(@LyDoHuy)='' BEGIN RAISERROR(N'Phải nhập lý do hủy',16,1); RETURN; END
 IF @TrangThai=N'Đã duyệt' AND NOT EXISTS(SELECT 1 FROM NhanVien WHERE MaNV=@MaNVHuy AND VaiTro=N'Chủ cửa hàng' AND TrangThai=N'Hoạt động')
 BEGIN RAISERROR(N'Chỉ chủ cửa hàng được hủy hóa đơn Đã duyệt',16,1); RETURN; END
 SET XACT_ABORT ON;
 BEGIN TRY
  BEGIN TRANSACTION;
  IF @TrangThai=N'Đã duyệt'
   UPDATE hh SET hh.TonKho=hh.TonKho+ct.SoLuong FROM HangHoa hh JOIN ChiTietHoaDon ct ON ct.MaHH=hh.MaHH WHERE ct.MaHD=@MaHD;
  UPDATE HoaDon SET TrangThai=N'Đã hủy',MaNVHuy=@MaNVHuy,NgayHuy=GETDATE(),LyDoHuy=@LyDoHuy WHERE MaHD=@MaHD;
  COMMIT TRANSACTION;
 END TRY
 BEGIN CATCH IF @@TRANCOUNT>0 ROLLBACK TRANSACTION; THROW; END CATCH
END;
GO
CREATE PROCEDURE usp_HoaDon_TimKiem @TuKhoa NVARCHAR(100)=NULL
AS SELECT hd.MaHD,hd.NgayLap,kh.HoTen AS KhachHang,hd.TrangThai,ISNULL(SUM(ct.SoLuong*ct.DonGia),0) AS TongTien
FROM HoaDon hd LEFT JOIN KhachHang kh ON kh.MaKH=hd.MaKH
LEFT JOIN ChiTietHoaDon ct ON ct.MaHD=hd.MaHD
WHERE @TuKhoa IS NULL OR kh.HoTen LIKE N'%'+@TuKhoa+N'%' OR CAST(hd.MaHD AS VARCHAR)=@TuKhoa
GROUP BY hd.MaHD,hd.NgayLap,kh.HoTen,hd.TrangThai;
GO
CREATE PROCEDURE usp_HoaDon_LayChiTiet @MaHD INT
AS SELECT ct.MaHH,hh.TenHH,ct.SoLuong,ct.DonGia,ct.SoLuong*ct.DonGia AS ThanhTien
FROM ChiTietHoaDon ct JOIN HangHoa hh ON hh.MaHH=ct.MaHH WHERE ct.MaHD=@MaHD;
GO
