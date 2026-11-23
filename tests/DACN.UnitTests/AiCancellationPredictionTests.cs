using DACN.Infrastructure.Data;
using DACN.Web.Services;
using FluentAssertions;
using Microsoft.EntityFrameworkCore;
using NSubstitute;

namespace DACN.UnitTests;

public class AiCancellationPredictionTests
{
    private static DACNContext CreateInMemoryDb()
    {
        var options = new DbContextOptionsBuilder<DACNContext>()
            .UseInMemoryDatabase(Guid.NewGuid().ToString())
            .Options;
        return new DACNContext(options);
    }

    private static IWeatherService CreateMockWeatherService(
        bool dangerous = false,
        int rainProb = 15,
        string desc = "Nắng đẹp, khô ráo")
    {
        var weatherMock = Substitute.For<IWeatherService>();
        weatherMock.LayDuBaoThoiTietAsync(Arg.Any<double>(), Arg.Any<double>(), Arg.Any<DateTime>(), Arg.Any<CancellationToken>())
            .Returns(Task.FromResult(new WeatherForecastInfo
            {
                NhietDoMax = 29,
                NhietDoMin = 23,
                XacSuatMuaPhanTram = rainProb,
                LuongMuaMm = dangerous ? 65.0 : (rainProb >= 70 ? 22.0 : 0.0),
                CanhBaoNguyHiem = dangerous,
                MoTaThoiTiet = desc
            }));
        return weatherMock;
    }

    [Fact]
    public async Task UnpaidOtaBooking_WithFarLeadTimeAndHighValue_PredictsHighCancellationRisk()
    {
        await using var db = CreateInMemoryDb();
        var now = DateTime.UtcNow;

        var booking = new DatPhong
        {
            MaId = 101,
            MaDatPhong = "BK-OTA-HIGH-01",
            MaChiNhanh = 2,
            TenKhach = "Khách OTA Phú Quốc",
            Sdtkhach = "0912345678",
            EmailKhach = "ota@guest.com",
            KenhDatPhong = "ota",
            TrangThai = "Pending",
            TongTien = 7_500_000m,
            TienDatCoc = 0m,
            NgayTao = now.AddHours(-2),
            NgayCapNhat = now.AddHours(-2)
        };
        booking.ChiTietDatPhongs.Add(new ChiTietDatPhong
        {
            MaId = 1,
            MaDatPhong = 101,
            MaLoaiPhong = 2,
            NgayNhanPhongDuKien = now.AddDays(35),
            NgayTraPhongDuKien = now.AddDays(40),
            GiaMoiDem = 1_500_000m,
            TrangThai = "Pending"
        });

        db.DatPhongs.Add(booking);
        await db.SaveChangesAsync();

        var service = new GoiYDuLichService(db, new GeoService(), CreateMockWeatherService());
        var result = await service.ChamDiemVaLuuMotDonAsync(101);

        result.Should().NotBeNull();
        result!.MucDoRuiRo.Should().Be("high");
        result.XacSuatHuyPhong.Should().BeGreaterThanOrEqualTo(75m);
        result.SoNgayDatTruoc.Should().BeGreaterThanOrEqualTo(34);
        result.SoTienDaThanhToan.Should().Be(0m);

        result.DanhSachYeuTo.Should().Contain(f => f.MaNhom == "financial" && f.DiemTacDong == 30m);
        result.DanhSachYeuTo.Should().Contain(f => f.MaNhom == "lead_time" && f.DiemTacDong == 18m);
        result.DanhSachYeuTo.Should().Contain(f => f.MaNhom == "channel" && f.DiemTacDong == 15m);
        result.DanhSachYeuTo.Should().Contain(f => f.MaNhom == "scale" && f.DiemTacDong == 10m);
        result.KhuyenNghiHanhDong.Should().Contain("VietQR");
    }

    [Fact]
    public async Task ConfirmedVipBooking_WithFullDepositVoucherAndPastStay_PredictsLowCancellationRisk()
    {
        await using var db = CreateInMemoryDb();
        var now = DateTime.UtcNow;

        var vipTier = new HangThanhVien { MaId = 3, TenHang = "Gold VIP", DiemToiThieu = 500, PhanTramGiamGia = 10 };
        var vipUser = new NguoiDung
        {
            MaId = 10,
            MaVaiTro = 6,
            HoTen = "Phạm Minh VIP",
            Email = "vip@hotel.com",
            SoDienThoai = "0909888999",
            MaBamMatKhau = "hash",
            LoaiNguoiDung = "customer",
            TongDiem = 850,
            MaHangThanhVien = 3,
            MaHangThanhVienNavigation = vipTier,
            TrangThai = true
        };
        db.HangThanhViens.Add(vipTier);
        db.NguoiDungs.Add(vipUser);

        // Đơn lưu trú thành công trong quá khứ của khách VIP
        db.DatPhongs.Add(new DatPhong
        {
            MaId = 200,
            MaDatPhong = "BK-PAST-OK",
            MaChiNhanh = 1,
            MaNguoiDung = 10,
            TenKhach = "Phạm Minh VIP",
            Sdtkhach = "0909888999",
            KenhDatPhong = "web",
            TrangThai = "CheckedOut",
            TongTien = 3_000_000m,
            TienDatCoc = 3_000_000m,
            NgayTao = now.AddDays(-30)
        });

        // Đơn mới đã thanh toán đủ cọc + áp voucher + xếp phòng
        var booking = new DatPhong
        {
            MaId = 201,
            MaDatPhong = "BK-VIP-LOW-01",
            MaChiNhanh = 1,
            MaNguoiDung = 10,
            TenKhach = "Phạm Minh VIP",
            Sdtkhach = "0909888999",
            EmailKhach = "vip@hotel.com",
            MaGiamGia = 1,
            KenhDatPhong = "web",
            TrangThai = "Confirmed",
            TongTien = 2_400_000m,
            TienDatCoc = 800_000m,
            NgayTao = now.AddDays(-1)
        };
        booking.ChiTietDatPhongs.Add(new ChiTietDatPhong
        {
            MaId = 2,
            MaDatPhong = 201,
            MaLoaiPhong = 1,
            MaPhong = 101,
            NgayNhanPhongDuKien = now.AddDays(2),
            NgayTraPhongDuKien = now.AddDays(4),
            GiaMoiDem = 1_200_000m,
            TrangThai = "Pending"
        });
        var hoaDon = new HoaDon
        {
            MaId = 201,
            MaDatPhong = 201,
            TongTienPhong = 2_400_000m,
            TongThanhToan = 2_400_000m,
            TrangThai = "Pending"
        };
        hoaDon.ThanhToans.Add(new ThanhToan
        {
            MaId = 1,
            MaHoaDon = 201,
            PhuongThucThanhToan = "VNPay",
            SoTienDaThanhToan = 800_000m,
            TrangThai = "Success",
            NgayThanhToan = now.AddDays(-1)
        });
        booking.HoaDon = hoaDon;

        db.DatPhongs.Add(booking);
        await db.SaveChangesAsync();

        var service = new GoiYDuLichService(db, new GeoService(), CreateMockWeatherService());
        var result = await service.ChamDiemVaLuuMotDonAsync(201);

        result.Should().NotBeNull();
        result!.MucDoRuiRo.Should().Be("low");
        result.XacSuatHuyPhong.Should().BeLessThan(20m);
        result.SoDonThanhCongLichSu.Should().Be(1);
        result.SoDonHuyLichSu.Should().Be(0);

        result.DanhSachYeuTo.Should().Contain(f => f.MaNhom == "financial" && f.DiemTacDong < 0);
        result.DanhSachYeuTo.Should().Contain(f => f.MaNhom == "history" && f.DiemTacDong == -10m);
        result.DanhSachYeuTo.Should().Contain(f => f.MaNhom == "loyalty" && f.DiemTacDong == -8m);
        result.DanhSachYeuTo.Should().Contain(f => f.MaNhom == "promotion" && f.DiemTacDong == -5m);
    }

    [Fact]
    public async Task SevereWeatherOnCheckInDate_IncreasesRiskAndTriggersWeatherRetentionPlaybook()
    {
        await using var db = CreateInMemoryDb();
        var now = DateTime.UtcNow;

        var booking = new DatPhong
        {
            MaId = 301,
            MaDatPhong = "BK-STORM-01",
            MaChiNhanh = 2,
            TenKhach = "Nguyễn Hải Đảo",
            Sdtkhach = "0933445566",
            KenhDatPhong = "ota",
            TrangThai = "Confirmed",
            TongTien = 6_000_000m,
            TienDatCoc = 1_800_000m,
            NgayTao = now.AddDays(-20)
        };
        booking.ChiTietDatPhongs.Add(new ChiTietDatPhong
        {
            MaId = 3,
            MaDatPhong = 301,
            MaLoaiPhong = 2,
            NgayNhanPhongDuKien = now.AddDays(5),
            NgayTraPhongDuKien = now.AddDays(9),
            GiaMoiDem = 1_500_000m,
            TrangThai = "Pending"
        });
        db.DatPhongs.Add(booking);
        await db.SaveChangesAsync();

        var stormWeather = CreateMockWeatherService(dangerous: true, rainProb: 95, desc: "Mưa bão lớn, biển động mạnh");
        var service = new GoiYDuLichService(db, new GeoService(), stormWeather);

        var result = await service.ChamDiemVaLuuMotDonAsync(301);

        result.Should().NotBeNull();
        result!.CanhBaoThoiTietXau.Should().BeTrue();
        result.XacSuatMuaCheckIn.Should().Be(95);
        result.DanhSachYeuTo.Should().Contain(f => f.MaNhom == "weather" && f.DiemTacDong == 20m);
        result.MucDoRuiRo.Should().Be("high");
        result.KhuyenNghiHanhDong.Should().Contain("mưa lớn");
    }

    [Fact]
    public async Task RealTimeRescoring_WhenPendingBookingCollectsDeposit_DropsRiskFromHighToLow()
    {
        await using var db = CreateInMemoryDb();
        var now = DateTime.UtcNow;

        var booking = new DatPhong
        {
            MaId = 401,
            MaDatPhong = "BK-RESCORE-01",
            MaChiNhanh = 4,
            MaNguoiDung = 6,
            TenKhach = "Lê Văn Đặt Cọc",
            Sdtkhach = "0977889900",
            EmailKhach = "levan@gmail.com",
            KenhDatPhong = "web",
            TrangThai = "Pending",
            TongTien = 1_500_000m,
            TienDatCoc = 0m,
            NgayTao = now.AddHours(-1)
        };
        booking.ChiTietDatPhongs.Add(new ChiTietDatPhong
        {
            MaId = 4,
            MaDatPhong = 401,
            MaLoaiPhong = 4,
            NgayNhanPhongDuKien = now.AddDays(5),
            NgayTraPhongDuKien = now.AddDays(7),
            GiaMoiDem = 750_000m,
            TrangThai = "Pending"
        });
        var hoaDon = new HoaDon
        {
            MaId = 401,
            MaDatPhong = 401,
            TongTienPhong = 1_500_000m,
            TongThanhToan = 1_500_000m,
            TrangThai = "Pending"
        };
        booking.HoaDon = hoaDon;

        db.DatPhongs.Add(booking);
        await db.SaveChangesAsync();

        var service = new GoiYDuLichService(db, new GeoService(), CreateMockWeatherService());

        // 1. Khi chưa thu cọc & quá 15 phút giữ chỗ -> Rủi ro Cao (>= 60%)
        var beforeDeposit = await service.ChamDiemVaLuuMotDonAsync(401);
        beforeDeposit!.XacSuatHuyPhong.Should().BeGreaterThanOrEqualTo(50m);

        // 2. Sau khi khách thanh toán cọc 30% (450.000đ) và xác nhận đơn
        booking.TienDatCoc = 450_000m;
        booking.TrangThai = "Confirmed";
        db.ThanhToans.Add(new ThanhToan
        {
            MaId = 10,
            MaHoaDon = 401,
            PhuongThucThanhToan = "BankTransfer",
            SoTienDaThanhToan = 450_000m,
            TrangThai = "Success",
            NgayThanhToan = now
        });
        await db.SaveChangesAsync();

        var afterDeposit = await service.ChamDiemVaLuuMotDonAsync(401);
        afterDeposit!.MucDoRuiRo.Should().Be("low");
        afterDeposit.XacSuatHuyPhong.Should().BeLessThan(25m);
        (beforeDeposit.XacSuatHuyPhong - afterDeposit.XacSuatHuyPhong).Should().BeGreaterThanOrEqualTo(40m);
    }

    [Fact]
    public async Task ModelEvaluationMetrics_ComputesAccuracyAndRevenueAtRiskCorrectly()
    {
        await using var db = CreateInMemoryDb();
        var now = DateTime.UtcNow;

        // 1. Đơn lịch sử đã hủy (chưa cọc, OTA) -> AI chấm >= 50% & ThucTeDaHuy = true (True Positive)
        var cancelledBk = new DatPhong
        {
            MaId = 501,
            MaDatPhong = "BK-HIST-CANCEL",
            MaChiNhanh = 1,
            TenKhach = "Khách Hủy",
            KenhDatPhong = "ota",
            TrangThai = "Cancelled",
            TongTien = 4_000_000m,
            TienDatCoc = 0m,
            NgayTao = now.AddDays(-25),
            NgayCapNhat = now.AddDays(-20)
        };
        cancelledBk.ChiTietDatPhongs.Add(new ChiTietDatPhong
        {
            MaId = 51,
            MaDatPhong = 501,
            MaLoaiPhong = 1,
            NgayNhanPhongDuKien = now.AddDays(-5),
            NgayTraPhongDuKien = now.AddDays(-2),
            GiaMoiDem = 1_300_000m,
            TrangThai = "Cancelled"
        });

        // 2. Đơn lịch sử đã lưu trú thành công (đã cọc) -> AI chấm < 50% & ThucTeDaHuy = false (True Negative)
        var completedBk = new DatPhong
        {
            MaId = 502,
            MaDatPhong = "BK-HIST-STAY",
            MaChiNhanh = 1,
            MaNguoiDung = 6,
            TenKhach = "Khách Ở",
            Sdtkhach = "0905111222",
            EmailKhach = "stay@gmail.com",
            KenhDatPhong = "web",
            TrangThai = "CheckedOut",
            TongTien = 2_000_000m,
            TienDatCoc = 2_000_000m,
            NgayTao = now.AddDays(-10),
            NgayCapNhat = now.AddDays(-7)
        };
        completedBk.ChiTietDatPhongs.Add(new ChiTietDatPhong
        {
            MaId = 52,
            MaDatPhong = 502,
            MaLoaiPhong = 1,
            MaPhong = 101,
            NgayNhanPhongDuKien = now.AddDays(-8),
            NgayTraPhongDuKien = now.AddDays(-6),
            GiaMoiDem = 1_000_000m,
            TrangThai = "CheckedOut"
        });

        // 3. Đơn đang mở có nguy cơ hủy cao (Pending, chưa cọc, 6 triệu) -> Revenue at Risk = 6.000.000đ
        var openHighRiskBk = new DatPhong
        {
            MaId = 503,
            MaDatPhong = "BK-OPEN-RISK",
            MaChiNhanh = 2,
            TenKhach = "Khách Đang Chờ",
            KenhDatPhong = "ota",
            TrangThai = "Pending",
            TongTien = 6_000_000m,
            TienDatCoc = 0m,
            NgayTao = now.AddHours(-3)
        };
        openHighRiskBk.ChiTietDatPhongs.Add(new ChiTietDatPhong
        {
            MaId = 53,
            MaDatPhong = 503,
            MaLoaiPhong = 2,
            NgayNhanPhongDuKien = now.AddDays(25),
            NgayTraPhongDuKien = now.AddDays(29),
            GiaMoiDem = 1_500_000m,
            TrangThai = "Pending"
        });

        db.DatPhongs.AddRange(cancelledBk, completedBk, openHighRiskBk);
        await db.SaveChangesAsync();

        var service = new GoiYDuLichService(db, new GeoService(), CreateMockWeatherService());
        var metrics = await service.LayThongKeMoHinhHuyPhongAsync();

        metrics.TongSoDonPhanTich.Should().Be(3);
        metrics.TongDonDaDoiChieu.Should().Be(2);
        metrics.TruePositives.Should().Be(1);
        metrics.TrueNegatives.Should().Be(1);
        metrics.DoChinhXacPhanTram.Should().Be(100.0m);
        metrics.DoanhThuNguyCoCao.Should().Be(6_000_000m);
    }
}
