-- =============================================================================
-- Migration 011: Nâng cấp Bảng DuDoanHuyPhong_AI (Mô hình AI 10 Yếu Tố XAI v2.0)
-- 1. Mở rộng cột XacSuatHuyPhong từ DECIMAL(5,4) sang DECIMAL(5,2) (0.00 - 100.00%)
--    để khắc phục triệt để lỗi Arithmetic Overflow khi lưu phần trăm xác suất hủy.
-- 2. Chuẩn hóa dữ liệu cũ (< 1.0) sang thang phần trăm (0 - 100).
-- 3. Nạp bổ sung các kịch bản đặt phòng đa chi nhánh phục vụ đánh giá rủi ro hủy.
-- =============================================================================
USE [DACN];
GO

-- 1. Mở rộng kiểu dữ liệu cột XacSuatHuyPhong sang DECIMAL(5,2)
IF EXISTS (
    SELECT 1 FROM sys.columns 
    WHERE object_id = OBJECT_ID(N'[dbo].[DuDoanHuyPhong_AI]') AND name = N'XacSuatHuyPhong'
)
BEGIN
    ALTER TABLE [dbo].[DuDoanHuyPhong_AI] ALTER COLUMN [XacSuatHuyPhong] DECIMAL(5, 2) NOT NULL;
END
GO

-- 2. Chuẩn hóa dữ liệu tỷ lệ cũ (0.1200 -> 12.00, 0.7850 -> 78.50)
UPDATE [dbo].[DuDoanHuyPhong_AI]
SET [XacSuatHuyPhong] = [XacSuatHuyPhong] * 100.0
WHERE [XacSuatHuyPhong] > 0 AND [XacSuatHuyPhong] <= 1.0;
GO

-- 3. Nạp các đơn đặt phòng mẫu đa kịch bản (Cao / Trung bình / Thấp) trên các chi nhánh
DECLARE @LpDaNang INT = (SELECT TOP 1 [MaID] FROM [dbo].[LoaiPhong] WHERE [MaChiNhanh] = 1 ORDER BY [MaID]);
DECLARE @LpPhuQuoc INT = (SELECT TOP 1 [MaID] FROM [dbo].[LoaiPhong] WHERE [MaChiNhanh] = 2 ORDER BY [MaID]);
DECLARE @LpDaLat INT = (SELECT TOP 1 [MaID] FROM [dbo].[LoaiPhong] WHERE [MaChiNhanh] = 3 ORDER BY [MaID]);
DECLARE @LpVungTau INT = (SELECT TOP 1 [MaID] FROM [dbo].[LoaiPhong] WHERE [MaChiNhanh] = 4 ORDER BY [MaID]);

IF @LpPhuQuoc IS NULL SET @LpPhuQuoc = @LpDaNang;
IF @LpDaLat IS NULL SET @LpDaLat = @LpDaNang;
IF @LpVungTau IS NULL SET @LpVungTau = @LpDaNang;

-- Kịch bản 1: Đơn OTA Phú Quốc đặt xa 28 ngày, chưa đặt cọc, giá trị lớn (Nguy cơ hủy CAO)
IF NOT EXISTS (SELECT 1 FROM [dbo].[DatPhong] WHERE [MaDatPhong] = N'BK-20261123-OTA01')
BEGIN
    INSERT INTO [dbo].[DatPhong] (
        [MaDatPhong], [MaChiNhanh], [MaNguoiDung], [TenKhach], [SDTKhach], [EmailKhach],
        [KenhDatPhong], [TrangThai], [TongTien], [TienDatCoc], [GhiChu], [NgayTao], [NgayCapNhat]
    ) VALUES (
        N'BK-20261123-OTA01', 2, NULL, N'Trần Minh Hoàng (OTA Booking)', '0918223344', 'hoang.ota@gmail.com',
        'ota', N'Pending', 7500000.00, 0.00, N'Khách đặt qua kênh OTA giữ chỗ kỳ nghỉ dài ngày tại Phú Quốc, chưa thanh toán cọc',
        DATEADD(DAY, -2, GETDATE()), GETDATE()
    );

    DECLARE @NewBk1 INT = SCOPE_IDENTITY();
    INSERT INTO [dbo].[ChiTietDatPhong] ([MaDatPhong], [MaLoaiPhong], [NgayNhanPhongDuKien], [NgayTraPhongDuKien], [GiaMoiDem], [TrangThai])
    VALUES (@NewBk1, @LpPhuQuoc, DATEADD(DAY, 26, GETDATE()), DATEADD(DAY, 31, GETDATE()), 1500000.00, N'Pending');

    INSERT INTO [dbo].[HoaDon] ([MaDatPhong], [TongTienPhong], [TongTienDichVu], [TienGiamGia], [TienThue], [TienPhuThu], [TongThanhToan], [TrangThai], [NgayTao])
    VALUES (@NewBk1, 7500000.00, 0, 0, 0, 0, 7500000.00, N'Pending', GETDATE());
END

-- Kịch bản 2: Đơn Điện thoại Đà Lạt của khách từng có lịch sử hủy đơn (MaNguoiDung = 7), chưa thu cọc (Nguy cơ hủy CAO)
IF NOT EXISTS (SELECT 1 FROM [dbo].[DatPhong] WHERE [MaDatPhong] = N'BK-20261123-PHN02')
BEGIN
    INSERT INTO [dbo].[DatPhong] (
        [MaDatPhong], [MaChiNhanh], [MaNguoiDung], [TenKhach], [SDTKhach], [EmailKhach],
        [KenhDatPhong], [TrangThai], [TongTien], [TienDatCoc], [GhiChu], [NgayTao], [NgayCapNhat]
    ) VALUES (
        N'BK-20261123-PHN02', 3, 7, N'Đặng Thị Bích', '0905789012', 'customer2@gmail.com',
        'phone', N'Pending', 3000000.00, 0.00, N'Đặt qua điện thoại 2 phòng cuối tuần tại Đà Lạt, hẹn chuyển khoản cọc sau',
        DATEADD(DAY, -1, GETDATE()), GETDATE()
    );

    DECLARE @NewBk2 INT = SCOPE_IDENTITY();
    INSERT INTO [dbo].[ChiTietDatPhong] ([MaDatPhong], [MaLoaiPhong], [NgayNhanPhongDuKien], [NgayTraPhongDuKien], [GiaMoiDem], [TrangThai])
    VALUES 
    (@NewBk2, @LpDaLat, DATEADD(DAY, 16, GETDATE()), DATEADD(DAY, 18, GETDATE()), 750000.00, N'Pending'),
    (@NewBk2, @LpDaLat, DATEADD(DAY, 16, GETDATE()), DATEADD(DAY, 18, GETDATE()), 750000.00, N'Pending');

    INSERT INTO [dbo].[HoaDon] ([MaDatPhong], [TongTienPhong], [TongTienDichVu], [TienGiamGia], [TienThue], [TienPhuThu], [TongThanhToan], [TrangThai], [NgayTao])
    VALUES (@NewBk2, 3000000.00, 0, 0, 0, 0, 3000000.00, N'Pending', GETDATE());
END

-- Kịch bản 3: Đơn Web Vũng Tàu đặt xa 18 ngày, chưa thu cọc nhưng khách đã liên kết tài khoản (Nguy cơ TRUNG BÌNH)
IF NOT EXISTS (SELECT 1 FROM [dbo].[DatPhong] WHERE [MaDatPhong] = N'BK-20261123-WEB03')
BEGIN
    INSERT INTO [dbo].[DatPhong] (
        [MaDatPhong], [MaChiNhanh], [MaNguoiDung], [TenKhach], [SDTKhach], [EmailKhach],
        [KenhDatPhong], [TrangThai], [TongTien], [TienDatCoc], [GhiChu], [NgayTao], [NgayCapNhat]
    ) VALUES (
        N'BK-20261123-WEB03', 4, 6, N'Lê Quốc Bảo (Vũng Tàu Weekend)', '0938112233', 'quocbao.vt@gmail.com',
        'web', N'Confirmed', 1950000.00, 585000.00, N'Nghỉ dưỡng cuối tuần tại Vũng Tàu, xin xếp phòng tầng cao hướng biển',
        DATEADD(DAY, -3, GETDATE()), GETDATE()
    );

    DECLARE @NewBk3 INT = SCOPE_IDENTITY();
    INSERT INTO [dbo].[ChiTietDatPhong] ([MaDatPhong], [MaLoaiPhong], [NgayNhanPhongDuKien], [NgayTraPhongDuKien], [GiaMoiDem], [TrangThai])
    VALUES (@NewBk3, @LpVungTau, DATEADD(DAY, 18, GETDATE()), DATEADD(DAY, 21, GETDATE()), 650000.00, N'Pending');

    INSERT INTO [dbo].[HoaDon] ([MaDatPhong], [TongTienPhong], [TongTienDichVu], [TienGiamGia], [TienThue], [TienPhuThu], [TongThanhToan], [TrangThai], [NgayTao])
    VALUES (@NewBk3, 1950000.00, 0, 0, 0, 0, 1950000.00, N'Pending', GETDATE());
END
GO

-- 4. Đảm bảo Chi nhánh 4 (Vũng Tàu), Chi nhánh 5 (Củ Chi), Chi nhánh 6 (Hải Phòng) đều có Hạng phòng (LoaiPhong) và Phòng (Phong) riêng biệt để đặt phòng trực tuyến
IF EXISTS (SELECT 1 FROM [dbo].[ChiNhanh] WHERE [MaID] = 4)
   AND NOT EXISTS (SELECT 1 FROM [dbo].[LoaiPhong] WHERE [MaChiNhanh] = 4)
BEGIN
    INSERT INTO [dbo].[LoaiPhong] (
        [Ten], [DuongDanRutGon], [GiaCoBan], [SoNguoiLonToiDa], [SoTreEmToiDa],
        [DienTich_m2], [LoaiGiuong], [HuongNhin], [MoTa], [NoiDung],
        [DangHoatDong], [NgayTao], [MaChiNhanh]
    ) VALUES (
        N'GrandStay Superior Ocean View Vũng Tàu', 'grandstay-superior-ocean-view-vungtau',
        650000, 2, 1, 36, N'1 Giường King', N'Hướng biển Bãi Sau Thùy Vân',
        N'Ban công đón gió biển Bãi Sau Vũng Tàu, cách bãi tắm 1 phút đi bộ, cực hợp nghỉ dưỡng cuối tuần gần TP.HCM.',
        N'Phòng nghỉ hướng biển Vũng Tàu đầy đủ tiện nghi cao cấp.',
        1, GETDATE(), 4
    );
    DECLARE @NewLpVt INT = SCOPE_IDENTITY();
    UPDATE [dbo].[Phong] SET [MaLoaiPhong] = @NewLpVt WHERE [MaChiNhanh] = 4;
END

IF EXISTS (SELECT 1 FROM [dbo].[ChiNhanh] WHERE [MaID] = 5)
   AND NOT EXISTS (SELECT 1 FROM [dbo].[LoaiPhong] WHERE [MaChiNhanh] = 5)
BEGIN
    INSERT INTO [dbo].[LoaiPhong] (
        [Ten], [DuongDanRutGon], [GiaCoBan], [SoNguoiLonToiDa], [SoTreEmToiDa],
        [DienTich_m2], [LoaiGiuong], [HuongNhin], [MoTa], [NoiDung],
        [DangHoatDong], [NgayTao], [MaChiNhanh]
    ) VALUES (
        N'Phòng Nghỉ Sinh Thái Củ Chi Eco', 'phong-nghi-sinh-thai-cu-chi-eco',
        450000, 2, 1, 30, N'1 Giường Queen', N'Hướng vườn cây xanh mát',
        N'Không gian sinh thái xanh mát tại An Nhơn Tây, Củ Chi, gần Địa đạo Bến Dược, lý tưởng cho chuyến dã ngoại cuối tuần.',
        N'Phòng nghỉ sinh thái yên tĩnh, thoáng đãng tại Củ Chi.',
        1, GETDATE(), 5
    );
    DECLARE @NewLpCc INT = SCOPE_IDENTITY();
    UPDATE [dbo].[Phong] SET [MaLoaiPhong] = @NewLpCc WHERE [MaChiNhanh] = 5;
    IF NOT EXISTS (SELECT 1 FROM [dbo].[Phong] WHERE [MaChiNhanh] = 5 AND [SoPhong] = 'CC-102')
        INSERT INTO [dbo].[Phong] ([MaLoaiPhong], [SoPhong], [Tang], [TrangThai], [TrangThaiVeSinh], [NgayTao], [MaChiNhanh])
        VALUES (@NewLpCc, 'CC-102', 1, 'Available', 'Clean', GETDATE(), 5);
END

IF EXISTS (SELECT 1 FROM [dbo].[ChiNhanh] WHERE [MaID] = 6)
   AND NOT EXISTS (SELECT 1 FROM [dbo].[LoaiPhong] WHERE [MaChiNhanh] = 6)
BEGIN
    INSERT INTO [dbo].[LoaiPhong] (
        [Ten], [DuongDanRutGon], [GiaCoBan], [SoNguoiLonToiDa], [SoTreEmToiDa],
        [DienTich_m2], [LoaiGiuong], [HuongNhin], [MoTa], [NoiDung],
        [DangHoatDong], [NgayTao], [MaChiNhanh]
    ) VALUES (
        N'Deluxe Port City View Hải Phòng', 'deluxe-port-city-view-haiphong',
        900000, 2, 1, 38, N'1 Giường King', N'Hướng trung tâm Thành phố Cảng',
        N'Phòng nghỉ sang trọng ngay trung tâm TP. Hải Phòng, thuận tiện trải nghiệm Food Tour Đất Cảng và đi đảo Cát Bà.',
        N'Không gian hiện đại, tiện nghi chuẩn 4 sao tại Hải Phòng.',
        1, GETDATE(), 6
    );
    DECLARE @NewLpHp INT = SCOPE_IDENTITY();
    IF NOT EXISTS (SELECT 1 FROM [dbo].[Phong] WHERE [MaChiNhanh] = 6 AND [SoPhong] = 'HP-101')
        INSERT INTO [dbo].[Phong] ([MaLoaiPhong], [SoPhong], [Tang], [TrangThai], [TrangThaiVeSinh], [NgayTao], [MaChiNhanh])
        VALUES (@NewLpHp, 'HP-101', 1, 'Available', 'Clean', GETDATE(), 6);
    IF NOT EXISTS (SELECT 1 FROM [dbo].[Phong] WHERE [MaChiNhanh] = 6 AND [SoPhong] = 'HP-102')
        INSERT INTO [dbo].[Phong] ([MaLoaiPhong], [SoPhong], [Tang], [TrangThai], [TrangThaiVeSinh], [NgayTao], [MaChiNhanh])
        VALUES (@NewLpHp, 'HP-102', 1, 'Available', 'Clean', GETDATE(), 6);
END
GO

-- 5. Chuẩn hóa Unicode tiếng Việt (tự sửa lỗi mojibake nếu từng chạy sqlcmd thiếu -f 65001)
UPDATE [dbo].[LoaiPhong]
SET [Ten] = N'GrandStay Suite Family Resort',
    [LoaiGiuong] = N'2 Giường King',
    [HuongNhin] = N'Hướng biển hoàng hôn',
    [MoTa] = N'Không gian 65m² với 2 phòng ngủ riêng biệt, hồ bơi vô cực ngắm hoàng hôn biển đảo Phú Quốc.',
    [NoiDung] = N'Trải nghiệm đẳng cấp nghỉ dưỡng biển đảo tại Phú Quốc với đầy đủ tiện nghi 5 sao.'
WHERE [DuongDanRutGon] = 'grandstay-suite-family-resort-phuquoc' OR [MaID] = 6;

UPDATE [dbo].[LoaiPhong]
SET [Ten] = N'Pine Hill Retreat Superior',
    [LoaiGiuong] = N'1 Giường Queen gỗ sồi',
    [HuongNhin] = N'Hướng thung lũng đồi thông',
    [MoTa] = N'Phòng gỗ ấm áp nhìn ra thung lũng thông xanh mướt, yên tĩnh tuyệt đối để nghỉ ngơi đọc sách và săn mây.',
    [NoiDung] = N'Nghỉ dưỡng chữa lành tại vùng đồi thông Đà Lạt mộng mơ.'
WHERE [DuongDanRutGon] = 'pine-hill-retreat-superior-dalat' OR [MaID] = 7;

UPDATE [dbo].[LoaiPhong]
SET [Ten] = N'GrandStay Superior Ocean View Vũng Tàu',
    [LoaiGiuong] = N'1 Giường King',
    [HuongNhin] = N'Hướng biển Bãi Sau Thùy Vân',
    [MoTa] = N'Ban công đón gió biển Bãi Sau Vũng Tàu, cách bãi tắm 1 phút đi bộ, cực hợp nghỉ dưỡng cuối tuần gần TP.HCM.',
    [NoiDung] = N'Phòng nghỉ hướng biển Vũng Tàu đầy đủ tiện nghi cao cấp.'
WHERE [DuongDanRutGon] = 'grandstay-superior-ocean-view-vungtau' OR [MaID] = 8;

UPDATE [dbo].[LoaiPhong]
SET [Ten] = N'Phòng Nghỉ Sinh Thái Củ Chi Eco',
    [LoaiGiuong] = N'1 Giường Queen',
    [HuongNhin] = N'Hướng vườn cây xanh mát',
    [MoTa] = N'Không gian sinh thái xanh mát tại An Nhơn Tây, Củ Chi, gần Địa đạo Bến Dược, lý tưởng cho chuyến dã ngoại cuối tuần.',
    [NoiDung] = N'Phòng nghỉ sinh thái yên tĩnh, thoáng đãng tại Củ Chi.'
WHERE [DuongDanRutGon] = 'phong-nghi-sinh-thai-cu-chi-eco' OR [MaID] = 9;

UPDATE [dbo].[LoaiPhong]
SET [Ten] = N'Deluxe Port City View Hải Phòng',
    [LoaiGiuong] = N'1 Giường King',
    [HuongNhin] = N'Hướng trung tâm Thành phố Cảng',
    [MoTa] = N'Phòng nghỉ sang trọng ngay trung tâm TP. Hải Phòng, thuận tiện trải nghiệm Food Tour Đất Cảng và đi đảo Cát Bà.',
    [NoiDung] = N'Không gian hiện đại, tiện nghi chuẩn 4 sao tại Hải Phòng.'
WHERE [DuongDanRutGon] = 'deluxe-port-city-view-haiphong' OR [MaID] = 10;

UPDATE [dbo].[DatPhong]
SET [TenKhach] = N'Trần Minh Hoàng (OTA Booking)',
    [GhiChu] = N'Khách đặt qua kênh OTA giữ chỗ kỳ nghỉ dài ngày tại Phú Quốc, chưa thanh toán cọc'
WHERE [MaDatPhong] = N'BK-20261123-OTA01';

UPDATE [dbo].[DatPhong]
SET [TenKhach] = N'Đặng Thị Bích',
    [GhiChu] = N'Đặt qua điện thoại 2 phòng cuối tuần tại Đà Lạt, hẹn chuyển khoản cọc sau'
WHERE [MaDatPhong] = N'BK-20261123-PHN02';

UPDATE [dbo].[DatPhong]
SET [TenKhach] = N'Lê Quốc Bảo (Vũng Tàu Weekend)',
    [GhiChu] = N'Nghỉ dưỡng cuối tuần tại Vũng Tàu, xin xếp phòng tầng cao hướng biển'
WHERE [MaDatPhong] = N'BK-20261123-WEB03';

UPDATE [dbo].[NguoiDung]
SET [HoTen] = N'Lê Lễ Tân Phú Quốc'
WHERE [Email] = 'letan_phuquoc@hotel.com';

UPDATE [dbo].[NguoiDung]
SET [HoTen] = N'Đặng Lễ Tân Đà Lạt'
WHERE [Email] = 'letan_dalat@hotel.com';
GO
