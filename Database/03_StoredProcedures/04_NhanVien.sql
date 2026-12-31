USE QL_BanHang;
GO
CREATE PROCEDURE usp_NhanVien_DangNhap @TenDangNhap VARCHAR(50),@MatKhauHash CHAR(64)
AS SELECT MaNV,HoTen,VaiTro FROM NhanVien
WHERE TenDangNhap=@TenDangNhap AND MatKhauHash=@MatKhauHash AND TrangThai=N'Hoạt động';
GO
CREATE PROCEDURE usp_NhanVien_DoiMatKhau @MaNV INT,@MatKhauCu CHAR(64),@MatKhauMoi CHAR(64)
AS BEGIN
 IF NOT EXISTS(SELECT 1 FROM NhanVien WHERE MaNV=@MaNV AND MatKhauHash=@MatKhauCu AND TrangThai=N'Hoạt động')
 BEGIN RAISERROR(N'Mật khẩu cũ không đúng',16,1); RETURN; END
 UPDATE NhanVien SET MatKhauHash=@MatKhauMoi WHERE MaNV=@MaNV;
END;
GO
CREATE PROCEDURE usp_NhanVien_DatLaiMatKhau @MaNVChu INT,@MaNV INT,@MatKhauMoi CHAR(64)
AS BEGIN
 IF NOT EXISTS(SELECT 1 FROM NhanVien WHERE MaNV=@MaNVChu AND VaiTro=N'Chủ cửa hàng' AND TrangThai=N'Hoạt động')
 BEGIN RAISERROR(N'Chỉ chủ cửa hàng được đặt lại mật khẩu',16,1); RETURN; END
 UPDATE NhanVien SET MatKhauHash=@MatKhauMoi WHERE MaNV=@MaNV;
END;
GO
CREATE PROCEDURE usp_NhanVien_DanhSach
AS SELECT MaNV,HoTen,SDT,TenDangNhap,VaiTro,TrangThai FROM NhanVien;
GO
CREATE PROCEDURE usp_NhanVien_Them @HoTen NVARCHAR(100),@SDT VARCHAR(15)=NULL,@TenDangNhap VARCHAR(50),@MatKhauHash CHAR(64),@VaiTro NVARCHAR(20)
AS INSERT INTO NhanVien(HoTen,SDT,TenDangNhap,MatKhauHash,VaiTro) VALUES(@HoTen,@SDT,@TenDangNhap,@MatKhauHash,@VaiTro);
GO
CREATE PROCEDURE usp_NhanVien_Sua @MaNV INT,@HoTen NVARCHAR(100),@SDT VARCHAR(15)=NULL,@VaiTro NVARCHAR(20),@TrangThai NVARCHAR(20)
AS UPDATE NhanVien SET HoTen=@HoTen,SDT=@SDT,VaiTro=@VaiTro,TrangThai=@TrangThai WHERE MaNV=@MaNV;
GO
