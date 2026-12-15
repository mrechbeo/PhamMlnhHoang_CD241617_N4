USE QuanLyCaPhe;
GO



CREATE FUNCTION fn_TinhTongTienHoaDon
(
    @MaHD INT
)
RETURNS DECIMAL(18,2)
AS
BEGIN
    DECLARE @TongTien DECIMAL(18,2);

    SELECT @TongTien = SUM(ThanhTien)
    FROM CHI_TIET_HOA_DON
    WHERE MaHD = @MaHD;

    RETURN ISNULL(@TongTien, 0);
END;
GO


CREATE PROCEDURE sp_ThemHangVaoHoaDon
    @MaHD INT,
    @MaHang INT,
    @SoLuong INT,
    @GhiChu NVARCHAR(255) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        -- Kiem tra so luong
        IF @SoLuong <= 0
        BEGIN
            THROW 50001,
                N'So luong phai lon hon 0.', 1;
        END;

        -- Kiem tra hoa don
        IF NOT EXISTS (
            SELECT 1
            FROM HOA_DON
            WHERE MaHD = @MaHD
        )
        BEGIN
            THROW 50002,
                N'Hoa don khong ton tai.', 1;
        END;

        -- Kiem tra hang hoa
        IF NOT EXISTS (
            SELECT 1
            FROM HANG_HOA
            WHERE MaHang = @MaHang
        )
        BEGIN
            THROW 50003,
                N'Hang hoa khong ton tai.', 1;
        END;

        DECLARE @DonGia DECIMAL(18,2);

        SELECT @DonGia = DonGia
        FROM HANG_HOA
        WHERE MaHang = @MaHang;

        -- Neu hang hoa da co trong hoa don
        IF EXISTS (
            SELECT 1
            FROM CHI_TIET_HOA_DON
            WHERE MaHD = @MaHD
              AND MaHang = @MaHang
        )
        BEGIN
            UPDATE CHI_TIET_HOA_DON
            SET
                SoLuong = SoLuong + @SoLuong,
                DonGiaBan = @DonGia,
                ThanhTien = (SoLuong + @SoLuong) * @DonGia,
                GhiChu = @GhiChu
            WHERE MaHD = @MaHD
              AND MaHang = @MaHang;
        END
        ELSE
        BEGIN
            INSERT INTO CHI_TIET_HOA_DON
            (
                MaHD,
                MaHang,
                SoLuong,
                DonGiaBan,
                GhiChu,
                ThanhTien
            )
            VALUES
            (
                @MaHD,
                @MaHang,
                @SoLuong,
                @DonGia,
                @GhiChu,
                @SoLuong * @DonGia
            );
        END;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;
    END CATCH;
END;
GO


CREATE VIEW vw_DanhSachHoaDon
AS
SELECT
    HD.MaHD,
    HD.ThoiGianLap,

    ISNULL(KH.HoTen, N'Khách vãng lai')
        AS TenKhachHang,

    NV.HoTen AS TenNhanVien,

    HD.TongTien,
    HD.GiamGia,
    HD.ThanhTien,
    HD.PTTThanhToan,
    HD.TrangThai

FROM HOA_DON HD

LEFT JOIN KHACH_HANG KH
    ON HD.MaKH = KH.MaKH

INNER JOIN NHAN_VIEN NV
    ON HD.MaNV = NV.MaNV;
GO


CREATE TRIGGER trg_CapNhatTongTienHoaDon
ON CHI_TIET_HOA_DON
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    ;WITH HoaDonBiAnhHuong AS
    (
        SELECT MaHD FROM inserted

        UNION

        SELECT MaHD FROM deleted
    )
    UPDATE HD
    SET
        TongTien = ISNULL(T.TongTien, 0),

        ThanhTien =
            CASE
                WHEN ISNULL(T.TongTien, 0) - HD.GiamGia < 0
                    THEN 0
                ELSE ISNULL(T.TongTien, 0) - HD.GiamGia
            END

    FROM HOA_DON HD

    INNER JOIN HoaDonBiAnhHuong A
        ON HD.MaHD = A.MaHD

    OUTER APPLY
    (
        SELECT SUM(ThanhTien) AS TongTien
        FROM CHI_TIET_HOA_DON CT
        WHERE CT.MaHD = HD.MaHD
    ) T;
END;
GO


CREATE TRIGGER trg_CapNhatTongTienHoaDon
ON CHI_TIET_HOA_DON
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    ;WITH HoaDonBiAnhHuong AS
    (
        SELECT MaHD FROM inserted

        UNION

        SELECT MaHD FROM deleted
    )
    UPDATE HD
    SET
        TongTien = ISNULL(T.TongTien, 0),

        ThanhTien =
            CASE
                WHEN ISNULL(T.TongTien, 0) - HD.GiamGia < 0
                    THEN 0
                ELSE ISNULL(T.TongTien, 0) - HD.GiamGia
            END

    FROM HOA_DON HD

    INNER JOIN HoaDonBiAnhHuong A
        ON HD.MaHD = A.MaHD

    OUTER APPLY
    (
        SELECT SUM(ThanhTien) AS TongTien
        FROM CHI_TIET_HOA_DON CT
        WHERE CT.MaHD = HD.MaHD
    ) T;
END;
GO