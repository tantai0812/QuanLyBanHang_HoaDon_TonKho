USE QL_BanHang;
GO
CREATE PROCEDURE usp_LoaiHang_DanhSach AS SELECT * FROM LoaiHang;
GO
CREATE PROCEDURE usp_LoaiHang_Them @TenLoai NVARCHAR(100)
AS INSERT INTO LoaiHang(TenLoai) VALUES(@TenLoai);
GO
CREATE PROCEDURE usp_LoaiHang_Sua @MaLoai INT,@TenLoai NVARCHAR(100)
AS UPDATE LoaiHang SET TenLoai=@TenLoai WHERE MaLoai=@MaLoai;
GO
CREATE PROCEDURE usp_LoaiHang_Xoa @MaLoai INT
AS BEGIN
 IF EXISTS(SELECT 1 FROM HangHoa WHERE MaLoai=@MaLoai)
 BEGIN RAISERROR(N'Loại hàng đã có hàng hóa, không xóa được',16,1); RETURN; END
 DELETE FROM LoaiHang WHERE MaLoai=@MaLoai;
END;
GO
CREATE PROCEDURE usp_HangHoa_DanhSach
AS SELECT hh.*,lh.TenLoai FROM HangHoa hh JOIN LoaiHang lh ON lh.MaLoai=hh.MaLoai;
GO
CREATE PROCEDURE usp_HangHoa_Them @MaHH VARCHAR(20),@TenHH NVARCHAR(150),@MaLoai INT,@DonViTinh NVARCHAR(20),@DonGia DECIMAL(18,0),@TonToiThieu INT=0
AS INSERT INTO HangHoa(MaHH,TenHH,MaLoai,DonViTinh,DonGia,TonKho,TonToiThieu) VALUES(@MaHH,@TenHH,@MaLoai,@DonViTinh,@DonGia,0,@TonToiThieu);
GO
CREATE PROCEDURE usp_HangHoa_Sua @MaHH VARCHAR(20),@TenHH NVARCHAR(150),@MaLoai INT,@DonViTinh NVARCHAR(20),@DonGia DECIMAL(18,0),@TonToiThieu INT,@DangKinhDoanh BIT
AS UPDATE HangHoa SET TenHH=@TenHH,MaLoai=@MaLoai,DonViTinh=@DonViTinh,DonGia=@DonGia,TonToiThieu=@TonToiThieu,DangKinhDoanh=@DangKinhDoanh WHERE MaHH=@MaHH;
GO
CREATE PROCEDURE usp_HangHoa_Xoa @MaHH VARCHAR(20)
AS BEGIN
 IF EXISTS(SELECT 1 FROM ChiTietHoaDon WHERE MaHH=@MaHH) OR EXISTS(SELECT 1 FROM PhieuNhap WHERE MaHH=@MaHH)
 BEGIN RAISERROR(N'Hàng hóa đã có chứng từ, chỉ được ngừng kinh doanh',16,1); RETURN; END
 DELETE FROM HangHoa WHERE MaHH=@MaHH;
END;
GO
CREATE PROCEDURE usp_HangHoa_TimKiem @TuKhoa NVARCHAR(100)=NULL
AS SELECT * FROM HangHoa WHERE @TuKhoa IS NULL OR TenHH LIKE N'%'+@TuKhoa+N'%' OR MaHH LIKE '%'+@TuKhoa+'%';
GO
CREATE PROCEDURE usp_HangHoa_SapHet
AS SELECT MaHH,TenHH,TonKho,TonToiThieu FROM HangHoa WHERE DangKinhDoanh=1 AND TonKho<=TonToiThieu;
GO
CREATE PROCEDURE usp_KhachHang_TimKiem @TuKhoa NVARCHAR(100)=NULL
AS SELECT * FROM KhachHang WHERE @TuKhoa IS NULL OR HoTen LIKE N'%'+@TuKhoa+N'%' OR SDT LIKE '%'+@TuKhoa+'%';
GO
CREATE PROCEDURE usp_KhachHang_Them @HoTen NVARCHAR(100),@SDT VARCHAR(15),@DiaChi NVARCHAR(250)=NULL
AS INSERT INTO KhachHang(HoTen,SDT,DiaChi) VALUES(@HoTen,@SDT,@DiaChi);
GO
CREATE PROCEDURE usp_KhachHang_Sua @MaKH INT,@HoTen NVARCHAR(100),@SDT VARCHAR(15),@DiaChi NVARCHAR(250)=NULL
AS UPDATE KhachHang SET HoTen=@HoTen,SDT=@SDT,DiaChi=@DiaChi WHERE MaKH=@MaKH;
GO
CREATE PROCEDURE usp_KhachHang_Xoa @MaKH INT
AS BEGIN
 IF EXISTS(SELECT 1 FROM HoaDon WHERE MaKH=@MaKH)
 BEGIN RAISERROR(N'Khách hàng đã có hóa đơn, không xóa được',16,1); RETURN; END
 DELETE FROM KhachHang WHERE MaKH=@MaKH;
END;
GO
