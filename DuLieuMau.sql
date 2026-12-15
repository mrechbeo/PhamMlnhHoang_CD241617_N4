USE QuanLyCaPhe;
GO

INSERT INTO KHACH_HANG
    (HoTen, SDT, DiemTichLuy, HangTV)
VALUES
    (N'Nguyễn Văn An', '0901234567', 120, N'Trung'),
    (N'Trần Thị Bình', '0912345678', 350, N'Cao'),
    (N'Lê Minh Hoàng', '0923456789', 50, N'Thấp'),
    (N'Phạm Thu Hà', '0934567890', 600, N'Vua');
GO

INSERT INTO NHAN_VIEN
    (HoTen, GioiTinh, NgaySinh, SDT, ChucVu)
VALUES
    (N'Phạm Minh Hoàng', N'Nam', '2005-10-29', '012345670', N'Quản lý'),
    (N'Nguyễn Huy Hoàng', N'Nam', '2006-08-20', '09222222', N'Thu ngân'),
    (N'Nguyễn Thành Đạt', N'Nam', '2006-03-15', '093333333', N'Nhân viên bán hàng');
GO

INSERT INTO NHOM_HANG_HOA
    (TenNhom, MoTa)
VALUES
    (N'Cà phê', N'Các loại đồ uống từ cà phê'),
    (N'Trà', N'Các loại trà và đồ uống từ trà'),
    (N'Nước giải khát', N'Nước đóng chai và thức uống giải khát'),
    (N'Bánh ngọt', N'Các loại bánh');
GO

INSERT INTO TAI_KHOAN
    (TenDN, MatKhau, VaiTro, TrangThai, MaNV)
VALUES
    ('admin', '12345678', N'Admin', N'Online', 1),
    ('huyhoang', '87654321', N'Thu ngân', N'Online', 2),
    ('thanhdat', '69696969', N'Nhân viên', N'Online', 3);
GO

INSERT INTO CA_LAM_VIEC
    (TenCa, GioBatDau, GioKetThuc, NgayLam, MaNV)
VALUES
    (N'Ca sáng', '07:00', '12:00', '2026-12-15', 1),
    (N'Ca chiều', '12:00', '18:00', '2026-12-15', 2),
    (N'Ca tối', '18:00', '22:00', '2026-12-15', 3),
    (N'Ca sáng', '07:00', '12:00', '2026-12-16', 2),
    (N'Ca chiều', '12:00', '18:00', '2026-12-16', 1);
GO

INSERT INTO HANG_HOA
    (TenHang, DVT, DonGia, TrangThai, MaNhom)
VALUES
    (N'Cà phê sữa', N'Coc', 25000, N'Đang bán', 1),
    (N'Bạc xỉu', N'Coc', 30000, N'Đang bán', 1),
    (N'Espresso', N'Coc', 30000, N'Đang bán', 1),
    (N'Trà đào', N'Coc', 30000, N'Đang bán', 2),
    (N'Matcha latte', N'Coc', 45000, N'Đang bán', 2),
    (N'Nước lọc', N'Chai', 10000, N'Đang bán', 3),
    (N'Cheesecake', N'Cái', 30000, N'Đang bán', 4),
    (N'Tiramisu', N'Cái', 30000, N'Đang bán', 4);
GO

INSERT INTO HOA_DON
    (ThoiGianLap, TongTien, GiamGia, ThanhTien,
     PTTThanhToan, TrangThai, MaNV, MaKH)
VALUES
    ('2026-12-15 08:30:00', 125000, 5000, 120000,
     N'Tiền mặt', N'Hoàn thành', 1, 1),

    ('2026-12-15 09:15:00', 95000, 0, 95000,
     N'Chuyển khoản', N'Hoàn thành', 2, NULL),

    ('2026-12-15 14:20:00', 120000, 12000, 108000,
     N'Tiền mặt', N'Hoàn thành', 1, 2),

    ('2026-12-15 19:45:00', 60000, 0, 60000,
     N'Chuyển khoản', N'Hoàn thành', 3, NULL);
GO

INSERT INTO CHI_TIET_HOA_DON
    (MaHD, MaHang, SoLuong, DonGiaBan, GhiChu, ThanhTien)
VALUES
    -- Hoa don 1
    (1, 1, 2, 30000, N'Ít đá', 60000),
    (1, 2, 1, 35000, NULL, 35000),
    (1, 7, 1, 30000, NULL, 30000),

    -- Hoa don 2: Khach vang lai
    (2, 4, 2, 40000, N'Ít đường', 80000),
    (2, 6, 1, 15000, NULL, 15000),

    -- Hoa don 3
    (3, 3, 1, 30000, NULL, 30000),
    (3, 5, 2, 45000, N'Ít ngọt', 90000),

    -- Hoa don 4: Khach vang lai
    (4, 7, 2, 30000, NULL, 60000);
GO