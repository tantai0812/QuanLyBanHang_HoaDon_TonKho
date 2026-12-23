 
USE QL_BanHang;
GO
INSERT INTO NhanVien(HoTen,SDT,TenDangNhap,MatKhauHash,VaiTro,TrangThai) VALUES
(N'Lê Tấn Tài','0900000001','chu','8D969EEF6ECAD3C29A3A629280E686CF0C3F5D5A86AFF3CA12020C923ADC6C92',N'Chủ cửa hàng',N'Hoạt động'),
(N'Vương Thanh Tùng','0900000002','tung','8D969EEF6ECAD3C29A3A629280E686CF0C3F5D5A86AFF3CA12020C923ADC6C92',N'Bán hàng',N'Hoạt động'),
(N'Hoàng Minh Triết','0900000003','triet','8D969EEF6ECAD3C29A3A629280E686CF0C3F5D5A86AFF3CA12020C923ADC6C92',N'Bán hàng',N'Khóa');
GO
INSERT INTO LoaiHang(TenLoai) VALUES (N'Áo'),(N'Quần'),(N'Váy đầm'),(N'Áo khoác'),(N'Phụ kiện');
GO
INSERT INTO KhachHang(HoTen,SDT,DiaChi) VALUES
(N'Nguyễn Văn An','0901000001',N'Hai Bà Trưng, Hà Nội'),
(N'Trần Thị Bình','0901000002',N'Đống Đa, Hà Nội'),
(N'Lê Văn Cường','0901000003',N'Hoàn Kiếm, Hà Nội'),
(N'Phạm Thị Dung','0901000004',N'Cầu Giấy, Hà Nội'),
(N'Hoàng Văn Em','0901000005',N'Thanh Xuân, Hà Nội'),
(N'Vũ Thị Phương','0901000006',N'Ba Đình, Hà Nội'),
(N'Đặng Văn Giang','0901000007',N'Long Biên, Hà Nội'),
(N'Bùi Thị Hà','0901000008',N'Hà Đông, Hà Nội'),
(N'Ngô Văn Hùng','0901000009',N'Tây Hồ, Hà Nội'),
(N'Đỗ Thị Lan','0901000010',N'Hoàng Mai, Hà Nội');
GO
INSERT INTO HangHoa(MaHH,TenHH,MaLoai,DonViTinh,DonGia,TonKho,TonToiThieu,DangKinhDoanh) VALUES
('AT001',N'Áo thun trắng size M',1,N'Cái',149000,20,5,1),
('AT002',N'Áo thun trắng size L',1,N'Cái',149000,15,5,1),
('AT003',N'Áo thun đen size M',1,N'Cái',159000,3,5,1),
('SM001',N'Sơ mi xanh size M',1,N'Cái',279000,12,4,1),
('SM002',N'Sơ mi trắng size L',1,N'Cái',279000,0,4,0),
('QJ001',N'Quần jean xanh size 30',2,N'Chiếc',399000,18,5,1),
('QJ002',N'Quần jean xanh size 32',2,N'Chiếc',399000,10,5,1),
('QK001',N'Quần kaki đen size 30',2,N'Chiếc',329000,8,4,1),
('QS001',N'Quần short be size M',2,N'Chiếc',199000,2,5,1),
('QV001',N'Quần vải xám size L',2,N'Chiếc',299000,9,4,1),
('VH001',N'Váy hoa size S',3,N'Chiếc',349000,7,3,1),
('VH002',N'Váy hoa size M',3,N'Chiếc',349000,6,3,1),
('VD001',N'Váy đen dự tiệc size M',3,N'Chiếc',549000,4,2,1),
('VD002',N'Đầm suông hồng size L',3,N'Chiếc',429000,0,2,0),
('AK001',N'Áo khoác jean size M',4,N'Cái',499000,11,4,1),
('AK002',N'Áo khoác gió đen size L',4,N'Cái',379000,14,4,1),
('AK003',N'Áo hoodie xám size M',4,N'Cái',319000,1,5,1),
('AK004',N'Áo len cổ tròn size M',4,N'Cái',359000,9,4,1),
('PK001',N'Mũ lưỡi trai đen',5,N'Cái',99000,25,8,1),
('PK002',N'Thắt lưng da nâu',5,N'Chiếc',179000,13,5,1),
('PK003',N'Khăn quàng cổ be',5,N'Chiếc',129000,16,5,1),
('PK004',N'Tất cổ cao trắng',5,N'Đôi',39000,50,15,1),
('BO001',N'Bộ đồ ngủ cotton size M',1,N'Bộ',259000,10,4,1),
('BO002',N'Bộ thể thao đen size L',1,N'Bộ',389000,5,4,1);
GO
INSERT INTO PhieuNhap(MaHH,SoLuong,DonGiaNhap,MaNV,NhaCungCap) VALUES
('AT001',30,90000,1,N'Xưởng may Hà Nội'),('QJ001',25,240000,1,N'Xưởng may Hà Nội'),('VH001',12,200000,1,N'Chợ Ninh Hiệp'),('AK001',15,300000,1,N'Chợ Ninh Hiệp'),('PK001',40,50000,1,N'Phụ kiện Minh Anh'),('AT003',10,95000,1,N'Xưởng may Hà Nội');
GO
INSERT INTO HoaDon(NgayLap,MaKH,MaNVLap,TrangThai,MaNVDuyet,NgayDuyet,MaNVHuy,NgayHuy,LyDoHuy) VALUES
('2026-12-01 09:00',2,2,N'Đã duyệt',1,'2026-12-01 09:30',NULL,NULL,NULL),
('2026-12-02 09:00',3,3,N'Đã duyệt',1,'2026-12-02 09:30',NULL,NULL,NULL),
('2026-12-03 09:00',4,2,N'Đã duyệt',1,'2026-12-03 09:30',NULL,NULL,NULL),
('2026-12-04 09:00',NULL,3,N'Đã duyệt',1,'2026-12-04 09:30',NULL,NULL,NULL),
('2026-12-05 09:00',6,2,N'Đã duyệt',1,'2026-12-05 09:30',NULL,NULL,NULL),
('2026-12-06 09:00',7,3,N'Đã duyệt',1,'2026-12-06 09:30',NULL,NULL,NULL),
('2026-12-07 09:00',8,2,N'Đã duyệt',1,'2026-12-07 09:30',NULL,NULL,NULL),
('2026-12-08 09:00',NULL,3,N'Đã duyệt',1,'2026-12-08 09:30',NULL,NULL,NULL),
('2026-12-09 09:00',10,2,N'Đã duyệt',1,'2026-12-09 09:30',NULL,NULL,NULL),
('2026-12-10 09:00',1,3,N'Đã duyệt',1,'2026-12-10 09:30',NULL,NULL,NULL),
('2026-12-11 10:00',2,2,N'Chờ duyệt',NULL,NULL,NULL,NULL,NULL),
('2026-12-12 10:00',NULL,3,N'Chờ duyệt',NULL,NULL,NULL,NULL,NULL),
('2026-12-13 10:00',4,2,N'Chờ duyệt',NULL,NULL,NULL,NULL,NULL),
('2026-12-14 10:00',5,3,N'Chờ duyệt',NULL,NULL,NULL,NULL,NULL),
('2026-12-15 11:00',6,2,N'Đã hủy',1,'2026-12-15 11:30',1,'2026-12-15 15:00',N'Khách trả hàng'),
('2026-12-16 11:00',NULL,3,N'Đã hủy',1,'2026-12-16 11:30',1,'2026-12-16 15:00',N'Khách trả hàng'),
('2026-12-17 11:00',8,2,N'Đã hủy',NULL,NULL,2,'2026-12-17 11:20',N'Nhập nhầm size'),
('2026-12-18 11:00',9,3,N'Đã hủy',NULL,NULL,2,'2026-12-18 11:20',N'Nhập nhầm size');
GO
INSERT INTO ChiTietHoaDon(MaHD,MaHH,SoLuong,DonGia) VALUES
(1,'AT002',2,149000),
(2,'AT003',1,159000),
(3,'SM001',2,279000),
(3,'QV001',1,299000),
(4,'QJ001',1,399000),
(5,'QJ002',2,399000),
(6,'QK001',1,329000),
(6,'VD001',1,549000),
(7,'QS001',2,199000),
(8,'QV001',1,299000),
(9,'VH001',2,349000),
(9,'AK003',1,319000),
(10,'VH002',1,349000),
(11,'VD001',2,549000),
(12,'AK001',1,499000),
(12,'PK002',1,179000),
(13,'AK002',2,379000),
(14,'AK003',1,319000),
(15,'AK004',2,359000),
(15,'BO001',1,259000),
(16,'PK001',1,99000),
(17,'PK002',2,179000),
(18,'PK003',1,129000),
(18,'AT002',1,149000);
GO
