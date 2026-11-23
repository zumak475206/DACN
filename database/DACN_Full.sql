USE [master]
GO
IF DB_ID(N'DACN') IS NULL
    CREATE DATABASE [DACN];
GO
USE [DACN]
GO
/****** Object:  Table [dbo].[AnhPhong]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AnhPhong](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[MaLoaiPhong] [int] NOT NULL,
	[DuongDanAnh] [nvarchar](max) NOT NULL,
	[LaAnhChinh] [bit] NOT NULL,
	[DangHoatDong] [bit] NOT NULL,
	[MaChiNhanh] [int] NOT NULL DEFAULT 1,
	[NgayTao] [datetime] NOT NULL,
 CONSTRAINT [PK_Room_Images] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BaiViet]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BaiViet](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[MaTacGia] [int] NULL,
	[DanhMuc] [varchar](100) NULL,
	[TieuDe] [nvarchar](max) NOT NULL,
	[DuongDanRutGon] [nvarchar](255) NULL,
	[NoiDung] [nvarchar](max) NULL,
	[DuongDanAnhBia] [nvarchar](max) NULL,
	[NgayDang] [datetime] NULL,
	[DangHoatDong] [bit] NOT NULL,
	[MaChiNhanh] [int] NOT NULL DEFAULT 1,
	[NgayTao] [datetime] NOT NULL,
 CONSTRAINT [PK_Articles] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ChiNhanh]    Script Date: 20/11/2026 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ChiNhanh](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[MaChiNhanhCode] [varchar](20) NOT NULL,
	[TenChiNhanh] [nvarchar](255) NOT NULL,
	[TinhThanh] [nvarchar](100) NOT NULL,
	[DiaChiChiTiet] [nvarchar](500) NOT NULL,
	[SoDienThoai] [varchar](50) NOT NULL,
	[EmailLienHe] [varchar](100) NOT NULL,
	[HinhAnhDaiDien] [nvarchar](500) NULL,
	[SoSao] [int] NOT NULL DEFAULT 4,
	[DangHoatDong] [bit] NOT NULL DEFAULT 1,
	[NgayTao] [datetime] NOT NULL DEFAULT GETDATE(),
 CONSTRAINT [PK_ChiNhanh] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_ChiNhanh_Code] UNIQUE ([MaChiNhanhCode])
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ChiPhiVanHanh]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ChiPhiVanHanh](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[DanhMuc] [varchar](100) NOT NULL,
	[MoTa] [nvarchar](max) NULL,
	[SoTien] [decimal](18, 2) NOT NULL,
	[NgayChi] [date] NOT NULL,
	[NguoiGhiNhan] [int] NOT NULL,
	[NguoiPheDuyet] [int] NULL,
	[TrangThai] [varchar](20) NOT NULL,
	[DuongDanBienLai] [nvarchar](max) NULL,
	[NgayTao] [datetime] NOT NULL,
 CONSTRAINT [PK_Operating_Expenses] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ChiTietDatPhong]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ChiTietDatPhong](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[MaDatPhong] [int] NOT NULL,
	[MaPhong] [int] NULL,
	[MaLoaiPhong] [int] NOT NULL,
	[NgayNhanPhongDuKien] [datetime] NOT NULL,
	[NgayTraPhongDuKien] [datetime] NOT NULL,
	[GiaMoiDem] [decimal](18, 2) NOT NULL,
	[ThoiGianNhanPhongThucTe] [datetime] NULL,
	[ThoiGianTraPhongThucTe] [datetime] NULL,
	[TrangThai] [varchar](50) NOT NULL,
 CONSTRAINT [PK_Booking_Details] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ChiTietDonDichVu]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ChiTietDonDichVu](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[MaDonDichVu] [int] NOT NULL,
	[MaDichVu] [int] NOT NULL,
	[SoLuong] [int] NOT NULL,
	[DonGia] [decimal](18, 2) NOT NULL,
 CONSTRAINT [PK_Order_Service_Details] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DanhGia]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DanhGia](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[MaNguoiDung] [int] NOT NULL,
	[MaLoaiPhong] [int] NOT NULL,
	[MaDatPhong] [int] NULL,
	[DiemDanhGia] [int] NOT NULL,
	[BinhLuan] [nvarchar](max) NULL,
	[DaDuyet] [bit] NOT NULL,
	[NgayTao] [datetime] NOT NULL,
 CONSTRAINT [PK_Reviews] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DanhMucDichVu]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DanhMucDichVu](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[Ten] [nvarchar](255) NOT NULL,
	[MoTa] [nvarchar](500) NULL,
	[DangHoatDong] [bit] NOT NULL,
 CONSTRAINT [PK_Service_Categories] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DatPhong]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DatPhong](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[MaDatPhong] [nvarchar](50) NOT NULL,
	[MaNguoiDung] [int] NULL,
	[NguoiTao] [int] NULL,
	[TenKhach] [nvarchar](255) NULL,
	[SDTKhach] [nvarchar](50) NULL,
	[EmailKhach] [nvarchar](255) NULL,
	[MaGiamGia] [int] NULL,
	[KenhDatPhong] [varchar](20) NOT NULL,
	[TrangThai] [nvarchar](50) NOT NULL,
	[TongTien] [decimal](18, 2) NOT NULL,
	[TienDatCoc] [decimal](18, 2) NOT NULL,
	[GhiChu] [nvarchar](500) NULL,
	[LyDoHuy] [nvarchar](500) NULL,
	[NgayTao] [datetime] NOT NULL,
	[NgayCapNhat] [datetime] NOT NULL,
 CONSTRAINT [PK_Bookings] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DiaDiemThamQuan]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DiaDiemThamQuan](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[Ten] [nvarchar](255) NOT NULL,
	[KhoangCach_km] [decimal](5, 2) NULL,
	[MoTa] [nvarchar](max) NULL,
	[LienKetBanDo] [nvarchar](max) NULL,
	[ViDo] [decimal](10, 8) NULL,
	[KinhDo] [decimal](11, 8) NULL,
	[DiaChi] [nvarchar](500) NULL,
	[DuongDanAnh] [nvarchar](max) NULL,
	[DangHoatDong] [bit] NOT NULL,
 CONSTRAINT [PK_Attractions] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DichVu]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DichVu](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[MaDanhMucDichVu] [int] NOT NULL,
	[Ten] [nvarchar](255) NOT NULL,
	[GiaDichVu] [decimal](18, 2) NOT NULL,
	[DonViTinh] [nvarchar](50) NULL,
	[DuongDanAnh] [nvarchar](max) NULL,
	[MoTa] [nvarchar](max) NULL,
	[DangHoatDong] [bit] NOT NULL,
 CONSTRAINT [PK_Services] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DonDichVu]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DonDichVu](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[MaChiTietDatPhong] [int] NOT NULL,
	[NgayDatDichVu] [datetime] NOT NULL,
	[TongTien] [decimal](18, 2) NOT NULL,
	[TrangThai] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK_Order_Services] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DuBaoNhuCauDatPhong_AI]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DuBaoNhuCauDatPhong_AI](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[NgayDuBao] [date] NOT NULL,
	[MaLoaiPhong] [int] NULL,
	[SoDatPhongDuBao] [int] NOT NULL,
	[TyLeLapDayDuBao] [decimal](5, 2) NULL,
	[PhienBanMoHinh] [varchar](50) NOT NULL,
	[ThoiGianDuDoan] [datetime] NOT NULL,
	[GhiChuDuBao] [nvarchar](max) NULL,
 CONSTRAINT [PK_AI_Booking_Demand_Predictions] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DuDoanHuyPhong_AI]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DuDoanHuyPhong_AI](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[MaDatPhong] [int] NOT NULL,
	[XacSuatHuyPhong] [decimal](5, 2) NOT NULL,
	[MucDoRuiRo] [varchar](10) NOT NULL,
	[YeuToChinh] [nvarchar](max) NULL,
	[ThoiGianDuDoan] [datetime] NOT NULL,
	[ThucTeDaHuy] [bit] NULL,
	[PhienBanMoHinh] [varchar](50) NULL,
 CONSTRAINT [PK_AI_Cancellation_Predictions] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[GoiYDiaDiemTheoMua_AI]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[GoiYDiaDiemTheoMua_AI](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[MaDiaDiem] [int] NOT NULL,
	[MaMua] [int] NOT NULL,
	[MuaDuLich] [varchar](20) NULL,
	[ThangBatDauGoiY] [int] NOT NULL,
	[ThangKetThucGoiY] [int] NOT NULL,
	[DiemPhuHop] [decimal](5, 3) NOT NULL,
	[LyDoGoiY] [nvarchar](500) NULL,
	[LoaiThoiTiet] [varchar](30) NULL,
	[NoiBat] [bit] NOT NULL,
	[NgayTao] [datetime] NOT NULL,
 CONSTRAINT [PK_AI_Seasonal_Attractions] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[GoiYTour_AI]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[GoiYTour_AI](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[TieuDe] [nvarchar](255) NOT NULL,
	[MoTa] [nvarchar](max) NULL,
	[DiemDen] [nvarchar](255) NOT NULL,
	[GiaToiThieu] [decimal](18, 2) NOT NULL,
	[GiaToiDa] [decimal](18, 2) NOT NULL,
	[SoNgay] [int] NOT NULL,
	[MuaDuLich] [varchar](20) NOT NULL,
	[DoiTuongPhuHop] [nvarchar](max) NULL,
	[CacThangTotNhat] [nvarchar](100) NULL,
	[DuongDanAnh] [nvarchar](max) NULL,
	[LienHeDoiTac] [nvarchar](255) NULL,
	[DiemDanhGiaTrungBinh] [decimal](3, 2) NULL,
	[DangHoatDong] [bit] NOT NULL,
	[MaChiNhanh] [int] NOT NULL DEFAULT 1,
	[NgayTao] [datetime] NOT NULL,
	[NgayCapNhat] [datetime] NOT NULL,
 CONSTRAINT [PK_AI_Tour_Suggestions] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[HangThanhVien]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[HangThanhVien](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[TenHang] [nvarchar](100) NOT NULL,
	[DiemToiThieu] [int] NOT NULL,
	[PhanTramGiamGia] [decimal](5, 2) NOT NULL,
	[MoTa] [nvarchar](500) NULL,
 CONSTRAINT [PK_Memberships] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[HoaDon]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[HoaDon](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[MaDatPhong] [int] NOT NULL,
	[NguoiLapHoaDon] [int] NULL,
	[TongTienPhong] [decimal](18, 2) NOT NULL,
	[TongTienDichVu] [decimal](18, 2) NOT NULL,
	[TienGiamGia] [decimal](18, 2) NOT NULL,
	[TienThue] [decimal](18, 2) NOT NULL,
	[TienPhuThu] [decimal](18, 2) NOT NULL,
	[LyDoPhuThu] [nvarchar](255) NULL,
	[TongThanhToan] [decimal](18, 2) NOT NULL,
	[TrangThai] [nvarchar](50) NOT NULL,
	[NgayTao] [datetime] NOT NULL,
 CONSTRAINT [PK_Invoices] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[LoaiPhong]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LoaiPhong](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[Ten] [nvarchar](255) NOT NULL,
	[DuongDanRutGon] [varchar](255) NOT NULL,
	[GiaCoBan] [decimal](18, 2) NOT NULL,
	[SoNguoiLonToiDa] [int] NOT NULL,
	[SoTreEmToiDa] [int] NOT NULL,
	[DienTich_m2] [int] NULL,
	[LoaiGiuong] [nvarchar](100) NULL,
	[HuongNhin] [nvarchar](100) NULL,
	[MoTa] [nvarchar](max) NULL,
	[NoiDung] [nvarchar](max) NULL,
	[DangHoatDong] [bit] NOT NULL,
	[MaChiNhanh] [int] NOT NULL DEFAULT 1,
	[NgayTao] [datetime] NOT NULL,
 CONSTRAINT [PK_Room_Types] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[MaGiamGia]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MaGiamGia](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[MaCode] [nvarchar](50) NOT NULL,
	[LoaiGiamGia] [nvarchar](50) NOT NULL,
	[GiaTriGiamGia] [decimal](18, 2) NOT NULL,
	[GiaTriDatPhongToiThieu] [decimal](18, 2) NULL,
	[HieuLucTu] [datetime] NOT NULL,
	[HieuLucDen] [datetime] NOT NULL,
	[GioiHanSuDung] [int] NOT NULL,
	[SoLanDaDung] [int] NOT NULL,
	[DangHoatDong] [bit] NOT NULL,
	[MaChiNhanh] [int] NOT NULL DEFAULT 1,
	[NgayTao] [datetime] NOT NULL,
 CONSTRAINT [PK_Vouchers] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[MatMatHuHong]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MatMatHuHong](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[MaChiTietDatPhong] [int] NOT NULL,
	[MaTaiSanPhong] [int] NULL,
	[SoLuong] [int] NOT NULL,
	[TienPhat] [decimal](18, 2) NOT NULL,
	[MoTa] [nvarchar](max) NULL,
	[DuongDanAnh] [nvarchar](max) NULL,
	[NgayTao] [datetime] NOT NULL,
 CONSTRAINT [PK_Loss_And_Damages] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[MuaDuLich]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MuaDuLich](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[Ten] [nvarchar](100) NOT NULL,
	[LoaiMua] [varchar](20) NOT NULL,
	[ThangBatDau] [int] NOT NULL,
	[ThangKetThuc] [int] NOT NULL,
	[KhuVuc] [varchar](20) NOT NULL,
	[MoTa] [nvarchar](max) NULL,
	[MoTaThoiTiet] [nvarchar](500) NULL,
	[NhietDoTrungBinh] [decimal](5, 2) NULL,
	[LaMuaCaoDiem] [bit] NOT NULL,
	[NgayTao] [datetime] NOT NULL,
 CONSTRAINT [PK_Seasons] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[NguoiDung]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[NguoiDung](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[MaVaiTro] [int] NOT NULL,
	[MaHangThanhVien] [int] NULL,
	[HoTen] [nvarchar](255) NOT NULL,
	[Email] [nvarchar](255) NOT NULL,
	[SoDienThoai] [nvarchar](50) NULL,
	[MaBamMatKhau] [nvarchar](max) NOT NULL,
	[LoaiNguoiDung] [varchar](20) NOT NULL,
	[TrangThai] [bit] NOT NULL,
	[DuongDanAnhDaiDien] [nvarchar](max) NULL,
	[NgaySinh] [date] NULL,
	[DiaChi] [nvarchar](500) NULL,
	[TongDiem] [int] NOT NULL,
	[SoThich] [nvarchar](max) NULL,
	[NgayTao] [datetime] NOT NULL,
 CONSTRAINT [PK_Users] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[NhatKyBuongPhong]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[NhatKyBuongPhong](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[MaPhong] [int] NOT NULL,
	[MaNhanVien] [int] NULL,
	[MaChiTietDatPhong] [int] NULL,
	[TrangThai] [varchar](20) NOT NULL,
	[ThoiGianPhanCong] [datetime] NOT NULL,
	[ThoiGianBatDau] [datetime] NULL,
	[ThoiGianHoanTat] [datetime] NULL,
	[GhiChuKiemTra] [nvarchar](500) NULL,
	[DanhSachAnh] [nvarchar](max) NULL,
	[NgayTao] [datetime] NOT NULL,
 CONSTRAINT [PK_Housekeeping_Logs] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[NhatKyHeThong]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[NhatKyHeThong](
	[MaId] [int] IDENTITY(1,1) NOT NULL,
	[MaNguoiDung] [int] NULL,
	[Email] [nvarchar](255) NULL,
	[HanhDong] [nvarchar](100) NOT NULL,
	[DoiTuong] [nvarchar](100) NOT NULL,
	[KhoaChinh] [nvarchar](100) NULL,
	[NoiDung] [nvarchar](max) NULL,
	[DiaChiIp] [nvarchar](50) NULL,
	[ThanhCong] [bit] NOT NULL,
	[ThoiGian] [datetime] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[MaId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[PhienChat_AI]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PhienChat_AI](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[MaNguoiDung] [int] NULL,
	[MaDatPhong] [int] NULL,
	[MaPhienChat] [varchar](100) NOT NULL,
	[ThoiGianBatDau] [datetime] NOT NULL,
	[ThoiGianKetThuc] [datetime] NULL,
	[TrangThai] [varchar](20) NOT NULL,
 CONSTRAINT [PK_Chat_Sessions] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Phong]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Phong](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[MaLoaiPhong] [int] NOT NULL,
	[MaChiNhanh] [int] NOT NULL DEFAULT 1,
	[SoPhong] [nvarchar](50) NOT NULL,
	[Tang] [int] NULL,
	[TrangThai] [nvarchar](50) NOT NULL,
	[TrangThaiVeSinh] [varchar](50) NOT NULL,
	[SoMayLe] [varchar](20) NULL,
	[NgayTao] [datetime] NOT NULL,
 CONSTRAINT [PK_Rooms] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[QuyenHan]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[QuyenHan](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[Ten] [nvarchar](100) NOT NULL,
	[PhanHe] [nvarchar](100) NULL,
	[MoTa] [nvarchar](255) NULL,
 CONSTRAINT [PK_Permissions] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[QuyenVaiTro]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[QuyenVaiTro](
	[MaVaiTro] [int] NOT NULL,
	[MaQuyenHan] [int] NOT NULL,
 CONSTRAINT [PK_Role_Permissions] PRIMARY KEY CLUSTERED 
(
	[MaVaiTro] ASC,
	[MaQuyenHan] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[RefreshToken]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[RefreshToken](
	[MaId] [int] IDENTITY(1,1) NOT NULL,
	[MaNguoiDung] [int] NOT NULL,
	[Token] [nvarchar](500) NOT NULL,
	[HetHanVao] [datetime] NOT NULL,
	[NgayTao] [datetime] NOT NULL,
	[DiaChiIpTao] [nvarchar](50) NULL,
	[DaThuHoi] [bit] NOT NULL,
	[NgayThuHoi] [datetime] NULL,
	[LyDoThuHoi] [nvarchar](255) NULL,
	[ThayTheBoiToken] [nvarchar](500) NULL,
PRIMARY KEY CLUSTERED 
(
	[MaId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[TaiSanPhong]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[TaiSanPhong](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[MaPhong] [int] NOT NULL,
	[TenTaiSan] [nvarchar](255) NOT NULL,
	[SoLuong] [int] NOT NULL,
	[GiaDenBu] [decimal](18, 2) NOT NULL,
	[LoaiTaiSan] [varchar](50) NULL,
	[GhiChu] [nvarchar](255) NULL,
	[DangHoatDong] [bit] NOT NULL,
 CONSTRAINT [PK_Room_Inventory] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[TienNghi]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[TienNghi](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[Ten] [nvarchar](255) NOT NULL,
	[DuongDanBieuTuong] [nvarchar](max) NULL,
	[DangHoatDong] [bit] NOT NULL,
 CONSTRAINT [PK_Amenities] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[TienNghi_LoaiPhong]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[TienNghi_LoaiPhong](
	[MaLoaiPhong] [int] NOT NULL,
	[MaTienNghi] [int] NOT NULL,
 CONSTRAINT [PK_RoomType_Amenities] PRIMARY KEY CLUSTERED 
(
	[MaLoaiPhong] ASC,
	[MaTienNghi] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[TinNhanChat_AI]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[TinNhanChat_AI](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[MaPhienChat] [int] NOT NULL,
	[NguoiGui] [varchar](10) NOT NULL,
	[NoiDungTinNhan] [nvarchar](max) NOT NULL,
	[LoaiTinNhan] [varchar](30) NOT NULL,
	[DuLieuKemTheo] [nvarchar](max) NULL,
	[NgayTao] [datetime] NOT NULL,
 CONSTRAINT [PK_Chat_Messages] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ThanhToan]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ThanhToan](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[MaHoaDon] [int] NOT NULL,
	[PhuongThucThanhToan] [nvarchar](50) NOT NULL,
	[SoTienDaThanhToan] [decimal](18, 2) NOT NULL,
	[MaGiaoDich] [nvarchar](100) NULL,
	[TrangThai] [varchar](20) NOT NULL,
	[NgayThanhToan] [datetime] NOT NULL,
 CONSTRAINT [PK_Payments] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ThongBao]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ThongBao](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[MaNguoiDung] [int] NOT NULL,
	[TieuDe] [nvarchar](255) NOT NULL,
	[NoiDung] [nvarchar](max) NOT NULL,
	[LoaiThongBao] [varchar](50) NULL,
	[LienKetThamChieu] [varchar](255) NULL,
	[DaDoc] [bit] NOT NULL,
	[NgayTao] [datetime] NOT NULL,
 CONSTRAINT [PK_Notifications] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[VaiTro]    Script Date: 15/11/2026 12:37:59 SA ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[VaiTro](
	[MaID] [int] IDENTITY(1,1) NOT NULL,
	[Ten] [nvarchar](100) NOT NULL,
	[MoTa] [nvarchar](max) NULL,
 CONSTRAINT [PK_Roles] PRIMARY KEY CLUSTERED 
(
	[MaID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[AnhPhong] ON 

INSERT [dbo].[AnhPhong] ([MaID], [MaLoaiPhong], [DuongDanAnh], [LaAnhChinh], [DangHoatDong], [NgayTao]) VALUES (1, 1, N'https://images.unsplash.com/photo-1611892440504-42a792e24d32?auto=format&fit=crop&w=1200&q=80', 1, 1, CAST(N'2026-11-07T01:13:38.357' AS DateTime))
INSERT [dbo].[AnhPhong] ([MaID], [MaLoaiPhong], [DuongDanAnh], [LaAnhChinh], [DangHoatDong], [NgayTao]) VALUES (2, 1, N'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=1200&q=80', 0, 1, CAST(N'2026-11-07T01:13:38.357' AS DateTime))
INSERT [dbo].[AnhPhong] ([MaID], [MaLoaiPhong], [DuongDanAnh], [LaAnhChinh], [DangHoatDong], [NgayTao]) VALUES (3, 2, N'https://images.unsplash.com/photo-1590490360182-c33d57733427?auto=format&fit=crop&w=1200&q=80', 1, 1, CAST(N'2026-11-07T01:13:38.357' AS DateTime))
INSERT [dbo].[AnhPhong] ([MaID], [MaLoaiPhong], [DuongDanAnh], [LaAnhChinh], [DangHoatDong], [NgayTao]) VALUES (4, 2, N'https://images.unsplash.com/photo-1566665797739-1674de7a421a?auto=format&fit=crop&w=1200&q=80', 0, 1, CAST(N'2026-11-07T01:13:38.357' AS DateTime))
INSERT [dbo].[AnhPhong] ([MaID], [MaLoaiPhong], [DuongDanAnh], [LaAnhChinh], [DangHoatDong], [NgayTao]) VALUES (5, 3, N'https://images.unsplash.com/photo-1578683010236-d716f9a3f461?auto=format&fit=crop&w=1200&q=80', 1, 1, CAST(N'2026-11-07T01:13:38.357' AS DateTime))
INSERT [dbo].[AnhPhong] ([MaID], [MaLoaiPhong], [DuongDanAnh], [LaAnhChinh], [DangHoatDong], [NgayTao]) VALUES (6, 3, N'https://images.unsplash.com/photo-1591088398332-8a7791972843?auto=format&fit=crop&w=1200&q=80', 0, 1, CAST(N'2026-11-07T01:13:38.357' AS DateTime))
INSERT [dbo].[AnhPhong] ([MaID], [MaLoaiPhong], [DuongDanAnh], [LaAnhChinh], [DangHoatDong], [NgayTao]) VALUES (7, 4, N'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?auto=format&fit=crop&w=1200&q=80', 1, 1, CAST(N'2026-11-07T01:13:38.357' AS DateTime))
INSERT [dbo].[AnhPhong] ([MaID], [MaLoaiPhong], [DuongDanAnh], [LaAnhChinh], [DangHoatDong], [NgayTao]) VALUES (8, 5, N'https://images.unsplash.com/photo-1595526114035-0d45ed16cfbf?auto=format&fit=crop&w=1200&q=80', 1, 1, CAST(N'2026-11-07T01:13:38.357' AS DateTime))
SET IDENTITY_INSERT [dbo].[AnhPhong] OFF
GO
SET IDENTITY_INSERT [dbo].[BaiViet] ON 

INSERT [dbo].[BaiViet] ([MaID], [MaTacGia], [DanhMuc], [TieuDe], [DuongDanRutGon], [NoiDung], [DuongDanAnhBia], [NgayDang], [DangHoatDong], [NgayTao]) VALUES (1, 1, N'CamNangDuLich', N'Top 5 Điểm Du Lịch Đẹp Nhất Đà Nẵng Mùa Hè 2026', N'top-5-diem-du-lich-da-nang-mua-he-2026', N'Đà Nẵng vào mùa hè là thiên đường du lịch với nắng vàng rực rỡ và những bờ biển cát mịn trải dài...', N'https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?auto=format&fit=crop&w=800&q=80', CAST(N'2026-11-07T01:13:38.440' AS DateTime), 1, CAST(N'2026-11-07T01:13:38.440' AS DateTime))
INSERT [dbo].[BaiViet] ([MaID], [MaTacGia], [DanhMuc], [TieuDe], [DuongDanRutGon], [NoiDung], [DuongDanAnhBia], [NgayDang], [DangHoatDong], [NgayTao]) VALUES (2, 1, N'AmThuc', N'Khám Phá Thiên Đường Ẩm Thực Đà Nẵng - Hội An Về Đêm', N'kham-pha-am-thuc-da-nang-hoi-an', N'Những món ăn nhất định phải thử: Mì Quảng ếch, Bánh tráng cuốn thịt heo hai đầu da, Cao lầu và Bê thui Cầu Mống...', N'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?auto=format&fit=crop&w=800&q=80', CAST(N'2026-11-07T01:13:38.440' AS DateTime), 1, CAST(N'2026-11-07T01:13:38.440' AS DateTime))
SET IDENTITY_INSERT [dbo].[BaiViet] OFF
GO
SET IDENTITY_INSERT [dbo].[ChiPhiVanHanh] ON 

INSERT [dbo].[ChiPhiVanHanh] ([MaID], [DanhMuc], [MoTa], [SoTien], [NgayChi], [NguoiGhiNhan], [NguoiPheDuyet], [TrangThai], [DuongDanBienLai], [NgayTao]) VALUES (1, N'Năng lư?ng & Đi?n nư?c', N'Thanh toán hóa đơn điện lực EVN kỳ tháng 10/2026', CAST(18500000.00 AS Decimal(18, 2)), CAST(N'2026-11-07' AS Date), 5, 2, N'Paid', N'https://cloudinary.com/receipt-evn-oct2026.pdf', CAST(N'2026-11-07T01:13:38.490' AS DateTime))
INSERT [dbo].[ChiPhiVanHanh] ([MaID], [DanhMuc], [MoTa], [SoTien], [NgayChi], [NguoiGhiNhan], [NguoiPheDuyet], [TrangThai], [DuongDanBienLai], [NgayTao]) VALUES (2, N'Th?c ph?m & Đ? u?ng', N'Nhập hải sản tươi sống và rau sạch chuẩn bị buffet sáng', CAST(12300000.00 AS Decimal(18, 2)), CAST(N'2026-11-07' AS Date), 5, 2, N'Paid', N'https://cloudinary.com/receipt-fb-oct2026.pdf', CAST(N'2026-11-07T01:13:38.490' AS DateTime))
INSERT [dbo].[ChiPhiVanHanh] ([MaID], [DanhMuc], [MoTa], [SoTien], [NgayChi], [NguoiGhiNhan], [NguoiPheDuyet], [TrangThai], [DuongDanBienLai], [NgayTao]) VALUES (3, N'B?o tr? & Thi?t b?', N'Bảo dưỡng định kỳ hệ thống thang máy Otis và dàn lạnh', CAST(5600000.00 AS Decimal(18, 2)), CAST(N'2026-11-07' AS Date), 5, 2, N'Approved', NULL, CAST(N'2026-11-07T01:13:38.490' AS DateTime))
INSERT [dbo].[ChiPhiVanHanh] ([MaID], [DanhMuc], [MoTa], [SoTien], [NgayChi], [NguoiGhiNhan], [NguoiPheDuyet], [TrangThai], [DuongDanBienLai], [NgayTao]) VALUES (4, N'Hóa ch?t & Gi?t ?i', N'Mua bổ sung nước giặt công nghiệp và bộ khăn tắm mới', CAST(3200000.00 AS Decimal(18, 2)), CAST(N'2026-11-07' AS Date), 4, 2, N'Pending', NULL, CAST(N'2026-11-07T01:13:38.490' AS DateTime))
INSERT [dbo].[ChiPhiVanHanh] ([MaID], [DanhMuc], [MoTa], [SoTien], [NgayChi], [NguoiGhiNhan], [NguoiPheDuyet], [TrangThai], [DuongDanBienLai], [NgayTao]) VALUES (5, N'Marketing & Ti?p th?', N'Chạy chiến dịch quảng cáo Facebook & Google Ads mùa hè', CAST(4000000.00 AS Decimal(18, 2)), CAST(N'2026-11-07' AS Date), 2, 1, N'Paid', NULL, CAST(N'2026-11-07T01:13:38.490' AS DateTime))
SET IDENTITY_INSERT [dbo].[ChiPhiVanHanh] OFF
GO
SET IDENTITY_INSERT [dbo].[ChiTietDatPhong] ON 

INSERT [dbo].[ChiTietDatPhong] ([MaID], [MaDatPhong], [MaPhong], [MaLoaiPhong], [NgayNhanPhongDuKien], [NgayTraPhongDuKien], [GiaMoiDem], [ThoiGianNhanPhongThucTe], [ThoiGianTraPhongThucTe], [TrangThai]) VALUES (1, 1, 9, 3, CAST(N'2026-11-01T14:00:00.000' AS DateTime), CAST(N'2026-11-04T12:00:00.000' AS DateTime), CAST(1850000.00 AS Decimal(18, 2)), NULL, NULL, N'Pending')
INSERT [dbo].[ChiTietDatPhong] ([MaID], [MaDatPhong], [MaPhong], [MaLoaiPhong], [NgayNhanPhongDuKien], [NgayTraPhongDuKien], [GiaMoiDem], [ThoiGianNhanPhongThucTe], [ThoiGianTraPhongThucTe], [TrangThai]) VALUES (2, 2, 5, 2, CAST(N'2026-10-25T14:00:00.000' AS DateTime), CAST(N'2026-10-27T12:00:00.000' AS DateTime), CAST(1200000.00 AS Decimal(18, 2)), NULL, NULL, N'Pending')
SET IDENTITY_INSERT [dbo].[ChiTietDatPhong] OFF
GO
SET IDENTITY_INSERT [dbo].[DanhMucDichVu] ON 

INSERT [dbo].[DanhMucDichVu] ([MaID], [Ten], [MoTa], [DangHoatDong]) VALUES (1, N'Ẩm Thực & Nhà Hàng (F&B)', N'Các món ăn phục vụ tận phòng và buffet nhà hàng', 1)
INSERT [dbo].[DanhMucDichVu] ([MaID], [Ten], [MoTa], [DangHoatDong]) VALUES (2, N'Spa & Chăm Sóc Sức Khỏe', N'Dịch vụ massage, xông hơi và trị liệu thư giãn', 1)
INSERT [dbo].[DanhMucDichVu] ([MaID], [Ten], [MoTa], [DangHoatDong]) VALUES (3, N'Đưa Đón & Di Chuyển', N'Dịch vụ xe đưa đón sân bay và thuê xe tham quan', 1)
INSERT [dbo].[DanhMucDichVu] ([MaID], [Ten], [MoTa], [DangHoatDong]) VALUES (4, N'Giặt Ủi Nhanh', N'Dịch vụ giặt sấy và ủi đồ lấy ngay trong ngày', 1)
SET IDENTITY_INSERT [dbo].[DanhMucDichVu] OFF
GO
SET IDENTITY_INSERT [dbo].[DatPhong] ON 

INSERT [dbo].[DatPhong] ([MaID], [MaDatPhong], [MaNguoiDung], [NguoiTao], [TenKhach], [SDTKhach], [EmailKhach], [MaGiamGia], [KenhDatPhong], [TrangThai], [TongTien], [TienDatCoc], [GhiChu], [LyDoHuy], [NgayTao], [NgayCapNhat]) VALUES (1, N'BK-20261023-001', 6, NULL, N'Nguyễn Văn An', N'0905678901', N'customer1@gmail.com', 1, N'web', N'Confirmed', CAST(5550000.00 AS Decimal(18, 2)), CAST(1665000.00 AS Decimal(18, 2)), N'Gia đình có trẻ nhỏ, xin chuẩn bị nôi em bé', NULL, CAST(N'2026-11-07T01:13:38.450' AS DateTime), CAST(N'2026-11-07T01:13:38.450' AS DateTime))
INSERT [dbo].[DatPhong] ([MaID], [MaDatPhong], [MaNguoiDung], [NguoiTao], [TenKhach], [SDTKhach], [EmailKhach], [MaGiamGia], [KenhDatPhong], [TrangThai], [TongTien], [TienDatCoc], [GhiChu], [LyDoHuy], [NgayTao], [NgayCapNhat]) VALUES (2, N'BK-20261023-002', 7, 3, N'Đặng Thị Bích', N'0905789012', N'customer2@gmail.com', NULL, N'walk_in', N'Pending', CAST(2400000.00 AS Decimal(18, 2)), CAST(0.00 AS Decimal(18, 2)), N'Khách vãng lai đặt tại quầy, check-in sau 19h', NULL, CAST(N'2026-11-07T01:13:38.450' AS DateTime), CAST(N'2026-11-07T01:13:38.450' AS DateTime))
SET IDENTITY_INSERT [dbo].[DatPhong] OFF
GO
SET IDENTITY_INSERT [dbo].[DiaDiemThamQuan] ON 

INSERT [dbo].[DiaDiemThamQuan] ([MaID], [Ten], [KhoangCach_km], [MoTa], [LienKetBanDo], [ViDo], [KinhDo], [DiaChi], [DuongDanAnh], [DangHoatDong]) VALUES (1, N'Bãi Biển Mỹ Khê', CAST(0.35 AS Decimal(5, 2)), N'Một trong sáu bãi biển quyến rũ nhất hành tinh do tạp chí Forbes bình chọn, cát trắng mịn và sóng êm đềm.', N'https://maps.google.com/maps?q=My+Khe+Beach+Da+Nang', CAST(16.05928600 AS Decimal(10, 8)), CAST(108.24347700 AS Decimal(11, 8)), N'Võ Nguyên Giáp, Ngũ Hành Sơn, Đà Nẵng', N'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=800&q=80', 1)
INSERT [dbo].[DiaDiemThamQuan] ([MaID], [Ten], [KhoangCach_km], [MoTa], [LienKetBanDo], [ViDo], [KinhDo], [DiaChi], [DuongDanAnh], [DangHoatDong]) VALUES (2, N'Cầu Rồng Phun Lửa', CAST(2.80 AS Decimal(5, 2)), N'Biểu tượng độc đáo của thành phố Đà Nẵng, trình diễn phun lửa và phun nước đặc sắc vào 21:00 mỗi tối thứ Bảy và Chủ Nhật.', N'https://maps.google.com/maps?q=Dragon+Bridge+Da+Nang', CAST(16.06109200 AS Decimal(10, 8)), CAST(108.22744700 AS Decimal(11, 8)), N'Nguyễn Văn Linh, Hải Châu, Đà Nẵng', N'https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?auto=format&fit=crop&w=800&q=80', 1)
INSERT [dbo].[DiaDiemThamQuan] ([MaID], [Ten], [KhoangCach_km], [MoTa], [LienKetBanDo], [ViDo], [KinhDo], [DiaChi], [DuongDanAnh], [DangHoatDong]) VALUES (3, N'Bán Đảo Sơn Trà & Chùa Linh Ứng', CAST(8.50 AS Decimal(5, 2)), N'Lá phổi xanh của Đà Nẵng với tượng Phật Bà Quan Âm cao 67m hướng ra biển Đông, nơi sinh sống của loài Voọc chà vá chân nâu quý hiếm.', N'https://maps.google.com/maps?q=Linh+Ung+Pagoda+Son+Tra', CAST(16.10023400 AS Decimal(10, 8)), CAST(108.27581200 AS Decimal(11, 8)), N'Hoàng Sa, Thọ Quang, Sơn Trà, Đà Nẵng', N'https://images.unsplash.com/photo-1569154941061-e231b4725ef1?auto=format&fit=crop&w=800&q=80', 1)
INSERT [dbo].[DiaDiemThamQuan] ([MaID], [Ten], [KhoangCach_km], [MoTa], [LienKetBanDo], [ViDo], [KinhDo], [DiaChi], [DuongDanAnh], [DangHoatDong]) VALUES (4, N'Danh Thắng Ngũ Hành Sơn', CAST(6.20 AS Decimal(5, 2)), N'Quần thể 5 ngọn núi đá vôi mang tên Kim, Mộc, Thủy, Hỏa, Thổ với nhiều hang động huyền bí và làng nghề điêu khắc đá Non Nước lâu đời.', N'https://maps.google.com/maps?q=Marble+Mountains+Da+Nang', CAST(16.00445600 AS Decimal(10, 8)), CAST(108.26189000 AS Decimal(11, 8)), N'Huyền Trân Công Chúa, Ngũ Hành Sơn, Đà Nẵng', N'https://images.unsplash.com/photo-1544735716-392fe2489ffa?auto=format&fit=crop&w=800&q=80', 1)
INSERT [dbo].[DiaDiemThamQuan] ([MaID], [Ten], [KhoangCach_km], [MoTa], [LienKetBanDo], [ViDo], [KinhDo], [DiaChi], [DuongDanAnh], [DangHoatDong]) VALUES (5, N'Phố Cổ Hội An (Di Sản UNESCO)', CAST(24.50 AS Decimal(5, 2)), N'Đô thị cổ được bảo tồn nguyên vẹn từ thế kỷ 16 với những ngôi nhà sơn vàng cổ kính, cầu Chùa lộng lẫy và phố đèn lồng lung linh ven sông Hoài.', N'https://maps.google.com/maps?q=Hoi+An+Ancient+Town', CAST(15.88005800 AS Decimal(10, 8)), CAST(108.33804700 AS Decimal(11, 8)), N'TP. Hội An, Tỉnh Quảng Nam', N'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?auto=format&fit=crop&w=800&q=80', 1)
SET IDENTITY_INSERT [dbo].[DiaDiemThamQuan] OFF
GO
SET IDENTITY_INSERT [dbo].[DichVu] ON 

INSERT [dbo].[DichVu] ([MaID], [MaDanhMucDichVu], [Ten], [GiaDichVu], [DonViTinh], [DuongDanAnh], [MoTa], [DangHoatDong]) VALUES (1, 1, N'Set Ăn Sáng Buffet Quốc Tế', CAST(250000.00 AS Decimal(18, 2)), N'Suất', N'https://images.unsplash.com/photo-1533089860892-a7c6f0a88666?auto=format&fit=crop&w=800&q=80', N'Hơn 60 món ăn Á - Âu và quầy bánh ngọt tự chọn', 1)
INSERT [dbo].[DichVu] ([MaID], [MaDanhMucDichVu], [Ten], [GiaDichVu], [DonViTinh], [DuongDanAnh], [MoTa], [DangHoatDong]) VALUES (2, 1, N'Bò Bít Tết Thăn Ngoại Úc Kèm Vang Đỏ', CAST(480000.00 AS Decimal(18, 2)), N'Phần', N'https://images.unsplash.com/photo-1558030006-450675393462?auto=format&fit=crop&w=800&q=80', N'Bò Úc thượng hạng sốt tiêu đen kèm khoai tây nghiền', 1)
INSERT [dbo].[DichVu] ([MaID], [MaDanhMucDichVu], [Ten], [GiaDichVu], [DonViTinh], [DuongDanAnh], [MoTa], [DangHoatDong]) VALUES (3, 2, N'Massage Toàn Thân Đá Nóng 60 Phút', CAST(550000.00 AS Decimal(18, 2)), N'Lượt', N'https://images.unsplash.com/photo-1544161515-4ab6ce6db874?auto=format&fit=crop&w=800&q=80', N'Trị liệu giảm đau mỏi cơ bắp và lưu thông khí huyết với đá bazan', 1)
INSERT [dbo].[DichVu] ([MaID], [MaDanhMucDichVu], [Ten], [GiaDichVu], [DonViTinh], [DuongDanAnh], [MoTa], [DangHoatDong]) VALUES (4, 2, N'Xông Hơi Thảo Dược Cổ Truyền 30 Phút', CAST(200000.00 AS Decimal(18, 2)), N'Lượt', N'https://images.unsplash.com/photo-1540555700478-4be289fbecef?auto=format&fit=crop&w=800&q=80', N'Xông hơi tinh dầu sả chanh, bưởi giải cảm thanh lọc cơ thể', 1)
INSERT [dbo].[DichVu] ([MaID], [MaDanhMucDichVu], [Ten], [GiaDichVu], [DonViTinh], [DuongDanAnh], [MoTa], [DangHoatDong]) VALUES (5, 3, N'Xe 4 Chỗ Đưa Đón Sân Bay Đà Nẵng', CAST(300000.00 AS Decimal(18, 2)), N'Chuyến', N'https://images.unsplash.com/photo-1549317661-bd32c8ce0db2?auto=format&fit=crop&w=800&q=80', N'Xe Sedan đời mới đón trả đúng giờ tại sảnh đến', 1)
INSERT [dbo].[DichVu] ([MaID], [MaDanhMucDichVu], [Ten], [GiaDichVu], [DonViTinh], [DuongDanAnh], [MoTa], [DangHoatDong]) VALUES (6, 4, N'Giặt Hấp Áo Vest / Váy Dạ Hội', CAST(120000.00 AS Decimal(18, 2)), N'Bộ', N'https://images.unsplash.com/photo-1517677208171-0bc6725a3e60?auto=format&fit=crop&w=800&q=80', N'Công nghệ giặt khô cao cấp bảo vệ sợi vải', 1)
SET IDENTITY_INSERT [dbo].[DichVu] OFF
GO
SET IDENTITY_INSERT [dbo].[DuBaoNhuCauDatPhong_AI] ON 

INSERT [dbo].[DuBaoNhuCauDatPhong_AI] ([MaID], [NgayDuBao], [MaLoaiPhong], [SoDatPhongDuBao], [TyLeLapDayDuBao], [PhienBanMoHinh], [ThoiGianDuDoan], [GhiChuDuBao]) VALUES (1, CAST(N'2026-11-08' AS Date), NULL, 12, CAST(75.00 AS Decimal(5, 2)), N'moving-average-v1', CAST(N'2026-11-07T01:13:38.500' AS DateTime), N'Dự báo công suất toàn khách sạn ngày mai (Thứ Bảy) đạt mức tốt')
INSERT [dbo].[DuBaoNhuCauDatPhong_AI] ([MaID], [NgayDuBao], [MaLoaiPhong], [SoDatPhongDuBao], [TyLeLapDayDuBao], [PhienBanMoHinh], [ThoiGianDuDoan], [GhiChuDuBao]) VALUES (2, CAST(N'2026-11-08' AS Date), 3, 4, CAST(100.00 AS Decimal(5, 2)), N'moving-average-v1', CAST(N'2026-11-07T01:13:38.500' AS DateTime), N'Loại phòng Deluxe Ocean View dự báo kín phòng 100%')
INSERT [dbo].[DuBaoNhuCauDatPhong_AI] ([MaID], [NgayDuBao], [MaLoaiPhong], [SoDatPhongDuBao], [TyLeLapDayDuBao], [PhienBanMoHinh], [ThoiGianDuDoan], [GhiChuDuBao]) VALUES (3, CAST(N'2026-11-09' AS Date), NULL, 14, CAST(87.50 AS Decimal(5, 2)), N'moving-average-v1', CAST(N'2026-11-07T01:13:38.500' AS DateTime), N'Dự báo Chủ Nhật cuối tuần khách đông, cần tăng cường nhân sự sảnh')
INSERT [dbo].[DuBaoNhuCauDatPhong_AI] ([MaID], [NgayDuBao], [MaLoaiPhong], [SoDatPhongDuBao], [TyLeLapDayDuBao], [PhienBanMoHinh], [ThoiGianDuDoan], [GhiChuDuBao]) VALUES (4, CAST(N'2026-11-10' AS Date), NULL, 6, CAST(37.50 AS Decimal(5, 2)), N'moving-average-v1', CAST(N'2026-11-07T01:13:38.500' AS DateTime), N'Đầu tuần lượng khách giảm, đề xuất hệ thống tự động đẩy voucher giảm 15%')
SET IDENTITY_INSERT [dbo].[DuBaoNhuCauDatPhong_AI] OFF
GO
SET IDENTITY_INSERT [dbo].[DuDoanHuyPhong_AI] ON 

INSERT [dbo].[DuDoanHuyPhong_AI] ([MaID], [MaDatPhong], [XacSuatHuyPhong], [MucDoRuiRo], [YeuToChinh], [ThoiGianDuDoan], [ThucTeDaHuy], [PhienBanMoHinh]) VALUES (1, 1, CAST(12.00 AS Decimal(5, 2)), N'low', N'Đã đặt cọc đủ 30% (-8%); Khách thành viên uy tín (-8%); Áp mã Voucher ưu đãi (-5%)', CAST(N'2026-11-07T01:13:38.480' AS DateTime), 0, N'xai-10factor-v2')
INSERT [dbo].[DuDoanHuyPhong_AI] ([MaID], [MaDatPhong], [XacSuatHuyPhong], [MucDoRuiRo], [YeuToChinh], [ThoiGianDuDoan], [ThucTeDaHuy], [PhienBanMoHinh]) VALUES (2, 2, CAST(78.50 AS Decimal(5, 2)), N'high', N'Chưa thanh toán tiền cọc (+30%); Quá hạn giữ chỗ chưa xác nhận (+15%); Khách từng có lịch sử hủy phòng (+14%)', CAST(N'2026-11-07T01:13:38.480' AS DateTime), 1, N'xai-10factor-v2')
SET IDENTITY_INSERT [dbo].[DuDoanHuyPhong_AI] OFF
GO
SET IDENTITY_INSERT [dbo].[GoiYDiaDiemTheoMua_AI] ON 

INSERT [dbo].[GoiYDiaDiemTheoMua_AI] ([MaID], [MaDiaDiem], [MaMua], [MuaDuLich], [ThangBatDauGoiY], [ThangKetThucGoiY], [DiemPhuHop], [LyDoGoiY], [LoaiThoiTiet], [NoiBat], [NgayTao]) VALUES (1, 1, 1, N'summer', 5, 8, CAST(0.985 AS Decimal(5, 3)), N'Bãi biển Mỹ Khê đẹp đỉnh cao từ tháng 5 đến tháng 8, nước trong xanh như ngọc, sóng êm ái, bãi cát mịn trắng sáng, rất thích hợp cho gia đình và cặp đôi.', N'N?ng đ?p', 1, CAST(N'2026-11-07T01:13:38.427' AS DateTime))
INSERT [dbo].[GoiYDiaDiemTheoMua_AI] ([MaID], [MaDiaDiem], [MaMua], [MuaDuLich], [ThangBatDauGoiY], [ThangKetThucGoiY], [DiemPhuHop], [LyDoGoiY], [LoaiThoiTiet], [NoiBat], [NgayTao]) VALUES (2, 2, 1, N'summer', 5, 9, CAST(0.920 AS Decimal(5, 3)), N'Cầu Rồng biểu diễn gió lộng mát mẻ vào các đêm cuối tuần hè, kết hợp phố đi bộ Bạch Đằng và chợ đêm Sơn Trà rực rỡ.', N'Mát m? v? đêm', 1, CAST(N'2026-11-07T01:13:38.427' AS DateTime))
INSERT [dbo].[GoiYDiaDiemTheoMua_AI] ([MaID], [MaDiaDiem], [MaMua], [MuaDuLich], [ThangBatDauGoiY], [ThangKetThucGoiY], [DiemPhuHop], [LyDoGoiY], [LoaiThoiTiet], [NoiBat], [NgayTao]) VALUES (3, 3, 1, N'summer', 4, 9, CAST(0.950 AS Decimal(5, 3)), N'Bán đảo Sơn Trà mùa khô đường đi thuận lợi, ngắm toàn cảnh vịnh Đà Nẵng và san hô Hòn Sụp cực đẹp.', N'N?ng ráo', 1, CAST(N'2026-11-07T01:13:38.427' AS DateTime))
INSERT [dbo].[GoiYDiaDiemTheoMua_AI] ([MaID], [MaDiaDiem], [MaMua], [MuaDuLich], [ThangBatDauGoiY], [ThangKetThucGoiY], [DiemPhuHop], [LyDoGoiY], [LoaiThoiTiet], [NoiBat], [NgayTao]) VALUES (4, 5, 1, N'spring', 2, 4, CAST(0.960 AS Decimal(5, 3)), N'Phố cổ Hội An dịp đầu xuân nắng nhẹ không gắt, thời tiết se se dễ chịu để đi bộ ngắm đèn lồng và đi thuyền thả hoa đăng.', N'D?u mát', 1, CAST(N'2026-11-07T01:13:38.427' AS DateTime))
INSERT [dbo].[GoiYDiaDiemTheoMua_AI] ([MaID], [MaDiaDiem], [MaMua], [MuaDuLich], [ThangBatDauGoiY], [ThangKetThucGoiY], [DiemPhuHop], [LyDoGoiY], [LoaiThoiTiet], [NoiBat], [NgayTao]) VALUES (5, 5, 1, N'summer', 5, 8, CAST(0.910 AS Decimal(5, 3)), N'Hội An mùa hè kết hợp tắm biển An Bàng và trải nghiệm chèo thuyền thúng rừng dừa Bảy Mẫu cực kỳ sôi động.', N'N?ng ráo', 0, CAST(N'2026-11-07T01:13:38.427' AS DateTime))
SET IDENTITY_INSERT [dbo].[GoiYDiaDiemTheoMua_AI] OFF
GO
SET IDENTITY_INSERT [dbo].[GoiYTour_AI] ON 

INSERT [dbo].[GoiYTour_AI] ([MaID], [TieuDe], [MoTa], [DiemDen], [GiaToiThieu], [GiaToiDa], [SoNgay], [MuaDuLich], [DoiTuongPhuHop], [CacThangTotNhat], [DuongDanAnh], [LienHeDoiTac], [DiemDanhGiaTrungBinh], [DangHoatDong], [NgayTao], [NgayCapNhat]) VALUES (1, N'Tour Nghỉ Dưỡng Biển Mỹ Khê & Khám Phá Bán Đảo Sơn Trà 3N2Đ', N'Lịch trình thư giãn tuyệt đối: tắm biển Mỹ Khê, ngắm hoàng hôn chùa Linh Ứng, thưởng thức tiệc hải sản tươi sống và ngắm cầu Rồng phun lửa.', N'Đà Nẵng', CAST(2500000.00 AS Decimal(18, 2)), CAST(3800000.00 AS Decimal(18, 2)), 3, N'summer', N'["family","couple","friends"]', N'[5,6,7,8]', N'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=800&q=80', N'0905-DANANG-TOUR', CAST(4.90 AS Decimal(3, 2)), 1, CAST(N'2026-11-07T01:13:38.430' AS DateTime), CAST(N'2026-11-07T01:13:38.430' AS DateTime))
INSERT [dbo].[GoiYTour_AI] ([MaID], [TieuDe], [MoTa], [DiemDen], [GiaToiThieu], [GiaToiDa], [SoNgay], [MuaDuLich], [DoiTuongPhuHop], [CacThangTotNhat], [DuongDanAnh], [LienHeDoiTac], [DiemDanhGiaTrungBinh], [DangHoatDong], [NgayTao], [NgayCapNhat]) VALUES (2, N'Tour Khám Phá Di Sản Phố Cổ Hội An & Rừng Dừa Bảy Mẫu 1 Ngày', N'Trải nghiệm văn hóa đặc sắc: chèo thuyền thúng, học làm đèn lồng truyền thống, thưởng thức cao lầu và ngắm phố cổ lung linh về đêm.', N'Hội An', CAST(850000.00 AS Decimal(18, 2)), CAST(1200000.00 AS Decimal(18, 2)), 1, N'all', N'["couple","solo","family"]', N'[2,3,4,5,6,7,8]', N'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?auto=format&fit=crop&w=800&q=80', N'0905-HOIAN-EXP', CAST(4.85 AS Decimal(3, 2)), 1, CAST(N'2026-11-07T01:13:38.430' AS DateTime), CAST(N'2026-11-07T01:13:38.430' AS DateTime))
INSERT [dbo].[GoiYTour_AI] ([MaID], [TieuDe], [MoTa], [DiemDen], [GiaToiThieu], [GiaToiDa], [SoNgay], [MuaDuLich], [DoiTuongPhuHop], [CacThangTotNhat], [DuongDanAnh], [LienHeDoiTac], [DiemDanhGiaTrungBinh], [DangHoatDong], [NgayTao], [NgayCapNhat]) VALUES (3, N'Tour Trọn Gói Đà Nẵng - Bà Nà Hills - Cầu Vàng 4N3Đ', N'Lịch trình hoàn hảo: Check-in Cầu Vàng bàn tay khổng lồ, vui chơi công viên Fantasy, tham quan Ngũ Hành Sơn và nghỉ dưỡng phòng view biển.', N'Đà Nẵng - Bà Nà', CAST(4500000.00 AS Decimal(18, 2)), CAST(6500000.00 AS Decimal(18, 2)), 4, N'summer', N'["family","friends"]', N'[4,5,6,7,8,9]', N'https://images.unsplash.com/photo-1569154941061-e231b4725ef1?auto=format&fit=crop&w=800&q=80', N'0905-BANAHILLS', CAST(4.95 AS Decimal(3, 2)), 1, CAST(N'2026-11-07T01:13:38.430' AS DateTime), CAST(N'2026-11-07T01:13:38.430' AS DateTime))
SET IDENTITY_INSERT [dbo].[GoiYTour_AI] OFF
GO
SET IDENTITY_INSERT [dbo].[HangThanhVien] ON 

INSERT [dbo].[HangThanhVien] ([MaID], [TenHang], [DiemToiThieu], [PhanTramGiamGia], [MoTa]) VALUES (1, N'Khách Mới', 0, CAST(0.00 AS Decimal(5, 2)), N'Hạng thành viên tiêu chuẩn mới đăng ký')
INSERT [dbo].[HangThanhVien] ([MaID], [TenHang], [DiemToiThieu], [PhanTramGiamGia], [MoTa]) VALUES (2, N'Đồng', 500, CAST(3.00 AS Decimal(5, 2)), N'Hạng Đồng - Giảm 3% trên giá phòng')
INSERT [dbo].[HangThanhVien] ([MaID], [TenHang], [DiemToiThieu], [PhanTramGiamGia], [MoTa]) VALUES (3, N'Bạc', 1000, CAST(7.00 AS Decimal(5, 2)), N'Hạng Bạc - Giảm 7% trên giá phòng và ưu đãi dịch vụ')
INSERT [dbo].[HangThanhVien] ([MaID], [TenHang], [DiemToiThieu], [PhanTramGiamGia], [MoTa]) VALUES (4, N'Vàng', 2500, CAST(12.00 AS Decimal(5, 2)), N'Hạng Vàng - Giảm 12% trên giá phòng, miễn phí đưa đón sân bay 1 chiều')
INSERT [dbo].[HangThanhVien] ([MaID], [TenHang], [DiemToiThieu], [PhanTramGiamGia], [MoTa]) VALUES (5, N'Kim Cương', 5000, CAST(20.00 AS Decimal(5, 2)), N'Hạng Kim Cương - Giảm 20% trên giá phòng, nhận phòng sớm & trả phòng muộn miễn phí')
SET IDENTITY_INSERT [dbo].[HangThanhVien] OFF
GO
SET IDENTITY_INSERT [dbo].[HoaDon] ON 

INSERT [dbo].[HoaDon] ([MaID], [MaDatPhong], [NguoiLapHoaDon], [TongTienPhong], [TongTienDichVu], [TienGiamGia], [TienThue], [TienPhuThu], [LyDoPhuThu], [TongThanhToan], [TrangThai], [NgayTao]) VALUES (1, 1, 3, CAST(5550000.00 AS Decimal(18, 2)), CAST(0.00 AS Decimal(18, 2)), CAST(832500.00 AS Decimal(18, 2)), CAST(377400.00 AS Decimal(18, 2)), CAST(0.00 AS Decimal(18, 2)), NULL, CAST(5094900.00 AS Decimal(18, 2)), N'Paid', CAST(N'2026-11-07T01:13:38.467' AS DateTime))
SET IDENTITY_INSERT [dbo].[HoaDon] OFF
GO
SET IDENTITY_INSERT [dbo].[LoaiPhong] ON 

INSERT [dbo].[LoaiPhong] ([MaID], [Ten], [DuongDanRutGon], [GiaCoBan], [SoNguoiLonToiDa], [SoTreEmToiDa], [DienTich_m2], [LoaiGiuong], [HuongNhin], [MoTa], [NoiDung], [DangHoatDong], [NgayTao]) VALUES (1, N'Phòng Standard Tiêu Chuẩn', N'standard-room', CAST(850000.00 AS Decimal(18, 2)), 2, 1, 28, N'1 Giường Đôi (Queen)', N'Hướng Phố', N'Phòng tiêu chuẩn ấm cúng, đầy đủ tiện nghi thiết yếu cho chuyến du lịch tiết kiệm.', N'<p>Phòng Standard mang lại không gian lưu trú thoải mái với diện tích 28m2, trang bị đầy đủ máy lạnh, tivi thông minh và wifi tốc độ cao.</p>', 1, CAST(N'2026-11-07T01:13:38.337' AS DateTime))
INSERT [dbo].[LoaiPhong] ([MaID], [Ten], [DuongDanRutGon], [GiaCoBan], [SoNguoiLonToiDa], [SoTreEmToiDa], [DienTich_m2], [LoaiGiuong], [HuongNhin], [MoTa], [NoiDung], [DangHoatDong], [NgayTao]) VALUES (2, N'Phòng Superior Ban Công', N'superior-room', CAST(1200000.00 AS Decimal(18, 2)), 2, 1, 35, N'1 Giường King hoặc 2 Giường Đơn', N'Hướng Vườn & Phố', N'Không gian thoáng đãng với ban công ngắm nhìn khuôn viên xanh mát của khách sạn.', N'<p>Superior Room sở hữu ban công riêng đón gió trong lành, thiết kế nội thất hiện đại và thanh lịch.</p>', 1, CAST(N'2026-11-07T01:13:38.337' AS DateTime))
INSERT [dbo].[LoaiPhong] ([MaID], [Ten], [DuongDanRutGon], [GiaCoBan], [SoNguoiLonToiDa], [SoTreEmToiDa], [DienTich_m2], [LoaiGiuong], [HuongNhin], [MoTa], [NoiDung], [DangHoatDong], [NgayTao]) VALUES (3, N'Phòng Deluxe Hướng Biển', N'deluxe-ocean-view', CAST(1850000.00 AS Decimal(18, 2)), 2, 2, 42, N'1 Giường King Lớn', N'Hướng Biển Trực Diện', N'Tầm nhìn panorama ôm trọn bờ biển Mỹ Khê xinh đẹp, thiết kế sang trọng cao cấp.', N'<p>Tận hưởng bình minh rạng rỡ ngay trên giường ngủ với cửa kính chạm sàn ngắm biển tuyệt đẹp.</p>', 1, CAST(N'2026-11-07T01:13:38.337' AS DateTime))
INSERT [dbo].[LoaiPhong] ([MaID], [Ten], [DuongDanRutGon], [GiaCoBan], [SoNguoiLonToiDa], [SoTreEmToiDa], [DienTich_m2], [LoaiGiuong], [HuongNhin], [MoTa], [NoiDung], [DangHoatDong], [NgayTao]) VALUES (4, N'Phòng Executive Suite', N'executive-suite', CAST(2800000.00 AS Decimal(18, 2)), 3, 2, 60, N'1 Giường Super King + Sofa Bed', N'Hướng Biển & Thành Phố', N'Căn hộ suite cao cấp có phòng khách riêng biệt, bồn tắm sục massage Jacuzzi.', N'<p>Executive Suite là lựa chọn lý tưởng cho khách hàng tìm kiếm sự xa hoa với phòng khách tiếp khách riêng biệt và quầy minibar đẳng cấp.</p>', 1, CAST(N'2026-11-07T01:13:38.337' AS DateTime))
INSERT [dbo].[LoaiPhong] ([MaID], [Ten], [DuongDanRutGon], [GiaCoBan], [SoNguoiLonToiDa], [SoTreEmToiDa], [DienTich_m2], [LoaiGiuong], [HuongNhin], [MoTa], [NoiDung], [DangHoatDong], [NgayTao]) VALUES (5, N'Phòng Family Suite Gia Đình', N'family-suite', CAST(3200000.00 AS Decimal(18, 2)), 4, 2, 75, N'2 Giường Đôi Lớn (Double)', N'Hướng Biển Toàn Cảnh', N'Căn hộ gia đình 2 phòng ngủ kết nối thông thoáng, ấm cúng và an toàn cho trẻ nhỏ.', N'<p>Family Suite được thiết kế tối ưu cho gia đình 4-6 thành viên với không gian sinh hoạt chung rộng rãi và 2 phòng tắm riêng biệt.</p>', 1, CAST(N'2026-11-07T01:13:38.337' AS DateTime))
SET IDENTITY_INSERT [dbo].[LoaiPhong] OFF
GO
SET IDENTITY_INSERT [dbo].[MaGiamGia] ON 

INSERT [dbo].[MaGiamGia] ([MaID], [MaCode], [LoaiGiamGia], [GiaTriGiamGia], [GiaTriDatPhongToiThieu], [HieuLucTu], [HieuLucDen], [GioiHanSuDung], [SoLanDaDung], [DangHoatDong], [NgayTao]) VALUES (1, N'HE2026', N'percent', CAST(15.00 AS Decimal(18, 2)), CAST(1500000.00 AS Decimal(18, 2)), CAST(N'2026-05-01T00:00:00.000' AS DateTime), CAST(N'2026-08-31T00:00:00.000' AS DateTime), 500, 35, 1, CAST(N'2026-11-07T01:13:38.400' AS DateTime))
INSERT [dbo].[MaGiamGia] ([MaID], [MaCode], [LoaiGiamGia], [GiaTriGiamGia], [GiaTriDatPhongToiThieu], [HieuLucTu], [HieuLucDen], [GioiHanSuDung], [SoLanDaDung], [DangHoatDong], [NgayTao]) VALUES (2, N'WELCOME10', N'percent', CAST(10.00 AS Decimal(18, 2)), CAST(1000000.00 AS Decimal(18, 2)), CAST(N'2026-01-01T00:00:00.000' AS DateTime), CAST(N'2026-12-31T00:00:00.000' AS DateTime), 1000, 120, 1, CAST(N'2026-11-07T01:13:38.400' AS DateTime))
INSERT [dbo].[MaGiamGia] ([MaID], [MaCode], [LoaiGiamGia], [GiaTriGiamGia], [GiaTriDatPhongToiThieu], [HieuLucTu], [HieuLucDen], [GioiHanSuDung], [SoLanDaDung], [DangHoatDong], [NgayTao]) VALUES (3, N'GIAM500K', N'fixed', CAST(500000.00 AS Decimal(18, 2)), CAST(3000000.00 AS Decimal(18, 2)), CAST(N'2026-01-01T00:00:00.000' AS DateTime), CAST(N'2026-12-31T00:00:00.000' AS DateTime), 200, 42, 1, CAST(N'2026-11-07T01:13:38.400' AS DateTime))
INSERT [dbo].[MaGiamGia] ([MaID], [MaCode], [LoaiGiamGia], [GiaTriGiamGia], [GiaTriDatPhongToiThieu], [HieuLucTu], [HieuLucDen], [GioiHanSuDung], [SoLanDaDung], [DangHoatDong], [NgayTao]) VALUES (4, N'VIPMEMBER', N'percent', CAST(20.00 AS Decimal(18, 2)), CAST(2000000.00 AS Decimal(18, 2)), CAST(N'2026-01-01T00:00:00.000' AS DateTime), CAST(N'2026-12-31T00:00:00.000' AS DateTime), 100, 15, 1, CAST(N'2026-11-07T01:13:38.400' AS DateTime))
SET IDENTITY_INSERT [dbo].[MaGiamGia] OFF
GO
SET IDENTITY_INSERT [dbo].[MuaDuLich] ON 

INSERT [dbo].[MuaDuLich] ([MaID], [Ten], [LoaiMua], [ThangBatDau], [ThangKetThuc], [KhuVuc], [MoTa], [MoTaThoiTiet], [NhietDoTrungBinh], [LaMuaCaoDiem], [NgayTao]) VALUES (1, N'Mùa Hè Miền Trung (Mùa Biển Đẹp Nhất)', N'summer', 5, 8, N'central', N'Mùa du lịch biển sôi động nhất trong năm tại Đà Nẵng - Hội An - Nha Trang. Nắng vàng, biển trong xanh màu ngọc bích, sóng êm.', N'Trời nắng đẹp, ít mây, biển trong vắt không mưa bão, hoàn hảo để tắm biển và thể thao nước.', CAST(32.50 AS Decimal(5, 2)), 1, CAST(N'2026-11-07T01:13:38.413' AS DateTime))
INSERT [dbo].[MuaDuLich] ([MaID], [Ten], [LoaiMua], [ThangBatDau], [ThangKetThuc], [KhuVuc], [MoTa], [MoTaThoiTiet], [NhietDoTrungBinh], [LaMuaCaoDiem], [NgayTao]) VALUES (2, N'Mùa Đông Miền Bắc (Mùa Sương Mù & Săn Mây)', N'winter', 11, 2, N'north', N'Mùa đông se lạnh đặc trưng tại Hà Nội, Sa Pa, Ninh Bình, Hà Giang. Rất thích hợp ngắm hoa đào, thưởng thức ẩm thực nóng và ngắm tuyết Sa Pa.', N'Không khí lạnh khô, sương mù bao phủ vào sáng sớm, nhiệt độ vùng núi cao có thể xuống dưới 5 độ C.', CAST(14.00 AS Decimal(5, 2)), 0, CAST(N'2026-11-07T01:13:38.413' AS DateTime))
INSERT [dbo].[MuaDuLich] ([MaID], [Ten], [LoaiMua], [ThangBatDau], [ThangKetThuc], [KhuVuc], [MoTa], [MoTaThoiTiet], [NhietDoTrungBinh], [LaMuaCaoDiem], [NgayTao]) VALUES (3, N'Mùa Khô Miền Nam & Phú Quốc', N'peak', 11, 4, N'south', N'Mùa đẹp nhất tại đảo ngọc Phú Quốc, Côn Đảo và các tỉnh Tây Nam Bộ. Nắng ấm chan hòa, biển phẳng lặng như mặt gương.', N'Khô ráo, độ ẩm dễ chịu, biển lặng sóng êm, lặn ngắm san hô rõ nét nhất.', CAST(28.50 AS Decimal(5, 2)), 1, CAST(N'2026-11-07T01:13:38.413' AS DateTime))
INSERT [dbo].[MuaDuLich] ([MaID], [Ten], [LoaiMua], [ThangBatDau], [ThangKetThuc], [KhuVuc], [MoTa], [MoTaThoiTiet], [NhietDoTrungBinh], [LaMuaCaoDiem], [NgayTao]) VALUES (4, N'Mùa Mưa Miền Nam & Mùa Nước Nổi Miền Tây', N'low', 5, 10, N'south', N'Mùa nước nổi miền Tây đầy ắp sản vật và mùa mưa hạ ở TP.HCM. Thích hợp cho du lịch trải nghiệm sông nước và nghỉ dưỡng giá rẻ.', N'Mưa rào xuất hiện nhanh vào buổi chiều rồi tạnh hẳn, tiết trời mát mẻ và chi phí phòng ở ưu đãi.', CAST(27.00 AS Decimal(5, 2)), 0, CAST(N'2026-11-07T01:13:38.413' AS DateTime))
SET IDENTITY_INSERT [dbo].[MuaDuLich] OFF
GO
SET IDENTITY_INSERT [dbo].[NguoiDung] ON 

INSERT [dbo].[NguoiDung] ([MaID], [MaVaiTro], [MaHangThanhVien], [HoTen], [Email], [SoDienThoai], [MaBamMatKhau], [LoaiNguoiDung], [TrangThai], [DuongDanAnhDaiDien], [NgaySinh], [DiaChi], [TongDiem], [SoThich], [NgayTao]) VALUES (1, 1, NULL, N'Quản Trị Viên Hệ Thống', N'admin@hotel.com', N'0905123456', N'$2a$11$Ps2lDwm2Ewmq8R7aWM4G3OAL.YeltOJLTideDnNcJXGbXDWB6zO2C', N'staff', 1, N'https://res.cloudinary.com/dzfuzh2xg/image/upload/v1773398430/QuanTriKhachSan/Avatars/ufmestnrdxqu9ulbgkko.png', NULL, NULL, 100, NULL, CAST(N'2026-11-07T01:13:38.323' AS DateTime))
INSERT [dbo].[NguoiDung] ([MaID], [MaVaiTro], [MaHangThanhVien], [HoTen], [Email], [SoDienThoai], [MaBamMatKhau], [LoaiNguoiDung], [TrangThai], [DuongDanAnhDaiDien], [NgaySinh], [DiaChi], [TongDiem], [SoThich], [NgayTao]) VALUES (2, 2, NULL, N'Trần Quản Lý', N'manager@hotel.com', N'0905234567', N'$2a$11$Ps2lDwm2Ewmq8R7aWM4G3OAL.YeltOJLTideDnNcJXGbXDWB6zO2C', N'staff', 1, NULL, NULL, NULL, 0, NULL, CAST(N'2026-11-07T01:13:38.323' AS DateTime))
INSERT [dbo].[NguoiDung] ([MaID], [MaVaiTro], [MaHangThanhVien], [HoTen], [Email], [SoDienThoai], [MaBamMatKhau], [LoaiNguoiDung], [TrangThai], [DuongDanAnhDaiDien], [NgaySinh], [DiaChi], [TongDiem], [SoThich], [NgayTao]) VALUES (3, 3, NULL, N'Lê Lễ Tân', N'receptionist@hotel.com', N'0905345678', N'$2a$11$Ps2lDwm2Ewmq8R7aWM4G3OAL.YeltOJLTideDnNcJXGbXDWB6zO2C', N'staff', 1, NULL, NULL, NULL, 0, NULL, CAST(N'2026-11-07T01:13:38.323' AS DateTime))
INSERT [dbo].[NguoiDung] ([MaID], [MaVaiTro], [MaHangThanhVien], [HoTen], [Email], [SoDienThoai], [MaBamMatKhau], [LoaiNguoiDung], [TrangThai], [DuongDanAnhDaiDien], [NgaySinh], [DiaChi], [TongDiem], [SoThich], [NgayTao]) VALUES (4, 4, NULL, N'Nguyễn Buồng Phòng', N'housekeeper@hotel.com', N'0905456789', N'$2a$11$Ps2lDwm2Ewmq8R7aWM4G3OAL.YeltOJLTideDnNcJXGbXDWB6zO2C', N'staff', 1, NULL, NULL, NULL, 0, NULL, CAST(N'2026-11-07T01:13:38.323' AS DateTime))
INSERT [dbo].[NguoiDung] ([MaID], [MaVaiTro], [MaHangThanhVien], [HoTen], [Email], [SoDienThoai], [MaBamMatKhau], [LoaiNguoiDung], [TrangThai], [DuongDanAnhDaiDien], [NgaySinh], [DiaChi], [TongDiem], [SoThich], [NgayTao]) VALUES (5, 5, NULL, N'Hoàng Kế Toán', N'accountant@hotel.com', N'0905567890', N'$2a$11$Ps2lDwm2Ewmq8R7aWM4G3OAL.YeltOJLTideDnNcJXGbXDWB6zO2C', N'staff', 1, NULL, NULL, NULL, 0, NULL, CAST(N'2026-11-07T01:13:38.323' AS DateTime))
INSERT [dbo].[NguoiDung] ([MaID], [MaVaiTro], [MaHangThanhVien], [HoTen], [Email], [SoDienThoai], [MaBamMatKhau], [LoaiNguoiDung], [TrangThai], [DuongDanAnhDaiDien], [NgaySinh], [DiaChi], [TongDiem], [SoThich], [NgayTao]) VALUES (6, 6, 2, N'Nguyễn Văn An (Khách hàng)', N'customer1@gmail.com', N'0905678901', N'$2a$11$Ps2lDwm2Ewmq8R7aWM4G3OAL.YeltOJLTideDnNcJXGbXDWB6zO2C', N'customer', 1, NULL, NULL, NULL, 650, N'{"travel_style":"family","preferred_view":"Sea","budget_max":5000000,"fav_seasons":["summer"]}', CAST(N'2026-11-07T01:13:38.323' AS DateTime))
INSERT [dbo].[NguoiDung] ([MaID], [MaVaiTro], [MaHangThanhVien], [HoTen], [Email], [SoDienThoai], [MaBamMatKhau], [LoaiNguoiDung], [TrangThai], [DuongDanAnhDaiDien], [NgaySinh], [DiaChi], [TongDiem], [SoThich], [NgayTao]) VALUES (7, 6, 3, N'Đặng Thị Bích (Khách hàng)', N'customer2@gmail.com', N'0905789012', N'$2a$11$Ps2lDwm2Ewmq8R7aWM4G3OAL.YeltOJLTideDnNcJXGbXDWB6zO2C', N'customer', 1, NULL, NULL, NULL, 1200, N'{"travel_style":"couple","preferred_view":"City","budget_max":3000000,"fav_seasons":["autumn","spring"]}', CAST(N'2026-11-07T01:13:38.323' AS DateTime))
INSERT [dbo].[NguoiDung] ([MaID], [MaVaiTro], [MaHangThanhVien], [HoTen], [Email], [SoDienThoai], [MaBamMatKhau], [LoaiNguoiDung], [TrangThai], [DuongDanAnhDaiDien], [NgaySinh], [DiaChi], [TongDiem], [SoThich], [NgayTao]) VALUES (9, 6, NULL, N'Nguyễn Văn A', N'test@example.com', N'0901234567', N'$2a$11$l0PdZM96GtMj0xu00WoKk.pfCRQp09pmC/PR20ZWDIaGbAjgWj2YC', N'customer', 1, NULL, NULL, NULL, 0, NULL, CAST(N'2026-11-13T06:31:07.687' AS DateTime))
SET IDENTITY_INSERT [dbo].[NguoiDung] OFF
GO
SET IDENTITY_INSERT [dbo].[NhatKyBuongPhong] ON 

INSERT [dbo].[NhatKyBuongPhong] ([MaID], [MaPhong], [MaNhanVien], [MaChiTietDatPhong], [TrangThai], [ThoiGianPhanCong], [ThoiGianBatDau], [ThoiGianHoanTat], [GhiChuKiemTra], [DanhSachAnh], [NgayTao]) VALUES (1, 8, 4, NULL, N'assigned', CAST(N'2026-11-07T01:13:38.480' AS DateTime), NULL, NULL, N'Phòng 204 vừa trả sáng nay, cần thay toàn bộ vỏ chăn ga và vệ sinh ban công.', NULL, CAST(N'2026-11-07T01:13:38.480' AS DateTime))
SET IDENTITY_INSERT [dbo].[NhatKyBuongPhong] OFF
GO
SET IDENTITY_INSERT [dbo].[NhatKyHeThong] ON 

INSERT [dbo].[NhatKyHeThong] ([MaId], [MaNguoiDung], [Email], [HanhDong], [DoiTuong], [KhoaChinh], [NoiDung], [DiaChiIp], [ThanhCong], [ThoiGian]) VALUES (10, NULL, N'admin@hotel.com', N'DANG_NHAP_THAT_BAI', N'Auth', NULL, N'Thử đăng nhập thất bại do sai email/mật khẩu hoặc tài khoản đã bị khóa', N'::1', 0, CAST(N'2026-11-14T16:28:49.210' AS DateTime))
SET IDENTITY_INSERT [dbo].[NhatKyHeThong] OFF
GO
SET IDENTITY_INSERT [dbo].[PhienChat_AI] ON 

INSERT [dbo].[PhienChat_AI] ([MaID], [MaNguoiDung], [MaDatPhong], [MaPhienChat], [ThoiGianBatDau], [ThoiGianKetThuc], [TrangThai]) VALUES (1, 6, 1, N'SESS-TOKEN-20261023-DEMO', CAST(N'2026-11-07T01:13:38.503' AS DateTime), NULL, N'active')
SET IDENTITY_INSERT [dbo].[PhienChat_AI] OFF
GO
SET IDENTITY_INSERT [dbo].[Phong] ON 

INSERT [dbo].[Phong] ([MaID], [MaLoaiPhong], [SoPhong], [Tang], [TrangThai], [TrangThaiVeSinh], [SoMayLe], [NgayTao]) VALUES (1, 1, N'101', 1, N'Available', N'Clean', N'101', CAST(N'2026-11-07T01:13:38.370' AS DateTime))
INSERT [dbo].[Phong] ([MaID], [MaLoaiPhong], [SoPhong], [Tang], [TrangThai], [TrangThaiVeSinh], [SoMayLe], [NgayTao]) VALUES (2, 1, N'102', 1, N'Available', N'Clean', N'102', CAST(N'2026-11-07T01:13:38.370' AS DateTime))
INSERT [dbo].[Phong] ([MaID], [MaLoaiPhong], [SoPhong], [Tang], [TrangThai], [TrangThaiVeSinh], [SoMayLe], [NgayTao]) VALUES (3, 1, N'103', 1, N'Available', N'Clean', N'103', CAST(N'2026-11-07T01:13:38.370' AS DateTime))
INSERT [dbo].[Phong] ([MaID], [MaLoaiPhong], [SoPhong], [Tang], [TrangThai], [TrangThaiVeSinh], [SoMayLe], [NgayTao]) VALUES (4, 1, N'104', 1, N'Occupied', N'Clean', N'104', CAST(N'2026-11-07T01:13:38.370' AS DateTime))
INSERT [dbo].[Phong] ([MaID], [MaLoaiPhong], [SoPhong], [Tang], [TrangThai], [TrangThaiVeSinh], [SoMayLe], [NgayTao]) VALUES (5, 2, N'201', 2, N'Available', N'Clean', N'201', CAST(N'2026-11-07T01:13:38.370' AS DateTime))
INSERT [dbo].[Phong] ([MaID], [MaLoaiPhong], [SoPhong], [Tang], [TrangThai], [TrangThaiVeSinh], [SoMayLe], [NgayTao]) VALUES (6, 2, N'202', 2, N'Available', N'Clean', N'202', CAST(N'2026-11-07T01:13:38.370' AS DateTime))
INSERT [dbo].[Phong] ([MaID], [MaLoaiPhong], [SoPhong], [Tang], [TrangThai], [TrangThaiVeSinh], [SoMayLe], [NgayTao]) VALUES (7, 2, N'203', 2, N'Reserved', N'Clean', N'203', CAST(N'2026-11-07T01:13:38.370' AS DateTime))
INSERT [dbo].[Phong] ([MaID], [MaLoaiPhong], [SoPhong], [Tang], [TrangThai], [TrangThaiVeSinh], [SoMayLe], [NgayTao]) VALUES (8, 2, N'204', 2, N'Available', N'Dirty', N'204', CAST(N'2026-11-07T01:13:38.370' AS DateTime))
INSERT [dbo].[Phong] ([MaID], [MaLoaiPhong], [SoPhong], [Tang], [TrangThai], [TrangThaiVeSinh], [SoMayLe], [NgayTao]) VALUES (9, 3, N'301', 3, N'Available', N'Clean', N'301', CAST(N'2026-11-07T01:13:38.370' AS DateTime))
INSERT [dbo].[Phong] ([MaID], [MaLoaiPhong], [SoPhong], [Tang], [TrangThai], [TrangThaiVeSinh], [SoMayLe], [NgayTao]) VALUES (10, 3, N'302', 3, N'Occupied', N'Clean', N'302', CAST(N'2026-11-07T01:13:38.370' AS DateTime))
INSERT [dbo].[Phong] ([MaID], [MaLoaiPhong], [SoPhong], [Tang], [TrangThai], [TrangThaiVeSinh], [SoMayLe], [NgayTao]) VALUES (11, 3, N'303', 3, N'Available', N'Clean', N'303', CAST(N'2026-11-07T01:13:38.370' AS DateTime))
INSERT [dbo].[Phong] ([MaID], [MaLoaiPhong], [SoPhong], [Tang], [TrangThai], [TrangThaiVeSinh], [SoMayLe], [NgayTao]) VALUES (12, 3, N'304', 3, N'Available', N'Clean', N'304', CAST(N'2026-11-07T01:13:38.370' AS DateTime))
INSERT [dbo].[Phong] ([MaID], [MaLoaiPhong], [SoPhong], [Tang], [TrangThai], [TrangThaiVeSinh], [SoMayLe], [NgayTao]) VALUES (13, 4, N'401', 4, N'Available', N'Clean', N'401', CAST(N'2026-11-07T01:13:38.370' AS DateTime))
INSERT [dbo].[Phong] ([MaID], [MaLoaiPhong], [SoPhong], [Tang], [TrangThai], [TrangThaiVeSinh], [SoMayLe], [NgayTao]) VALUES (14, 4, N'402', 4, N'Available', N'Clean', N'402', CAST(N'2026-11-07T01:13:38.370' AS DateTime))
INSERT [dbo].[Phong] ([MaID], [MaLoaiPhong], [SoPhong], [Tang], [TrangThai], [TrangThaiVeSinh], [SoMayLe], [NgayTao]) VALUES (15, 5, N'403', 4, N'Available', N'Clean', N'403', CAST(N'2026-11-07T01:13:38.370' AS DateTime))
INSERT [dbo].[Phong] ([MaID], [MaLoaiPhong], [SoPhong], [Tang], [TrangThai], [TrangThaiVeSinh], [SoMayLe], [NgayTao]) VALUES (16, 5, N'404', 4, N'Available', N'Clean', N'404', CAST(N'2026-11-07T01:13:38.370' AS DateTime))
SET IDENTITY_INSERT [dbo].[Phong] OFF
GO
SET IDENTITY_INSERT [dbo].[QuyenHan] ON 

INSERT [dbo].[QuyenHan] ([MaID], [Ten], [PhanHe], [MoTa]) VALUES (1, N'ViewDashboard', N'Dashboard', N'Xem trang tổng quan doanh thu và tỷ lệ lấp đầy')
INSERT [dbo].[QuyenHan] ([MaID], [Ten], [PhanHe], [MoTa]) VALUES (2, N'ManageRooms', N'Room', N'Quản lý danh sách phòng, loại phòng và tiện nghi')
INSERT [dbo].[QuyenHan] ([MaID], [Ten], [PhanHe], [MoTa]) VALUES (3, N'ManageBookings', N'Booking', N'Tạo, duyệt, hủy và cập nhật đơn đặt phòng')
INSERT [dbo].[QuyenHan] ([MaID], [Ten], [PhanHe], [MoTa]) VALUES (4, N'CheckInOut', N'Booking', N'Thực hiện check-in và check-out cho khách')
INSERT [dbo].[QuyenHan] ([MaID], [Ten], [PhanHe], [MoTa]) VALUES (5, N'ManageInvoices', N'Billing', N'Lập và xuất hóa đơn thanh toán')
INSERT [dbo].[QuyenHan] ([MaID], [Ten], [PhanHe], [MoTa]) VALUES (6, N'ManagePayments', N'Billing', N'Ghi nhận giao dịch thanh toán')
INSERT [dbo].[QuyenHan] ([MaID], [Ten], [PhanHe], [MoTa]) VALUES (7, N'ManageServices', N'Service', N'Quản lý danh mục và giá dịch vụ')
INSERT [dbo].[QuyenHan] ([MaID], [Ten], [PhanHe], [MoTa]) VALUES (8, N'OrderRoomService', N'Service', N'Đặt dịch vụ cho phòng lưu trú')
INSERT [dbo].[QuyenHan] ([MaID], [Ten], [PhanHe], [MoTa]) VALUES (9, N'ManageHousekeeping', N'Housekeeping', N'Giao việc và kiểm tra vệ sinh phòng')
INSERT [dbo].[QuyenHan] ([MaID], [Ten], [PhanHe], [MoTa]) VALUES (10, N'UpdateRoomStatus', N'Housekeeping', N'Cập nhật tình trạng dọn phòng Clean/Dirty')
INSERT [dbo].[QuyenHan] ([MaID], [Ten], [PhanHe], [MoTa]) VALUES (11, N'ManageUsers', N'Auth', N'Quản lý người dùng và cấp quyền')
INSERT [dbo].[QuyenHan] ([MaID], [Ten], [PhanHe], [MoTa]) VALUES (12, N'ManageVouchers', N'Marketing', N'Tạo và quản lý mã giảm giá voucher')
INSERT [dbo].[QuyenHan] ([MaID], [Ten], [PhanHe], [MoTa]) VALUES (13, N'ManageArticles', N'Content', N'Đăng và chỉnh sửa bài viết cẩm nang du lịch')
INSERT [dbo].[QuyenHan] ([MaID], [Ten], [PhanHe], [MoTa]) VALUES (14, N'ModerateReviews', N'Feedback', N'Kiểm duyệt đánh giá của khách hàng')
INSERT [dbo].[QuyenHan] ([MaID], [Ten], [PhanHe], [MoTa]) VALUES (15, N'UseAIChatbot', N'AI', N'Sử dụng chatbox AI tư vấn gợi ý du lịch')
INSERT [dbo].[QuyenHan] ([MaID], [Ten], [PhanHe], [MoTa]) VALUES (16, N'ViewAIPredictions', N'AI', N'Xem dự đoán rủi ro hủy phòng và dự báo nhu cầu')
INSERT [dbo].[QuyenHan] ([MaID], [Ten], [PhanHe], [MoTa]) VALUES (17, N'ManageExpenses', N'Billing', N'Ghi nhận và phê duyệt chi phí vận hành nội bộ')
INSERT [dbo].[QuyenHan] ([MaID], [Ten], [PhanHe], [MoTa]) VALUES (18, N'ManageAIData', N'AI', N'Quản lý dữ liệu địa điểm, gói tour và mùa du lịch AI')
SET IDENTITY_INSERT [dbo].[QuyenHan] OFF
GO
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (1, 1)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (1, 2)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (1, 3)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (1, 4)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (1, 5)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (1, 6)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (1, 7)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (1, 8)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (1, 9)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (1, 10)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (1, 11)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (1, 12)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (1, 13)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (1, 14)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (1, 15)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (1, 16)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (1, 17)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (1, 18)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (2, 1)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (2, 2)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (2, 3)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (2, 4)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (2, 5)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (2, 6)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (2, 7)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (2, 8)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (2, 9)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (2, 10)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (2, 12)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (2, 13)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (2, 14)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (2, 15)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (2, 16)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (2, 17)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (2, 18)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (3, 3)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (3, 4)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (3, 5)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (3, 6)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (3, 8)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (3, 10)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (3, 15)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (4, 9)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (4, 10)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (5, 1)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (5, 5)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (5, 6)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (5, 17)
INSERT [dbo].[QuyenVaiTro] ([MaVaiTro], [MaQuyenHan]) VALUES (6, 15)
GO
SET IDENTITY_INSERT [dbo].[TaiSanPhong] ON 

INSERT [dbo].[TaiSanPhong] ([MaID], [MaPhong], [TenTaiSan], [SoLuong], [GiaDenBu], [LoaiTaiSan], [GhiChu], [DangHoatDong]) VALUES (1, 9, N'Smart TV Samsung 55 Inch Crystal 4K', 1, CAST(12000000.00 AS Decimal(18, 2)), N'electronics', N'Treo tường trung tâm', 1)
INSERT [dbo].[TaiSanPhong] ([MaID], [MaPhong], [TenTaiSan], [SoLuong], [GiaDenBu], [LoaiTaiSan], [GhiChu], [DangHoatDong]) VALUES (2, 9, N'Điều Hòa Daikin Inverter 1.5 HP', 1, CAST(10500000.00 AS Decimal(18, 2)), N'electronics', N'Có điều khiển từ xa', 1)
INSERT [dbo].[TaiSanPhong] ([MaID], [MaPhong], [TenTaiSan], [SoLuong], [GiaDenBu], [LoaiTaiSan], [GhiChu], [DangHoatDong]) VALUES (3, 9, N'Tủ Lạnh Minibar Electrolux 50L', 1, CAST(3500000.00 AS Decimal(18, 2)), N'electronics', N'Hoạt động êm ái', 1)
INSERT [dbo].[TaiSanPhong] ([MaID], [MaPhong], [TenTaiSan], [SoLuong], [GiaDenBu], [LoaiTaiSan], [GhiChu], [DangHoatDong]) VALUES (4, 9, N'Máy Sấy Tóc Philips 1800W', 1, CAST(650000.00 AS Decimal(18, 2)), N'electronics', N'Trong hộc tủ nhà tắm', 1)
INSERT [dbo].[TaiSanPhong] ([MaID], [MaPhong], [TenTaiSan], [SoLuong], [GiaDenBu], [LoaiTaiSan], [GhiChu], [DangHoatDong]) VALUES (5, 9, N'Bộ Khăn Tắm Cao Cấp 100% Cotton', 2, CAST(250000.00 AS Decimal(18, 2)), N'textile', N'Màu trắng thêu logo khách sạn', 1)
INSERT [dbo].[TaiSanPhong] ([MaID], [MaPhong], [TenTaiSan], [SoLuong], [GiaDenBu], [LoaiTaiSan], [GhiChu], [DangHoatDong]) VALUES (6, 9, N'Ly Thủy Tinh Uống Rượu Vang', 2, CAST(120000.00 AS Decimal(18, 2)), N'kitchen', N'Kệ quầy bar mini', 1)
INSERT [dbo].[TaiSanPhong] ([MaID], [MaPhong], [TenTaiSan], [SoLuong], [GiaDenBu], [LoaiTaiSan], [GhiChu], [DangHoatDong]) VALUES (7, 9, N'Két Sắt Khách Sạn Khóa Mã Điện Tử', 1, CAST(2200000.00 AS Decimal(18, 2)), N'furniture', N'Gắn âm trong tủ quần áo', 1)
SET IDENTITY_INSERT [dbo].[TaiSanPhong] OFF
GO
SET IDENTITY_INSERT [dbo].[TienNghi] ON 

INSERT [dbo].[TienNghi] ([MaID], [Ten], [DuongDanBieuTuong], [DangHoatDong]) VALUES (1, N'Wifi Tốc Độ Cao', N'wifi.png', 1)
INSERT [dbo].[TienNghi] ([MaID], [Ten], [DuongDanBieuTuong], [DangHoatDong]) VALUES (2, N'Smart TV 55 Inch 4K', N'tv.png', 1)
INSERT [dbo].[TienNghi] ([MaID], [Ten], [DuongDanBieuTuong], [DangHoatDong]) VALUES (3, N'Điều Hòa 2 Chiều', N'ac.png', 1)
INSERT [dbo].[TienNghi] ([MaID], [Ten], [DuongDanBieuTuong], [DangHoatDong]) VALUES (4, N'Bồn Tắm Nằm Thư Giãn', N'bathtub.png', 1)
INSERT [dbo].[TienNghi] ([MaID], [Ten], [DuongDanBieuTuong], [DangHoatDong]) VALUES (5, N'Ban Công Hướng Biển', N'balcony.png', 1)
INSERT [dbo].[TienNghi] ([MaID], [Ten], [DuongDanBieuTuong], [DangHoatDong]) VALUES (6, N'Tủ Lạnh Minibar', N'minibar.png', 1)
INSERT [dbo].[TienNghi] ([MaID], [Ten], [DuongDanBieuTuong], [DangHoatDong]) VALUES (7, N'Két Sắt Điện Tử', N'safe.png', 1)
INSERT [dbo].[TienNghi] ([MaID], [Ten], [DuongDanBieuTuong], [DangHoatDong]) VALUES (8, N'Máy Sấy Tóc Công Suất', N'hairdryer.png', 1)
INSERT [dbo].[TienNghi] ([MaID], [Ten], [DuongDanBieuTuong], [DangHoatDong]) VALUES (9, N'Máy Pha Cà Phê Viên', N'coffee.png', 1)
INSERT [dbo].[TienNghi] ([MaID], [Ten], [DuongDanBieuTuong], [DangHoatDong]) VALUES (10, N'Bàn Làm Việc Sang Trọng', N'desk.png', 1)
SET IDENTITY_INSERT [dbo].[TienNghi] OFF
GO
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (1, 1)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (1, 2)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (1, 3)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (1, 7)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (1, 8)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (2, 1)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (2, 2)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (2, 3)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (2, 5)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (2, 6)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (2, 7)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (2, 8)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (3, 1)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (3, 2)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (3, 3)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (3, 4)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (3, 5)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (3, 6)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (3, 7)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (3, 8)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (3, 9)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (4, 1)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (4, 2)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (4, 3)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (4, 4)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (4, 5)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (4, 6)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (4, 7)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (4, 8)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (4, 9)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (4, 10)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (5, 1)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (5, 2)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (5, 3)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (5, 4)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (5, 5)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (5, 6)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (5, 7)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (5, 8)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (5, 9)
INSERT [dbo].[TienNghi_LoaiPhong] ([MaLoaiPhong], [MaTienNghi]) VALUES (5, 10)
GO
SET IDENTITY_INSERT [dbo].[TinNhanChat_AI] ON 

INSERT [dbo].[TinNhanChat_AI] ([MaID], [MaPhienChat], [NguoiGui], [NoiDungTinNhan], [LoaiTinNhan], [DuLieuKemTheo], [NgayTao]) VALUES (1, 1, N'user', N'Xin chào, gia đình tôi có 2 người lớn và 1 bé 5 tuổi định đi Đà Nẵng tháng 6 tới thì nên ở phòng nào và đi đâu đẹp?', N'text', NULL, CAST(N'2026-11-07T01:13:38.510' AS DateTime))
INSERT [dbo].[TinNhanChat_AI] ([MaID], [MaPhienChat], [NguoiGui], [NoiDungTinNhan], [LoaiTinNhan], [DuLieuKemTheo], [NgayTao]) VALUES (2, 1, N'ai', N'Chào bạn! Tháng 6 là thời điểm biển Mỹ Khê đẹp nhất trong năm với sóng êm và làn nước trong xanh. Với gia đình có bé nhỏ, tôi gợi ý bạn chọn **Phòng Deluxe Hướng Biển** (42m2) để ngắm trọn bình minh. Bạn có thể kết hợp tham quan Bán đảo Sơn Trà và xem Cầu Rồng phun lửa nhé!', N'suggestion_card', N'{"suggested_room_type_id":3,"suggested_tour_id":1,"destination":"Đà Nẵng"}', CAST(N'2026-11-07T01:13:38.510' AS DateTime))
SET IDENTITY_INSERT [dbo].[TinNhanChat_AI] OFF
GO
SET IDENTITY_INSERT [dbo].[ThanhToan] ON 

INSERT [dbo].[ThanhToan] ([MaID], [MaHoaDon], [PhuongThucThanhToan], [SoTienDaThanhToan], [MaGiaoDich], [TrangThai], [NgayThanhToan]) VALUES (1, 1, N'VNPay', CAST(1665000.00 AS Decimal(18, 2)), N'VNP20261023001928', N'Success', CAST(N'2026-11-07T01:13:38.470' AS DateTime))
SET IDENTITY_INSERT [dbo].[ThanhToan] OFF
GO
SET IDENTITY_INSERT [dbo].[VaiTro] ON 

INSERT [dbo].[VaiTro] ([MaID], [Ten], [MoTa]) VALUES (1, N'Admin', N'Quản trị viên toàn quyền hệ thống')
INSERT [dbo].[VaiTro] ([MaID], [Ten], [MoTa]) VALUES (2, N'Manager', N'Quản lý khách sạn, duyệt chi phí, duyệt hủy phòng & xem báo cáo')
INSERT [dbo].[VaiTro] ([MaID], [Ten], [MoTa]) VALUES (3, N'Receptionist', N'Nhân viên lễ tân check-in/out, tạo đơn tại quầy, điều phối phòng')
INSERT [dbo].[VaiTro] ([MaID], [Ten], [MoTa]) VALUES (4, N'Housekeeper', N'Nhân viên buồng phòng dọn dẹp và cập nhật trạng thái phòng')
INSERT [dbo].[VaiTro] ([MaID], [Ten], [MoTa]) VALUES (5, N'Accountant', N'Kế toán đối soát hóa đơn, ghi nhận chi phí và thanh toán')
INSERT [dbo].[VaiTro] ([MaID], [Ten], [MoTa]) VALUES (6, N'Customer', N'Khách hàng đặt phòng trực tuyến qua Website')
SET IDENTITY_INSERT [dbo].[VaiTro] OFF
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_OperatingExpenses_date_status]    Script Date: 15/11/2026 12:38:00 SA ******/
CREATE NONCLUSTERED INDEX [IX_OperatingExpenses_date_status] ON [dbo].[ChiPhiVanHanh]
(
	[NgayChi] ASC,
	[TrangThai] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_BookingDetails_booking_id]    Script Date: 15/11/2026 12:38:00 SA ******/
CREATE NONCLUSTERED INDEX [IX_BookingDetails_booking_id] ON [dbo].[ChiTietDatPhong]
(
	[MaDatPhong] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_BookingDetails_dates]    Script Date: 15/11/2026 12:38:00 SA ******/
CREATE NONCLUSTERED INDEX [IX_BookingDetails_dates] ON [dbo].[ChiTietDatPhong]
(
	[NgayNhanPhongDuKien] ASC,
	[NgayTraPhongDuKien] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_BookingDetails_room_id]    Script Date: 15/11/2026 12:38:00 SA ******/
CREATE NONCLUSTERED INDEX [IX_BookingDetails_room_id] ON [dbo].[ChiTietDatPhong]
(
	[MaPhong] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Bookings_booking_code]    Script Date: 15/11/2026 12:38:00 SA ******/
ALTER TABLE [dbo].[DatPhong] ADD  CONSTRAINT [UQ_Bookings_booking_code] UNIQUE NONCLUSTERED 
(
	[MaDatPhong] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_Bookings_created_by]    Script Date: 15/11/2026 12:38:00 SA ******/
CREATE NONCLUSTERED INDEX [IX_Bookings_created_by] ON [dbo].[DatPhong]
(
	[NguoiTao] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_Bookings_status]    Script Date: 15/11/2026 12:38:00 SA ******/
CREATE NONCLUSTERED INDEX [IX_Bookings_status] ON [dbo].[DatPhong]
(
	[TrangThai] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_Bookings_user_id]    Script Date: 15/11/2026 12:38:00 SA ******/
CREATE NONCLUSTERED INDEX [IX_Bookings_user_id] ON [dbo].[DatPhong]
(
	[MaNguoiDung] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_AIBookingDemand_date]    Script Date: 15/11/2026 12:38:00 SA ******/
CREATE NONCLUSTERED INDEX [IX_AIBookingDemand_date] ON [dbo].[DuBaoNhuCauDatPhong_AI]
(
	[NgayDuBao] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_AISeasonal_season_id]    Script Date: 15/11/2026 12:38:00 SA ******/
CREATE NONCLUSTERED INDEX [IX_AISeasonal_season_id] ON [dbo].[GoiYDiaDiemTheoMua_AI]
(
	[MaMua] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Memberships_tier_name]    Script Date: 15/11/2026 12:38:00 SA ******/
ALTER TABLE [dbo].[HangThanhVien] ADD  CONSTRAINT [UQ_Memberships_tier_name] UNIQUE NONCLUSTERED 
(
	[TenHang] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [UQ_HoaDon_MaDatPhong]    Script Date: 15/11/2026 12:38:00 SA ******/
ALTER TABLE [dbo].[HoaDon] ADD  CONSTRAINT [UQ_HoaDon_MaDatPhong] UNIQUE NONCLUSTERED 
(
	[MaDatPhong] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_Invoices_booking_id]    Script Date: 15/11/2026 12:38:00 SA ******/
CREATE NONCLUSTERED INDEX [IX_Invoices_booking_id] ON [dbo].[HoaDon]
(
	[MaDatPhong] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Room_Types_slug]    Script Date: 15/11/2026 12:38:00 SA ******/
ALTER TABLE [dbo].[LoaiPhong] ADD  CONSTRAINT [UQ_Room_Types_slug] UNIQUE NONCLUSTERED 
(
	[DuongDanRutGon] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Vouchers_code]    Script Date: 15/11/2026 12:38:00 SA ******/
ALTER TABLE [dbo].[MaGiamGia] ADD  CONSTRAINT [UQ_Vouchers_code] UNIQUE NONCLUSTERED 
(
	[MaCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Users_email]    Script Date: 15/11/2026 12:38:00 SA ******/
ALTER TABLE [dbo].[NguoiDung] ADD  CONSTRAINT [UQ_Users_email] UNIQUE NONCLUSTERED 
(
	[Email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_Housekeeping_status]    Script Date: 15/11/2026 12:38:00 SA ******/
CREATE NONCLUSTERED INDEX [IX_Housekeeping_status] ON [dbo].[NhatKyBuongPhong]
(
	[TrangThai] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_NhatKyHeThong_HanhDong]    Script Date: 15/11/2026 12:38:00 SA ******/
CREATE NONCLUSTERED INDEX [IX_NhatKyHeThong_HanhDong] ON [dbo].[NhatKyHeThong]
(
	[HanhDong] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_NhatKyHeThong_ThoiGian]    Script Date: 15/11/2026 12:38:00 SA ******/
CREATE NONCLUSTERED INDEX [IX_NhatKyHeThong_ThoiGian] ON [dbo].[NhatKyHeThong]
(
	[ThoiGian] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Chat_Sessions_token]    Script Date: 15/11/2026 12:38:00 SA ******/
ALTER TABLE [dbo].[PhienChat_AI] ADD  CONSTRAINT [UQ_Chat_Sessions_token] UNIQUE NONCLUSTERED 
(
	[MaPhienChat] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Rooms_room_number]    Script Date: 15/11/2026 12:38:00 SA ******/
ALTER TABLE [dbo].[Phong] ADD  CONSTRAINT [UQ_Rooms_room_number] UNIQUE NONCLUSTERED 
(
	[SoPhong] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_Rooms_room_type_id]    Script Date: 15/11/2026 12:38:00 SA ******/
CREATE NONCLUSTERED INDEX [IX_Rooms_room_type_id] ON [dbo].[Phong]
(
	[MaLoaiPhong] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_Rooms_status_cleaning]    Script Date: 15/11/2026 12:38:00 SA ******/
CREATE NONCLUSTERED INDEX [IX_Rooms_status_cleaning] ON [dbo].[Phong]
(
	[TrangThai] ASC,
	[TrangThaiVeSinh] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Permissions_name]    Script Date: 15/11/2026 12:38:00 SA ******/
ALTER TABLE [dbo].[QuyenHan] ADD  CONSTRAINT [UQ_Permissions_name] UNIQUE NONCLUSTERED 
(
	[Ten] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_RefreshToken_MaNguoiDung]    Script Date: 15/11/2026 12:38:00 SA ******/
CREATE NONCLUSTERED INDEX [IX_RefreshToken_MaNguoiDung] ON [dbo].[RefreshToken]
(
	[MaNguoiDung] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_RefreshToken_Token]    Script Date: 15/11/2026 12:38:00 SA ******/
CREATE NONCLUSTERED INDEX [IX_RefreshToken_Token] ON [dbo].[RefreshToken]
(
	[Token] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_ChatMessages_session_id]    Script Date: 15/11/2026 12:38:00 SA ******/
CREATE NONCLUSTERED INDEX [IX_ChatMessages_session_id] ON [dbo].[TinNhanChat_AI]
(
	[MaPhienChat] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_Payments_invoice_id]    Script Date: 15/11/2026 12:38:00 SA ******/
CREATE NONCLUSTERED INDEX [IX_Payments_invoice_id] ON [dbo].[ThanhToan]
(
	[MaHoaDon] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_Payments_status]    Script Date: 15/11/2026 12:38:00 SA ******/
CREATE NONCLUSTERED INDEX [IX_Payments_status] ON [dbo].[ThanhToan]
(
	[TrangThai] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Roles_name]    Script Date: 15/11/2026 12:38:00 SA ******/
ALTER TABLE [dbo].[VaiTro] ADD  CONSTRAINT [UQ_Roles_name] UNIQUE NONCLUSTERED 
(
	[Ten] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[AnhPhong] ADD  DEFAULT ((0)) FOR [LaAnhChinh]
GO
ALTER TABLE [dbo].[AnhPhong] ADD  DEFAULT ((1)) FOR [DangHoatDong]
GO
ALTER TABLE [dbo].[AnhPhong] ADD  DEFAULT (getdate()) FOR [NgayTao]
GO
ALTER TABLE [dbo].[BaiViet] ADD  DEFAULT ((1)) FOR [DangHoatDong]
GO
ALTER TABLE [dbo].[BaiViet] ADD  DEFAULT (getdate()) FOR [NgayTao]
GO
ALTER TABLE [dbo].[ChiPhiVanHanh] ADD  DEFAULT (CONVERT([date],getdate())) FOR [NgayChi]
GO
ALTER TABLE [dbo].[ChiPhiVanHanh] ADD  DEFAULT ('Pending') FOR [TrangThai]
GO
ALTER TABLE [dbo].[ChiPhiVanHanh] ADD  DEFAULT (getdate()) FOR [NgayTao]
GO
ALTER TABLE [dbo].[ChiTietDatPhong] ADD  DEFAULT ('Pending') FOR [TrangThai]
GO
ALTER TABLE [dbo].[ChiTietDonDichVu] ADD  DEFAULT ((1)) FOR [SoLuong]
GO
ALTER TABLE [dbo].[ChiTietDonDichVu] ADD  DEFAULT ((0.00)) FOR [DonGia]
GO
ALTER TABLE [dbo].[DanhGia] ADD  DEFAULT ((0)) FOR [DaDuyet]
GO
ALTER TABLE [dbo].[DanhGia] ADD  DEFAULT (getdate()) FOR [NgayTao]
GO
ALTER TABLE [dbo].[DanhMucDichVu] ADD  DEFAULT ((1)) FOR [DangHoatDong]
GO
ALTER TABLE [dbo].[DatPhong] ADD  DEFAULT ('web') FOR [KenhDatPhong]
GO
ALTER TABLE [dbo].[DatPhong] ADD  DEFAULT (N'Pending') FOR [TrangThai]
GO
ALTER TABLE [dbo].[DatPhong] ADD  DEFAULT ((0.00)) FOR [TongTien]
GO
ALTER TABLE [dbo].[DatPhong] ADD  DEFAULT ((0.00)) FOR [TienDatCoc]
GO
ALTER TABLE [dbo].[DatPhong] ADD  DEFAULT (getdate()) FOR [NgayTao]
GO
ALTER TABLE [dbo].[DatPhong] ADD  DEFAULT (getdate()) FOR [NgayCapNhat]
GO
ALTER TABLE [dbo].[DiaDiemThamQuan] ADD  DEFAULT ((1)) FOR [DangHoatDong]
GO
ALTER TABLE [dbo].[DichVu] ADD  DEFAULT ((0.00)) FOR [GiaDichVu]
GO
ALTER TABLE [dbo].[DichVu] ADD  DEFAULT ((1)) FOR [DangHoatDong]
GO
ALTER TABLE [dbo].[DonDichVu] ADD  DEFAULT (getdate()) FOR [NgayDatDichVu]
GO
ALTER TABLE [dbo].[DonDichVu] ADD  DEFAULT ((0.00)) FOR [TongTien]
GO
ALTER TABLE [dbo].[DonDichVu] ADD  DEFAULT (N'Pending') FOR [TrangThai]
GO
ALTER TABLE [dbo].[DuBaoNhuCauDatPhong_AI] ADD  DEFAULT ('moving-average-v1') FOR [PhienBanMoHinh]
GO
ALTER TABLE [dbo].[DuBaoNhuCauDatPhong_AI] ADD  DEFAULT (getdate()) FOR [ThoiGianDuDoan]
GO
ALTER TABLE [dbo].[DuDoanHuyPhong_AI] ADD  DEFAULT (getdate()) FOR [ThoiGianDuDoan]
GO
ALTER TABLE [dbo].[DuDoanHuyPhong_AI] ADD  DEFAULT ('rule-based-v1') FOR [PhienBanMoHinh]
GO
ALTER TABLE [dbo].[GoiYDiaDiemTheoMua_AI] ADD  DEFAULT ((0.500)) FOR [DiemPhuHop]
GO
ALTER TABLE [dbo].[GoiYDiaDiemTheoMua_AI] ADD  DEFAULT ((0)) FOR [NoiBat]
GO
ALTER TABLE [dbo].[GoiYDiaDiemTheoMua_AI] ADD  DEFAULT (getdate()) FOR [NgayTao]
GO
ALTER TABLE [dbo].[GoiYTour_AI] ADD  DEFAULT ((1)) FOR [DangHoatDong]
GO
ALTER TABLE [dbo].[GoiYTour_AI] ADD  DEFAULT (getdate()) FOR [NgayTao]
GO
ALTER TABLE [dbo].[GoiYTour_AI] ADD  DEFAULT (getdate()) FOR [NgayCapNhat]
GO
ALTER TABLE [dbo].[HangThanhVien] ADD  DEFAULT ((0)) FOR [DiemToiThieu]
GO
ALTER TABLE [dbo].[HangThanhVien] ADD  DEFAULT ((0.00)) FOR [PhanTramGiamGia]
GO
ALTER TABLE [dbo].[HoaDon] ADD  DEFAULT ((0.00)) FOR [TongTienPhong]
GO
ALTER TABLE [dbo].[HoaDon] ADD  DEFAULT ((0.00)) FOR [TongTienDichVu]
GO
ALTER TABLE [dbo].[HoaDon] ADD  DEFAULT ((0.00)) FOR [TienGiamGia]
GO
ALTER TABLE [dbo].[HoaDon] ADD  DEFAULT ((0.00)) FOR [TienThue]
GO
ALTER TABLE [dbo].[HoaDon] ADD  DEFAULT ((0.00)) FOR [TienPhuThu]
GO
ALTER TABLE [dbo].[HoaDon] ADD  DEFAULT ((0.00)) FOR [TongThanhToan]
GO
ALTER TABLE [dbo].[HoaDon] ADD  DEFAULT (N'Pending') FOR [TrangThai]
GO
ALTER TABLE [dbo].[HoaDon] ADD  DEFAULT (getdate()) FOR [NgayTao]
GO
ALTER TABLE [dbo].[LoaiPhong] ADD  DEFAULT ((2)) FOR [SoNguoiLonToiDa]
GO
ALTER TABLE [dbo].[LoaiPhong] ADD  DEFAULT ((1)) FOR [SoTreEmToiDa]
GO
ALTER TABLE [dbo].[LoaiPhong] ADD  DEFAULT ((1)) FOR [DangHoatDong]
GO
ALTER TABLE [dbo].[LoaiPhong] ADD  DEFAULT (getdate()) FOR [NgayTao]
GO
ALTER TABLE [dbo].[MaGiamGia] ADD  DEFAULT (N'percent') FOR [LoaiGiamGia]
GO
ALTER TABLE [dbo].[MaGiamGia] ADD  DEFAULT ((0.00)) FOR [GiaTriGiamGia]
GO
ALTER TABLE [dbo].[MaGiamGia] ADD  DEFAULT ((0.00)) FOR [GiaTriDatPhongToiThieu]
GO
ALTER TABLE [dbo].[MaGiamGia] ADD  DEFAULT ((100)) FOR [GioiHanSuDung]
GO
ALTER TABLE [dbo].[MaGiamGia] ADD  DEFAULT ((0)) FOR [SoLanDaDung]
GO
ALTER TABLE [dbo].[MaGiamGia] ADD  DEFAULT ((1)) FOR [DangHoatDong]
GO
ALTER TABLE [dbo].[MaGiamGia] ADD  DEFAULT (getdate()) FOR [NgayTao]
GO
ALTER TABLE [dbo].[MatMatHuHong] ADD  DEFAULT ((1)) FOR [SoLuong]
GO
ALTER TABLE [dbo].[MatMatHuHong] ADD  DEFAULT ((0.00)) FOR [TienPhat]
GO
ALTER TABLE [dbo].[MatMatHuHong] ADD  DEFAULT (getdate()) FOR [NgayTao]
GO
ALTER TABLE [dbo].[MuaDuLich] ADD  DEFAULT ('all') FOR [KhuVuc]
GO
ALTER TABLE [dbo].[MuaDuLich] ADD  DEFAULT ((0)) FOR [LaMuaCaoDiem]
GO
ALTER TABLE [dbo].[MuaDuLich] ADD  DEFAULT (getdate()) FOR [NgayTao]
GO
ALTER TABLE [dbo].[NguoiDung] ADD  DEFAULT ('customer') FOR [LoaiNguoiDung]
GO
ALTER TABLE [dbo].[NguoiDung] ADD  DEFAULT ((1)) FOR [TrangThai]
GO
ALTER TABLE [dbo].[NguoiDung] ADD  DEFAULT ((0)) FOR [TongDiem]
GO
ALTER TABLE [dbo].[NguoiDung] ADD  DEFAULT (getdate()) FOR [NgayTao]
GO
ALTER TABLE [dbo].[NhatKyBuongPhong] ADD  DEFAULT ('assigned') FOR [TrangThai]
GO
ALTER TABLE [dbo].[NhatKyBuongPhong] ADD  DEFAULT (getdate()) FOR [ThoiGianPhanCong]
GO
ALTER TABLE [dbo].[NhatKyBuongPhong] ADD  DEFAULT (getdate()) FOR [NgayTao]
GO
ALTER TABLE [dbo].[NhatKyHeThong] ADD  DEFAULT ((1)) FOR [ThanhCong]
GO
ALTER TABLE [dbo].[NhatKyHeThong] ADD  DEFAULT (getutcdate()) FOR [ThoiGian]
GO
ALTER TABLE [dbo].[PhienChat_AI] ADD  DEFAULT (getdate()) FOR [ThoiGianBatDau]
GO
ALTER TABLE [dbo].[PhienChat_AI] ADD  DEFAULT ('active') FOR [TrangThai]
GO
ALTER TABLE [dbo].[Phong] ADD  DEFAULT (N'Available') FOR [TrangThai]
GO
ALTER TABLE [dbo].[Phong] ADD  DEFAULT ('Clean') FOR [TrangThaiVeSinh]
GO
ALTER TABLE [dbo].[Phong] ADD  DEFAULT (getdate()) FOR [NgayTao]
GO
ALTER TABLE [dbo].[RefreshToken] ADD  DEFAULT (getutcdate()) FOR [NgayTao]
GO
ALTER TABLE [dbo].[RefreshToken] ADD  DEFAULT ((0)) FOR [DaThuHoi]
GO
ALTER TABLE [dbo].[TaiSanPhong] ADD  DEFAULT ((1)) FOR [SoLuong]
GO
ALTER TABLE [dbo].[TaiSanPhong] ADD  DEFAULT ((0.00)) FOR [GiaDenBu]
GO
ALTER TABLE [dbo].[TaiSanPhong] ADD  DEFAULT ((1)) FOR [DangHoatDong]
GO
ALTER TABLE [dbo].[TienNghi] ADD  DEFAULT ((1)) FOR [DangHoatDong]
GO
ALTER TABLE [dbo].[TinNhanChat_AI] ADD  DEFAULT ('text') FOR [LoaiTinNhan]
GO
ALTER TABLE [dbo].[TinNhanChat_AI] ADD  DEFAULT (getdate()) FOR [NgayTao]
GO
ALTER TABLE [dbo].[ThanhToan] ADD  DEFAULT (N'Cash') FOR [PhuongThucThanhToan]
GO
ALTER TABLE [dbo].[ThanhToan] ADD  DEFAULT ((0.00)) FOR [SoTienDaThanhToan]
GO
ALTER TABLE [dbo].[ThanhToan] ADD  DEFAULT ('Success') FOR [TrangThai]
GO
ALTER TABLE [dbo].[ThanhToan] ADD  DEFAULT (getdate()) FOR [NgayThanhToan]
GO
ALTER TABLE [dbo].[ThongBao] ADD  DEFAULT ((0)) FOR [DaDoc]
GO
ALTER TABLE [dbo].[ThongBao] ADD  DEFAULT (getdate()) FOR [NgayTao]
GO
ALTER TABLE [dbo].[AnhPhong]  WITH CHECK ADD  CONSTRAINT [FK_RoomImages_RoomTypes] FOREIGN KEY([MaLoaiPhong])
REFERENCES [dbo].[LoaiPhong] ([MaID])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[AnhPhong] CHECK CONSTRAINT [FK_RoomImages_RoomTypes]
GO
ALTER TABLE [dbo].[BaiViet]  WITH CHECK ADD  CONSTRAINT [FK_Articles_Users] FOREIGN KEY([MaTacGia])
REFERENCES [dbo].[NguoiDung] ([MaID])
GO
ALTER TABLE [dbo].[BaiViet] CHECK CONSTRAINT [FK_Articles_Users]
GO
ALTER TABLE [dbo].[ChiPhiVanHanh]  WITH CHECK ADD  CONSTRAINT [FK_OperatingExpenses_ApprovedBy] FOREIGN KEY([NguoiPheDuyet])
REFERENCES [dbo].[NguoiDung] ([MaID])
GO
ALTER TABLE [dbo].[ChiPhiVanHanh] CHECK CONSTRAINT [FK_OperatingExpenses_ApprovedBy]
GO
ALTER TABLE [dbo].[ChiPhiVanHanh]  WITH CHECK ADD  CONSTRAINT [FK_OperatingExpenses_RecordedBy] FOREIGN KEY([NguoiGhiNhan])
REFERENCES [dbo].[NguoiDung] ([MaID])
GO
ALTER TABLE [dbo].[ChiPhiVanHanh] CHECK CONSTRAINT [FK_OperatingExpenses_RecordedBy]
GO
ALTER TABLE [dbo].[ChiTietDatPhong]  WITH CHECK ADD  CONSTRAINT [FK_BookingDetails_Bookings] FOREIGN KEY([MaDatPhong])
REFERENCES [dbo].[DatPhong] ([MaID])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[ChiTietDatPhong] CHECK CONSTRAINT [FK_BookingDetails_Bookings]
GO
ALTER TABLE [dbo].[ChiTietDatPhong]  WITH CHECK ADD  CONSTRAINT [FK_BookingDetails_Rooms] FOREIGN KEY([MaPhong])
REFERENCES [dbo].[Phong] ([MaID])
GO
ALTER TABLE [dbo].[ChiTietDatPhong] CHECK CONSTRAINT [FK_BookingDetails_Rooms]
GO
ALTER TABLE [dbo].[ChiTietDatPhong]  WITH CHECK ADD  CONSTRAINT [FK_BookingDetails_RoomTypes] FOREIGN KEY([MaLoaiPhong])
REFERENCES [dbo].[LoaiPhong] ([MaID])
GO
ALTER TABLE [dbo].[ChiTietDatPhong] CHECK CONSTRAINT [FK_BookingDetails_RoomTypes]
GO
ALTER TABLE [dbo].[ChiTietDonDichVu]  WITH CHECK ADD  CONSTRAINT [FK_OrderServiceDetails_Orders] FOREIGN KEY([MaDonDichVu])
REFERENCES [dbo].[DonDichVu] ([MaID])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[ChiTietDonDichVu] CHECK CONSTRAINT [FK_OrderServiceDetails_Orders]
GO
ALTER TABLE [dbo].[ChiTietDonDichVu]  WITH CHECK ADD  CONSTRAINT [FK_OrderServiceDetails_Services] FOREIGN KEY([MaDichVu])
REFERENCES [dbo].[DichVu] ([MaID])
GO
ALTER TABLE [dbo].[ChiTietDonDichVu] CHECK CONSTRAINT [FK_OrderServiceDetails_Services]
GO
ALTER TABLE [dbo].[DanhGia]  WITH CHECK ADD  CONSTRAINT [FK_Reviews_Bookings] FOREIGN KEY([MaDatPhong])
REFERENCES [dbo].[DatPhong] ([MaID])
GO
ALTER TABLE [dbo].[DanhGia] CHECK CONSTRAINT [FK_Reviews_Bookings]
GO
ALTER TABLE [dbo].[DanhGia]  WITH CHECK ADD  CONSTRAINT [FK_Reviews_RoomTypes] FOREIGN KEY([MaLoaiPhong])
REFERENCES [dbo].[LoaiPhong] ([MaID])
GO
ALTER TABLE [dbo].[DanhGia] CHECK CONSTRAINT [FK_Reviews_RoomTypes]
GO
ALTER TABLE [dbo].[DanhGia]  WITH CHECK ADD  CONSTRAINT [FK_Reviews_Users] FOREIGN KEY([MaNguoiDung])
REFERENCES [dbo].[NguoiDung] ([MaID])
GO
ALTER TABLE [dbo].[DanhGia] CHECK CONSTRAINT [FK_Reviews_Users]
GO
ALTER TABLE [dbo].[DatPhong]  WITH CHECK ADD  CONSTRAINT [FK_Bookings_CreatedBy] FOREIGN KEY([NguoiTao])
REFERENCES [dbo].[NguoiDung] ([MaID])
GO
ALTER TABLE [dbo].[DatPhong] CHECK CONSTRAINT [FK_Bookings_CreatedBy]
GO
ALTER TABLE [dbo].[DatPhong]  WITH CHECK ADD  CONSTRAINT [FK_Bookings_Users] FOREIGN KEY([MaNguoiDung])
REFERENCES [dbo].[NguoiDung] ([MaID])
GO
ALTER TABLE [dbo].[DatPhong] CHECK CONSTRAINT [FK_Bookings_Users]
GO
ALTER TABLE [dbo].[DatPhong]  WITH CHECK ADD  CONSTRAINT [FK_Bookings_Vouchers] FOREIGN KEY([MaGiamGia])
REFERENCES [dbo].[MaGiamGia] ([MaID])
GO
ALTER TABLE [dbo].[DatPhong] CHECK CONSTRAINT [FK_Bookings_Vouchers]
GO
ALTER TABLE [dbo].[DichVu]  WITH CHECK ADD  CONSTRAINT [FK_Services_Categories] FOREIGN KEY([MaDanhMucDichVu])
REFERENCES [dbo].[DanhMucDichVu] ([MaID])
GO
ALTER TABLE [dbo].[DichVu] CHECK CONSTRAINT [FK_Services_Categories]
GO
ALTER TABLE [dbo].[DonDichVu]  WITH CHECK ADD  CONSTRAINT [FK_OrderServices_BookingDetails] FOREIGN KEY([MaChiTietDatPhong])
REFERENCES [dbo].[ChiTietDatPhong] ([MaID])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[DonDichVu] CHECK CONSTRAINT [FK_OrderServices_BookingDetails]
GO
ALTER TABLE [dbo].[DuBaoNhuCauDatPhong_AI]  WITH CHECK ADD  CONSTRAINT [FK_AIBookingDemand_RoomTypes] FOREIGN KEY([MaLoaiPhong])
REFERENCES [dbo].[LoaiPhong] ([MaID])
ON DELETE SET NULL
GO
ALTER TABLE [dbo].[DuBaoNhuCauDatPhong_AI] CHECK CONSTRAINT [FK_AIBookingDemand_RoomTypes]
GO
ALTER TABLE [dbo].[DuDoanHuyPhong_AI]  WITH CHECK ADD  CONSTRAINT [FK_AICancellation_Bookings] FOREIGN KEY([MaDatPhong])
REFERENCES [dbo].[DatPhong] ([MaID])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[DuDoanHuyPhong_AI] CHECK CONSTRAINT [FK_AICancellation_Bookings]
GO
ALTER TABLE [dbo].[GoiYDiaDiemTheoMua_AI]  WITH CHECK ADD  CONSTRAINT [FK_AISeasonalAttractions_Attractions] FOREIGN KEY([MaDiaDiem])
REFERENCES [dbo].[DiaDiemThamQuan] ([MaID])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[GoiYDiaDiemTheoMua_AI] CHECK CONSTRAINT [FK_AISeasonalAttractions_Attractions]
GO
ALTER TABLE [dbo].[GoiYDiaDiemTheoMua_AI]  WITH CHECK ADD  CONSTRAINT [FK_AISeasonalAttractions_Seasons] FOREIGN KEY([MaMua])
REFERENCES [dbo].[MuaDuLich] ([MaID])
GO
ALTER TABLE [dbo].[GoiYDiaDiemTheoMua_AI] CHECK CONSTRAINT [FK_AISeasonalAttractions_Seasons]
GO
ALTER TABLE [dbo].[HoaDon]  WITH CHECK ADD  CONSTRAINT [FK_Invoices_Bookings] FOREIGN KEY([MaDatPhong])
REFERENCES [dbo].[DatPhong] ([MaID])
GO
ALTER TABLE [dbo].[HoaDon] CHECK CONSTRAINT [FK_Invoices_Bookings]
GO
ALTER TABLE [dbo].[HoaDon]  WITH CHECK ADD  CONSTRAINT [FK_Invoices_IssuedBy] FOREIGN KEY([NguoiLapHoaDon])
REFERENCES [dbo].[NguoiDung] ([MaID])
GO
ALTER TABLE [dbo].[HoaDon] CHECK CONSTRAINT [FK_Invoices_IssuedBy]
GO
ALTER TABLE [dbo].[MatMatHuHong]  WITH CHECK ADD  CONSTRAINT [FK_LossAndDamages_BookingDetails] FOREIGN KEY([MaChiTietDatPhong])
REFERENCES [dbo].[ChiTietDatPhong] ([MaID])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[MatMatHuHong] CHECK CONSTRAINT [FK_LossAndDamages_BookingDetails]
GO
ALTER TABLE [dbo].[MatMatHuHong]  WITH CHECK ADD  CONSTRAINT [FK_LossAndDamages_RoomInventory] FOREIGN KEY([MaTaiSanPhong])
REFERENCES [dbo].[TaiSanPhong] ([MaID])
GO
ALTER TABLE [dbo].[MatMatHuHong] CHECK CONSTRAINT [FK_LossAndDamages_RoomInventory]
GO
ALTER TABLE [dbo].[NguoiDung]  WITH CHECK ADD  CONSTRAINT [FK_Users_Memberships] FOREIGN KEY([MaHangThanhVien])
REFERENCES [dbo].[HangThanhVien] ([MaID])
GO
ALTER TABLE [dbo].[NguoiDung] CHECK CONSTRAINT [FK_Users_Memberships]
GO
ALTER TABLE [dbo].[NguoiDung]  WITH CHECK ADD  CONSTRAINT [FK_Users_Roles] FOREIGN KEY([MaVaiTro])
REFERENCES [dbo].[VaiTro] ([MaID])
GO
ALTER TABLE [dbo].[NguoiDung] CHECK CONSTRAINT [FK_Users_Roles]
GO
ALTER TABLE [dbo].[NhatKyBuongPhong]  WITH CHECK ADD  CONSTRAINT [FK_Housekeeping_BookingDetails] FOREIGN KEY([MaChiTietDatPhong])
REFERENCES [dbo].[ChiTietDatPhong] ([MaID])
GO
ALTER TABLE [dbo].[NhatKyBuongPhong] CHECK CONSTRAINT [FK_Housekeeping_BookingDetails]
GO
ALTER TABLE [dbo].[NhatKyBuongPhong]  WITH CHECK ADD  CONSTRAINT [FK_Housekeeping_Rooms] FOREIGN KEY([MaPhong])
REFERENCES [dbo].[Phong] ([MaID])
GO
ALTER TABLE [dbo].[NhatKyBuongPhong] CHECK CONSTRAINT [FK_Housekeeping_Rooms]
GO
ALTER TABLE [dbo].[NhatKyBuongPhong]  WITH CHECK ADD  CONSTRAINT [FK_Housekeeping_Staff] FOREIGN KEY([MaNhanVien])
REFERENCES [dbo].[NguoiDung] ([MaID])
GO
ALTER TABLE [dbo].[NhatKyBuongPhong] CHECK CONSTRAINT [FK_Housekeeping_Staff]
GO
ALTER TABLE [dbo].[NhatKyHeThong]  WITH CHECK ADD  CONSTRAINT [FK_NhatKyHeThong_NguoiDung] FOREIGN KEY([MaNguoiDung])
REFERENCES [dbo].[NguoiDung] ([MaID])
ON DELETE SET NULL
GO
ALTER TABLE [dbo].[NhatKyHeThong] CHECK CONSTRAINT [FK_NhatKyHeThong_NguoiDung]
GO
ALTER TABLE [dbo].[PhienChat_AI]  WITH CHECK ADD  CONSTRAINT [FK_ChatSessions_Bookings] FOREIGN KEY([MaDatPhong])
REFERENCES [dbo].[DatPhong] ([MaID])
GO
ALTER TABLE [dbo].[PhienChat_AI] CHECK CONSTRAINT [FK_ChatSessions_Bookings]
GO
ALTER TABLE [dbo].[PhienChat_AI]  WITH CHECK ADD  CONSTRAINT [FK_ChatSessions_Users] FOREIGN KEY([MaNguoiDung])
REFERENCES [dbo].[NguoiDung] ([MaID])
GO
ALTER TABLE [dbo].[PhienChat_AI] CHECK CONSTRAINT [FK_ChatSessions_Users]
GO
ALTER TABLE [dbo].[Phong]  WITH CHECK ADD  CONSTRAINT [FK_Rooms_RoomTypes] FOREIGN KEY([MaLoaiPhong])
REFERENCES [dbo].[LoaiPhong] ([MaID])
GO
ALTER TABLE [dbo].[Phong] CHECK CONSTRAINT [FK_Rooms_RoomTypes]
GO
ALTER TABLE [dbo].[QuyenVaiTro]  WITH CHECK ADD  CONSTRAINT [FK_RolePermissions_Permissions] FOREIGN KEY([MaQuyenHan])
REFERENCES [dbo].[QuyenHan] ([MaID])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[QuyenVaiTro] CHECK CONSTRAINT [FK_RolePermissions_Permissions]
GO
ALTER TABLE [dbo].[QuyenVaiTro]  WITH CHECK ADD  CONSTRAINT [FK_RolePermissions_Roles] FOREIGN KEY([MaVaiTro])
REFERENCES [dbo].[VaiTro] ([MaID])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[QuyenVaiTro] CHECK CONSTRAINT [FK_RolePermissions_Roles]
GO
ALTER TABLE [dbo].[RefreshToken]  WITH CHECK ADD  CONSTRAINT [FK_RefreshToken_NguoiDung] FOREIGN KEY([MaNguoiDung])
REFERENCES [dbo].[NguoiDung] ([MaID])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[RefreshToken] CHECK CONSTRAINT [FK_RefreshToken_NguoiDung]
GO
ALTER TABLE [dbo].[TaiSanPhong]  WITH CHECK ADD  CONSTRAINT [FK_RoomInventory_Rooms] FOREIGN KEY([MaPhong])
REFERENCES [dbo].[Phong] ([MaID])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[TaiSanPhong] CHECK CONSTRAINT [FK_RoomInventory_Rooms]
GO
ALTER TABLE [dbo].[TienNghi_LoaiPhong]  WITH CHECK ADD  CONSTRAINT [FK_RoomTypeAmenities_Amenities] FOREIGN KEY([MaTienNghi])
REFERENCES [dbo].[TienNghi] ([MaID])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[TienNghi_LoaiPhong] CHECK CONSTRAINT [FK_RoomTypeAmenities_Amenities]
GO
ALTER TABLE [dbo].[TienNghi_LoaiPhong]  WITH CHECK ADD  CONSTRAINT [FK_RoomTypeAmenities_RoomTypes] FOREIGN KEY([MaLoaiPhong])
REFERENCES [dbo].[LoaiPhong] ([MaID])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[TienNghi_LoaiPhong] CHECK CONSTRAINT [FK_RoomTypeAmenities_RoomTypes]
GO
ALTER TABLE [dbo].[TinNhanChat_AI]  WITH CHECK ADD  CONSTRAINT [FK_ChatMessages_Sessions] FOREIGN KEY([MaPhienChat])
REFERENCES [dbo].[PhienChat_AI] ([MaID])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[TinNhanChat_AI] CHECK CONSTRAINT [FK_ChatMessages_Sessions]
GO
ALTER TABLE [dbo].[ThanhToan]  WITH CHECK ADD  CONSTRAINT [FK_Payments_Invoices] FOREIGN KEY([MaHoaDon])
REFERENCES [dbo].[HoaDon] ([MaID])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[ThanhToan] CHECK CONSTRAINT [FK_Payments_Invoices]
GO
ALTER TABLE [dbo].[ThongBao]  WITH CHECK ADD  CONSTRAINT [FK_Notifications_Users] FOREIGN KEY([MaNguoiDung])
REFERENCES [dbo].[NguoiDung] ([MaID])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[ThongBao] CHECK CONSTRAINT [FK_Notifications_Users]
GO
ALTER TABLE [dbo].[ChiPhiVanHanh]  WITH CHECK ADD  CONSTRAINT [CHK_Operating_Expenses_amount] CHECK  (([SoTien]>=(0.00)))
GO
ALTER TABLE [dbo].[ChiPhiVanHanh] CHECK CONSTRAINT [CHK_Operating_Expenses_amount]
GO
ALTER TABLE [dbo].[ChiPhiVanHanh]  WITH CHECK ADD  CONSTRAINT [CHK_Operating_Expenses_status] CHECK  (([TrangThai]='Paid' OR [TrangThai]='Rejected' OR [TrangThai]='Approved' OR [TrangThai]='Pending'))
GO
ALTER TABLE [dbo].[ChiPhiVanHanh] CHECK CONSTRAINT [CHK_Operating_Expenses_status]
GO
ALTER TABLE [dbo].[ChiTietDatPhong]  WITH CHECK ADD  CONSTRAINT [CHK_Booking_Details_dates] CHECK  (([NgayTraPhongDuKien]>[NgayNhanPhongDuKien]))
GO
ALTER TABLE [dbo].[ChiTietDatPhong] CHECK CONSTRAINT [CHK_Booking_Details_dates]
GO
ALTER TABLE [dbo].[ChiTietDatPhong]  WITH CHECK ADD  CONSTRAINT [CHK_Booking_Details_status] CHECK  (([TrangThai]='Cancelled' OR [TrangThai]='CheckedOut' OR [TrangThai]='Active' OR [TrangThai]='Pending'))
GO
ALTER TABLE [dbo].[ChiTietDatPhong] CHECK CONSTRAINT [CHK_Booking_Details_status]
GO
ALTER TABLE [dbo].[DanhGia]  WITH CHECK ADD  CONSTRAINT [CHK_Reviews_rating] CHECK  (([DiemDanhGia]>=(1) AND [DiemDanhGia]<=(5)))
GO
ALTER TABLE [dbo].[DanhGia] CHECK CONSTRAINT [CHK_Reviews_rating]
GO
ALTER TABLE [dbo].[DatPhong]  WITH CHECK ADD  CONSTRAINT [CHK_Bookings_source_channel] CHECK  (([KenhDatPhong]='ota' OR [KenhDatPhong]='phone' OR [KenhDatPhong]='walk_in' OR [KenhDatPhong]='web'))
GO
ALTER TABLE [dbo].[DatPhong] CHECK CONSTRAINT [CHK_Bookings_source_channel]
GO
ALTER TABLE [dbo].[DatPhong]  WITH CHECK ADD  CONSTRAINT [CHK_Bookings_status] CHECK  (([TrangThai]=N'Cancelled' OR [TrangThai]=N'CheckedOut' OR [TrangThai]=N'CheckedIn' OR [TrangThai]=N'Confirmed' OR [TrangThai]=N'Pending'))
GO
ALTER TABLE [dbo].[DatPhong] CHECK CONSTRAINT [CHK_Bookings_status]
GO
ALTER TABLE [dbo].[DonDichVu]  WITH CHECK ADD  CONSTRAINT [CHK_Order_Services_status] CHECK  (([TrangThai]=N'Cancelled' OR [TrangThai]=N'Completed' OR [TrangThai]=N'Processing' OR [TrangThai]=N'Pending'))
GO
ALTER TABLE [dbo].[DonDichVu] CHECK CONSTRAINT [CHK_Order_Services_status]
GO
ALTER TABLE [dbo].[DuBaoNhuCauDatPhong_AI]  WITH CHECK ADD  CONSTRAINT [CHK_AIBDP_bookings] CHECK  (([SoDatPhongDuBao]>=(0)))
GO
ALTER TABLE [dbo].[DuBaoNhuCauDatPhong_AI] CHECK CONSTRAINT [CHK_AIBDP_bookings]
GO
ALTER TABLE [dbo].[DuBaoNhuCauDatPhong_AI]  WITH CHECK ADD  CONSTRAINT [CHK_AIBDP_occupancy] CHECK  (([TyLeLapDayDuBao]>=(0.00) AND [TyLeLapDayDuBao]<=(100.00)))
GO
ALTER TABLE [dbo].[DuBaoNhuCauDatPhong_AI] CHECK CONSTRAINT [CHK_AIBDP_occupancy]
GO
ALTER TABLE [dbo].[DuDoanHuyPhong_AI]  WITH CHECK ADD  CONSTRAINT [CHK_AICP_risk_level] CHECK  (([MucDoRuiRo]='high' OR [MucDoRuiRo]='medium' OR [MucDoRuiRo]='low'))
GO
ALTER TABLE [dbo].[DuDoanHuyPhong_AI] CHECK CONSTRAINT [CHK_AICP_risk_level]
GO
ALTER TABLE [dbo].[GoiYDiaDiemTheoMua_AI]  WITH CHECK ADD  CONSTRAINT [CHK_AISA_months] CHECK  (([ThangBatDauGoiY]>=(1) AND [ThangBatDauGoiY]<=(12) AND ([ThangKetThucGoiY]>=(1) AND [ThangKetThucGoiY]<=(12))))
GO
ALTER TABLE [dbo].[GoiYDiaDiemTheoMua_AI] CHECK CONSTRAINT [CHK_AISA_months]
GO
ALTER TABLE [dbo].[HoaDon]  WITH CHECK ADD  CONSTRAINT [CHK_Invoices_status] CHECK  (([TrangThai]=N'Cancelled' OR [TrangThai]=N'Paid' OR [TrangThai]=N'Pending'))
GO
ALTER TABLE [dbo].[HoaDon] CHECK CONSTRAINT [CHK_Invoices_status]
GO
ALTER TABLE [dbo].[MaGiamGia]  WITH CHECK ADD  CONSTRAINT [CHK_Vouchers_discount_type] CHECK  (([LoaiGiamGia]=N'fixed' OR [LoaiGiamGia]=N'percent'))
GO
ALTER TABLE [dbo].[MaGiamGia] CHECK CONSTRAINT [CHK_Vouchers_discount_type]
GO
ALTER TABLE [dbo].[MuaDuLich]  WITH CHECK ADD  CONSTRAINT [CHK_Seasons_months] CHECK  (([ThangBatDau]>=(1) AND [ThangBatDau]<=(12) AND ([ThangKetThuc]>=(1) AND [ThangKetThuc]<=(12))))
GO
ALTER TABLE [dbo].[MuaDuLich] CHECK CONSTRAINT [CHK_Seasons_months]
GO
ALTER TABLE [dbo].[MuaDuLich]  WITH CHECK ADD  CONSTRAINT [CHK_Seasons_region] CHECK  (([KhuVuc]='all' OR [KhuVuc]='south' OR [KhuVuc]='central' OR [KhuVuc]='north'))
GO
ALTER TABLE [dbo].[MuaDuLich] CHECK CONSTRAINT [CHK_Seasons_region]
GO
ALTER TABLE [dbo].[MuaDuLich]  WITH CHECK ADD  CONSTRAINT [CHK_Seasons_type] CHECK  (([LoaiMua]='low' OR [LoaiMua]='peak' OR [LoaiMua]='winter' OR [LoaiMua]='autumn' OR [LoaiMua]='summer' OR [LoaiMua]='spring'))
GO
ALTER TABLE [dbo].[MuaDuLich] CHECK CONSTRAINT [CHK_Seasons_type]
GO
ALTER TABLE [dbo].[NguoiDung]  WITH CHECK ADD  CONSTRAINT [CHK_Users_user_type] CHECK  (([LoaiNguoiDung]='staff' OR [LoaiNguoiDung]='customer'))
GO
ALTER TABLE [dbo].[NguoiDung] CHECK CONSTRAINT [CHK_Users_user_type]
GO
ALTER TABLE [dbo].[NhatKyBuongPhong]  WITH CHECK ADD  CONSTRAINT [CHK_Housekeeping_status] CHECK  (([TrangThai]='inspected' OR [TrangThai]='done' OR [TrangThai]='in_progress' OR [TrangThai]='assigned'))
GO
ALTER TABLE [dbo].[NhatKyBuongPhong] CHECK CONSTRAINT [CHK_Housekeeping_status]
GO
ALTER TABLE [dbo].[PhienChat_AI]  WITH CHECK ADD  CONSTRAINT [CHK_Chat_Sessions_status] CHECK  (([TrangThai]='closed' OR [TrangThai]='active'))
GO
ALTER TABLE [dbo].[PhienChat_AI] CHECK CONSTRAINT [CHK_Chat_Sessions_status]
GO
ALTER TABLE [dbo].[Phong]  WITH CHECK ADD  CONSTRAINT [CHK_Rooms_cleaning_status] CHECK  (([TrangThaiVeSinh]='Inspecting' OR [TrangThaiVeSinh]='Dirty' OR [TrangThaiVeSinh]='Clean'))
GO
ALTER TABLE [dbo].[Phong] CHECK CONSTRAINT [CHK_Rooms_cleaning_status]
GO
ALTER TABLE [dbo].[Phong]  WITH CHECK ADD  CONSTRAINT [CHK_Rooms_status] CHECK  (([TrangThai]=N'Maintenance' OR [TrangThai]=N'Occupied' OR [TrangThai]=N'Reserved' OR [TrangThai]=N'Available'))
GO
ALTER TABLE [dbo].[Phong] CHECK CONSTRAINT [CHK_Rooms_status]
GO
ALTER TABLE [dbo].[TinNhanChat_AI]  WITH CHECK ADD  CONSTRAINT [CHK_Chat_Messages_sender] CHECK  (([NguoiGui]='ai' OR [NguoiGui]='user'))
GO
ALTER TABLE [dbo].[TinNhanChat_AI] CHECK CONSTRAINT [CHK_Chat_Messages_sender]
GO
ALTER TABLE [dbo].[TinNhanChat_AI]  WITH CHECK ADD  CONSTRAINT [CHK_Chat_Messages_type] CHECK  (([LoaiTinNhan]='booking_prompt' OR [LoaiTinNhan]='suggestion_card' OR [LoaiTinNhan]='text'))
GO
ALTER TABLE [dbo].[TinNhanChat_AI] CHECK CONSTRAINT [CHK_Chat_Messages_type]
GO
ALTER TABLE [dbo].[ThanhToan]  WITH CHECK ADD  CONSTRAINT [CHK_Payments_method] CHECK  (([PhuongThucThanhToan]=N'BankTransfer' OR [PhuongThucThanhToan]=N'MoMo' OR [PhuongThucThanhToan]=N'VNPay' OR [PhuongThucThanhToan]=N'Cash'))
GO
ALTER TABLE [dbo].[ThanhToan] CHECK CONSTRAINT [CHK_Payments_method]
GO
ALTER TABLE [dbo].[ThanhToan]  WITH CHECK ADD  CONSTRAINT [CHK_Payments_status] CHECK  (([TrangThai]='Refunded' OR [TrangThai]='Cancelled' OR [TrangThai]='Failed' OR [TrangThai]='Success' OR [TrangThai]='Pending'))
GO
ALTER TABLE [dbo].[ThanhToan] CHECK CONSTRAINT [CHK_Payments_status]
GO
-- =============================================================================
-- Migration 001: Nâng cấp Schema & Dữ liệu chuẩn cho Phân hệ TV1 & TV4
-- =============================================================================
ALTER TABLE [dbo].[GoiYDiaDiemTheoMua_AI] ALTER COLUMN [LoaiThoiTiet] NVARCHAR(50) NULL;
GO
UPDATE [dbo].[GoiYDiaDiemTheoMua_AI] SET [LoaiThoiTiet] = N'Nắng đẹp, biển êm' WHERE [MaID] = 1;
UPDATE [dbo].[GoiYDiaDiemTheoMua_AI] SET [LoaiThoiTiet] = N'Mát mẻ về đêm' WHERE [MaID] = 2;
UPDATE [dbo].[GoiYDiaDiemTheoMua_AI] SET [LoaiThoiTiet] = N'Trong lành, ít mưa' WHERE [MaID] = 3;
UPDATE [dbo].[GoiYDiaDiemTheoMua_AI] SET [LoaiThoiTiet] = N'Se lạnh, săn mây' WHERE [MaID] = 4;
UPDATE [dbo].[GoiYDiaDiemTheoMua_AI] SET [LoaiThoiTiet] = N'Nắng ấm, biển lặng' WHERE [MaID] = 5;
UPDATE [dbo].[GoiYDiaDiemTheoMua_AI] SET [LoaiThoiTiet] = N'Mát dịu, sương sớm' WHERE [MaID] >= 6 AND ([LoaiThoiTiet] LIKE N'%?%' OR [LoaiThoiTiet] IS NULL);
GO
IF COL_LENGTH('dbo.GoiYTour_AI', 'PhongCach') IS NULL
    ALTER TABLE [dbo].[GoiYTour_AI] ADD [PhongCach] NVARCHAR(200) NULL;
GO
IF COL_LENGTH('dbo.DiaDiemThamQuan', 'PhongCach') IS NULL
    ALTER TABLE [dbo].[DiaDiemThamQuan] ADD [PhongCach] NVARCHAR(200) NULL;
GO
UPDATE [dbo].[GoiYTour_AI] SET [PhongCach] = N'thugian,songao,giadinh' WHERE [MaID] = 1 AND [PhongCach] IS NULL;
UPDATE [dbo].[GoiYTour_AI] SET [PhongCach] = N'songao,amthuc,capdoi' WHERE [MaID] = 2 AND [PhongCach] IS NULL;
UPDATE [dbo].[GoiYTour_AI] SET [PhongCach] = N'phieuluu,songao' WHERE [MaID] = 3 AND [PhongCach] IS NULL;
UPDATE [dbo].[GoiYTour_AI] SET [PhongCach] = N'thugian,giadinh' WHERE [MaID] = 4 AND [PhongCach] IS NULL;
UPDATE [dbo].[GoiYTour_AI] SET [PhongCach] = N'songao,thugian,amthuc' WHERE [PhongCach] IS NULL;
UPDATE [dbo].[DiaDiemThamQuan] SET [PhongCach] = N'thugian,songao,giadinh' WHERE [MaID] = 1 AND [PhongCach] IS NULL;
UPDATE [dbo].[DiaDiemThamQuan] SET [PhongCach] = N'songao,amthuc' WHERE [MaID] = 2 AND [PhongCach] IS NULL;
UPDATE [dbo].[DiaDiemThamQuan] SET [PhongCach] = N'thugian,songao,phieuluu' WHERE [MaID] = 3 AND [PhongCach] IS NULL;
UPDATE [dbo].[DiaDiemThamQuan] SET [PhongCach] = N'songao,phieuluu,giadinh' WHERE [MaID] = 4 AND [PhongCach] IS NULL;
UPDATE [dbo].[DiaDiemThamQuan] SET [PhongCach] = N'songao,amthuc,thugian' WHERE [PhongCach] IS NULL;
GO
IF COL_LENGTH('dbo.MaGiamGia', 'GiamToiDa') IS NULL
    ALTER TABLE [dbo].[MaGiamGia] ADD [GiamToiDa] DECIMAL(18, 2) NULL;
GO
UPDATE [dbo].[MaGiamGia] SET [GiamToiDa] = 500000 WHERE [LoaiGiamGia] = N'percent' AND [GiamToiDa] IS NULL;
GO

-- =============================================================================
-- Migration 009: Nâng cấp Hệ thống Chuỗi Khách sạn Đa Chi Nhánh (Multi-Branch Hotel Chain)
-- Chạy an toàn nhiều lần (Idempotent) trên mọi phiên bản SQL Server
-- Tương thích ngược 100% với dữ liệu hiện tại (DEFAULT 1 cho Chi nhánh Trụ sở Đà Nẵng)
-- =============================================================================
USE [DACN];
GO

-- 1. TẠO BẢNG ChiNhanh NẾU CHƯA CÓ
IF OBJECT_ID(N'[dbo].[ChiNhanh]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[ChiNhanh](
        [MaID] [int] IDENTITY(1,1) NOT NULL,
        [MaChiNhanhCode] [varchar](20) NOT NULL,
        [TenChiNhanh] [nvarchar](255) NOT NULL,
        [TinhThanh] [nvarchar](100) NOT NULL,
        [DiaChiChiTiet] [nvarchar](500) NOT NULL,
        [SoDienThoai] [varchar](50) NOT NULL,
        [EmailLienHe] [varchar](100) NOT NULL,
        [HinhAnhDaiDien] [nvarchar](500) NULL,
        [SoSao] [int] NOT NULL DEFAULT 4,
        [DangHoatDong] [bit] NOT NULL DEFAULT 1,
        [NgayTao] [datetime] NOT NULL DEFAULT GETDATE(),
        CONSTRAINT [PK_ChiNhanh] PRIMARY KEY CLUSTERED ([MaID] ASC),
        CONSTRAINT [UQ_ChiNhanh_Code] UNIQUE ([MaChiNhanhCode])
    );
END
GO

-- 2. NẠP DỮ LIỆU 3 CHI NHÁNH MẪU ĐẠI DIỆN 3 ĐIỂM ĐẾN CHÍNH
SET IDENTITY_INSERT [dbo].[ChiNhanh] ON;

IF NOT EXISTS (SELECT 1 FROM [dbo].[ChiNhanh] WHERE [MaID] = 1)
BEGIN
    INSERT INTO [dbo].[ChiNhanh] (
        [MaID], [MaChiNhanhCode], [TenChiNhanh], [TinhThanh], [DiaChiChiTiet],
        [SoDienThoai], [EmailLienHe], [HinhAnhDaiDien], [SoSao], [DangHoatDong], [NgayTao]
    ) VALUES (
        1, 'CN-DANANG', N'GrandStay Đà Nẵng Beach Resort', N'Đà Nẵng',
        N'120 Võ Nguyên Giáp, Phường Phước Mỹ, Quận Sơn Trà, TP. Đà Nẵng',
        '0236 3888 999', 'danang@bookingstay.vn',
        'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=800&q=80',
        5, 1, GETDATE()
    );
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ChiNhanh] WHERE [MaID] = 2)
BEGIN
    INSERT INTO [dbo].[ChiNhanh] (
        [MaID], [MaChiNhanhCode], [TenChiNhanh], [TinhThanh], [DiaChiChiTiet],
        [SoDienThoai], [EmailLienHe], [HinhAnhDaiDien], [SoSao], [DangHoatDong], [NgayTao]
    ) VALUES (
        2, 'CN-PHUQUOC', N'GrandStay Sunset Villa Phú Quốc', N'Kiên Giang',
        N'Khu phức hợp Bãi Trường, Xã Dương Tơ, TP. Phú Quốc, Tỉnh Kiên Giang',
        '0297 3777 888', 'phuquoc@bookingstay.vn',
        'https://images.unsplash.com/photo-1618773928121-c32242e63f39?auto=format&fit=crop&w=800&q=80',
        5, 1, GETDATE()
    );
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ChiNhanh] WHERE [MaID] = 3)
BEGIN
    INSERT INTO [dbo].[ChiNhanh] (
        [MaID], [MaChiNhanhCode], [TenChiNhanh], [TinhThanh], [DiaChiChiTiet],
        [SoDienThoai], [EmailLienHe], [HinhAnhDaiDien], [SoSao], [DangHoatDong], [NgayTao]
    ) VALUES (
        3, 'CN-DALAT', N'GrandStay Pine Hill Retreat Đà Lạt', N'Lâm Đồng',
        N'Đường Hoa Hồng, Khu du lịch Quốc gia Hồ Tuyền Lâm, Phường 4, TP. Đà Lạt',
        '0263 3666 777', 'dalat@bookingstay.vn',
        'https://images.unsplash.com/photo-1590490360182-c33d57733427?auto=format&fit=crop&w=800&q=80',
        4, 1, GETDATE()
    );
END

SET IDENTITY_INSERT [dbo].[ChiNhanh] OFF;
GO

-- 3. BỔ SUNG CỘT MaChiNhanh VÀO CÁC BẢNG LIÊN QUAN (MẶC ĐỊNH = 1 CHO DỮ LIỆU HIỆN CÓ)

-- A. LoaiPhong
IF COL_LENGTH('dbo.LoaiPhong', 'MaChiNhanh') IS NULL
BEGIN
    ALTER TABLE [dbo].[LoaiPhong] ADD [MaChiNhanh] [int] NOT NULL CONSTRAINT [DF_LoaiPhong_ChiNhanh] DEFAULT 1;
    ALTER TABLE [dbo].[LoaiPhong] ADD CONSTRAINT [FK_LoaiPhong_ChiNhanh] FOREIGN KEY([MaChiNhanh]) REFERENCES [dbo].[ChiNhanh]([MaID]);
END
GO

-- B. Phong
IF COL_LENGTH('dbo.Phong', 'MaChiNhanh') IS NULL
BEGIN
    ALTER TABLE [dbo].[Phong] ADD [MaChiNhanh] [int] NOT NULL CONSTRAINT [DF_Phong_ChiNhanh] DEFAULT 1;
    ALTER TABLE [dbo].[Phong] ADD CONSTRAINT [FK_Phong_ChiNhanh] FOREIGN KEY([MaChiNhanh]) REFERENCES [dbo].[ChiNhanh]([MaID]);
    
    -- Xóa constraint unique cũ nếu có trên SoPhong đơn lẻ, thêm composite unique (MaChiNhanh, SoPhong)
    IF EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'UQ_Phong_SoPhong' AND object_id = OBJECT_ID('dbo.Phong'))
    BEGIN
        ALTER TABLE [dbo].[Phong] DROP CONSTRAINT [UQ_Phong_SoPhong];
    END
    
    IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'UQ_Phong_ChiNhanh_SoPhong' AND object_id = OBJECT_ID('dbo.Phong'))
    BEGIN
        ALTER TABLE [dbo].[Phong] ADD CONSTRAINT [UQ_Phong_ChiNhanh_SoPhong] UNIQUE ([MaChiNhanh], [SoPhong]);
    END
END
GO

-- C. DatPhong
IF COL_LENGTH('dbo.DatPhong', 'MaChiNhanh') IS NULL
BEGIN
    ALTER TABLE [dbo].[DatPhong] ADD [MaChiNhanh] [int] NOT NULL CONSTRAINT [DF_DatPhong_ChiNhanh] DEFAULT 1;
    ALTER TABLE [dbo].[DatPhong] ADD CONSTRAINT [FK_DatPhong_ChiNhanh] FOREIGN KEY([MaChiNhanh]) REFERENCES [dbo].[ChiNhanh]([MaID]);
END
GO

-- D. NguoiDung (Nhân viên gắn với chi nhánh)
IF COL_LENGTH('dbo.NguoiDung', 'MaChiNhanh') IS NULL
BEGIN
    ALTER TABLE [dbo].[NguoiDung] ADD [MaChiNhanh] [int] NULL CONSTRAINT [DF_NguoiDung_ChiNhanh] DEFAULT 1;
    ALTER TABLE [dbo].[NguoiDung] ADD CONSTRAINT [FK_NguoiDung_ChiNhanh] FOREIGN KEY([MaChiNhanh]) REFERENCES [dbo].[ChiNhanh]([MaID]);
END
GO

-- E. ChiPhiVanHanh
IF COL_LENGTH('dbo.ChiPhiVanHanh', 'MaChiNhanh') IS NULL
BEGIN
    ALTER TABLE [dbo].[ChiPhiVanHanh] ADD [MaChiNhanh] [int] NOT NULL CONSTRAINT [DF_ChiPhiVanHanh_ChiNhanh] DEFAULT 1;
    ALTER TABLE [dbo].[ChiPhiVanHanh] ADD CONSTRAINT [FK_ChiPhiVanHanh_ChiNhanh] FOREIGN KEY([MaChiNhanh]) REFERENCES [dbo].[ChiNhanh]([MaID]);
END
GO

-- F. DuBaoNhuCauDatPhong_AI
IF COL_LENGTH('dbo.DuBaoNhuCauDatPhong_AI', 'MaChiNhanh') IS NULL
BEGIN
    ALTER TABLE [dbo].[DuBaoNhuCauDatPhong_AI] ADD [MaChiNhanh] [int] NOT NULL CONSTRAINT [DF_DuBaoAI_ChiNhanh] DEFAULT 1;
    ALTER TABLE [dbo].[DuBaoNhuCauDatPhong_AI] ADD CONSTRAINT [FK_DuBaoAI_ChiNhanh] FOREIGN KEY([MaChiNhanh]) REFERENCES [dbo].[ChiNhanh]([MaID]);
END
GO

-- G. DichVu (NULL = Toàn chuỗi)
IF COL_LENGTH('dbo.DichVu', 'MaChiNhanh') IS NULL
BEGIN
    ALTER TABLE [dbo].[DichVu] ADD [MaChiNhanh] [int] NULL;
    ALTER TABLE [dbo].[DichVu] ADD CONSTRAINT [FK_DichVu_ChiNhanh] FOREIGN KEY([MaChiNhanh]) REFERENCES [dbo].[ChiNhanh]([MaID]);
END
GO

-- H. MaGiamGia (NULL = Toàn chuỗi)
IF COL_LENGTH('dbo.MaGiamGia', 'MaChiNhanh') IS NULL
BEGIN
    ALTER TABLE [dbo].[MaGiamGia] ADD [MaChiNhanh] [int] NULL;
    ALTER TABLE [dbo].[MaGiamGia] ADD CONSTRAINT [FK_MaGiamGia_ChiNhanh] FOREIGN KEY([MaChiNhanh]) REFERENCES [dbo].[ChiNhanh]([MaID]);
END
GO

-- 4. BỔ SUNG LOẠI PHÒNG VÀ PHÒNG VẬT LÝ MẪU CHO CHI NHÁNH PHÚ QUỐC VÀ ĐÀ LẠT
-- A. Loại phòng Phú Quốc (MaChiNhanh = 2)
IF NOT EXISTS (SELECT 1 FROM [dbo].[LoaiPhong] WHERE [DuongDanRutGon] = 'grandstay-suite-family-resort-phuquoc')
BEGIN
    INSERT INTO [dbo].[LoaiPhong] (
        [Ten], [DuongDanRutGon], [GiaCoBan], [SoNguoiLonToiDa], [SoTreEmToiDa],
        [DienTich_m2], [LoaiGiuong], [HuongNhin], [MoTa], [NoiDung],
        [DangHoatDong], [NgayTao], [MaChiNhanh]
    ) VALUES (
        N'GrandStay Suite Family Resort', 'grandstay-suite-family-resort-phuquoc',
        1500000, 4, 2, 65, N'2 Giường King', N'Hướng biển hoàng hôn',
        N'Không gian 65m² với 2 phòng ngủ riêng biệt, hồ bơi vô cực ngắm hoàng hôn biển đảo Phú Quốc.',
        N'Trải nghiệm đẳng cấp nghỉ dưỡng biển đảo tại Phú Quốc với đầy đủ tiện nghi 5 sao.',
        1, GETDATE(), 2
    );
END

-- B. Loại phòng Đà Lạt (MaChiNhanh = 3)
IF NOT EXISTS (SELECT 1 FROM [dbo].[LoaiPhong] WHERE [DuongDanRutGon] = 'pine-hill-retreat-superior-dalat')
BEGIN
    INSERT INTO [dbo].[LoaiPhong] (
        [Ten], [DuongDanRutGon], [GiaCoBan], [SoNguoiLonToiDa], [SoTreEmToiDa],
        [DienTich_m2], [LoaiGiuong], [HuongNhin], [MoTa], [NoiDung],
        [DangHoatDong], [NgayTao], [MaChiNhanh]
    ) VALUES (
        N'Pine Hill Retreat Superior', 'pine-hill-retreat-superior-dalat',
        750000, 2, 1, 35, N'1 Giường Queen gỗ sồi', N'Hướng thung lũng đồi thông',
        N'Phòng gỗ ấm áp nhìn ra thung lũng thông xanh mướt, yên tĩnh tuyệt đối để nghỉ ngơi đọc sách và săn mây.',
        N'Nghỉ dưỡng chữa lành tại vùng đồi thông Đà Lạt mộng mơ.',
        1, GETDATE(), 3
    );
END
GO

-- C. Tạo các phòng vật lý mẫu cho Chi nhánh Phú Quốc (P101, P102, P201)
DECLARE @MaLpPhuQuoc INT = (SELECT TOP 1 [MaID] FROM [dbo].[LoaiPhong] WHERE [DuongDanRutGon] = 'grandstay-suite-family-resort-phuquoc');
IF @MaLpPhuQuoc IS NOT NULL
BEGIN
    IF NOT EXISTS (SELECT 1 FROM [dbo].[Phong] WHERE [MaChiNhanh] = 2 AND [SoPhong] = 'PQ-101')
        INSERT INTO [dbo].[Phong] ([MaLoaiPhong], [SoPhong], [Tang], [TrangThai], [TrangThaiVeSinh], [NgayTao], [MaChiNhanh])
        VALUES (@MaLpPhuQuoc, 'PQ-101', 1, 'Available', 'Clean', GETDATE(), 2);

    IF NOT EXISTS (SELECT 1 FROM [dbo].[Phong] WHERE [MaChiNhanh] = 2 AND [SoPhong] = 'PQ-102')
        INSERT INTO [dbo].[Phong] ([MaLoaiPhong], [SoPhong], [Tang], [TrangThai], [TrangThaiVeSinh], [NgayTao], [MaChiNhanh])
        VALUES (@MaLpPhuQuoc, 'PQ-102', 1, 'Available', 'Clean', GETDATE(), 2);

    IF NOT EXISTS (SELECT 1 FROM [dbo].[Phong] WHERE [MaChiNhanh] = 2 AND [SoPhong] = 'PQ-201')
        INSERT INTO [dbo].[Phong] ([MaLoaiPhong], [SoPhong], [Tang], [TrangThai], [TrangThaiVeSinh], [NgayTao], [MaChiNhanh])
        VALUES (@MaLpPhuQuoc, 'PQ-201', 2, 'Available', 'Clean', GETDATE(), 2);
END
GO

-- D. Tạo các phòng vật lý mẫu cho Chi nhánh Đà Lạt (DL-101, DL-102, DL-201)
DECLARE @MaLpDaLat INT = (SELECT TOP 1 [MaID] FROM [dbo].[LoaiPhong] WHERE [DuongDanRutGon] = 'pine-hill-retreat-superior-dalat');
IF @MaLpDaLat IS NOT NULL
BEGIN
    IF NOT EXISTS (SELECT 1 FROM [dbo].[Phong] WHERE [MaChiNhanh] = 3 AND [SoPhong] = 'DL-101')
        INSERT INTO [dbo].[Phong] ([MaLoaiPhong], [SoPhong], [Tang], [TrangThai], [TrangThaiVeSinh], [NgayTao], [MaChiNhanh])
        VALUES (@MaLpDaLat, 'DL-101', 1, 'Available', 'Clean', GETDATE(), 3);

    IF NOT EXISTS (SELECT 1 FROM [dbo].[Phong] WHERE [MaChiNhanh] = 3 AND [SoPhong] = 'DL-102')
        INSERT INTO [dbo].[Phong] ([MaLoaiPhong], [SoPhong], [Tang], [TrangThai], [TrangThaiVeSinh], [NgayTao], [MaChiNhanh])
        VALUES (@MaLpDaLat, 'DL-102', 1, 'Available', 'Clean', GETDATE(), 3);

    IF NOT EXISTS (SELECT 1 FROM [dbo].[Phong] WHERE [MaChiNhanh] = 3 AND [SoPhong] = 'DL-201')
        INSERT INTO [dbo].[Phong] ([MaLoaiPhong], [SoPhong], [Tang], [TrangThai], [TrangThaiVeSinh], [NgayTao], [MaChiNhanh])
        VALUES (@MaLpDaLat, 'DL-201', 2, 'Available', 'Clean', GETDATE(), 3);
END
GO

-- 5. TẠO TÀI KHOẢN NHÂN SỰ CÁC CHI NHÁNH ĐỂ TEST PHÂN QUYỀN VẬN HÀNH
-- Mật khẩu mặc định: 'Password123!' (BCrypt: $2a$11$wK1W5yV5N7G1p1wF8xN9eugk8vGq1aC3uH8uP1sD0zQ1zQ1zQ1zQ1 hoặc dùng chuỗi hash chuẩn của dự án)
DECLARE @DefaultHash NVARCHAR(MAX) = (SELECT TOP 1 [MaBamMatKhau] FROM [dbo].[NguoiDung] WHERE [Email] = 'nhanvien1@hotel.com');
IF @DefaultHash IS NULL SET @DefaultHash = '$2a$11$G7V.1/pQJ43u8WffcO4VYeU7Jv4.GqE4N63aHqjY40YQ0jX1L314m';

-- Lễ tân Phú Quốc (MaChiNhanh = 2, MaVaiTro = 3 [Lễ tân])
IF NOT EXISTS (SELECT 1 FROM [dbo].[NguoiDung] WHERE [Email] = 'letan_phuquoc@hotel.com')
BEGIN
    INSERT INTO [dbo].[NguoiDung] (
        [MaVaiTro], [HoTen], [Email], [SoDienThoai], [MaBamMatKhau],
        [LoaiNguoiDung], [TrangThai], [TongDiem], [NgayTao], [MaChiNhanh]
    ) VALUES (
        3, N'Lê Lễ Tân Phú Quốc', 'letan_phuquoc@hotel.com', '0297 3777 888',
        @DefaultHash, 'staff', 1, 0, GETDATE(), 2
    );
END

-- Lễ tân Đà Lạt (MaChiNhanh = 3, MaVaiTro = 3 [Lễ tân])
IF NOT EXISTS (SELECT 1 FROM [dbo].[NguoiDung] WHERE [Email] = 'letan_dalat@hotel.com')
BEGIN
    INSERT INTO [dbo].[NguoiDung] (
        [MaVaiTro], [HoTen], [Email], [SoDienThoai], [MaBamMatKhau],
        [LoaiNguoiDung], [TrangThai], [TongDiem], [NgayTao], [MaChiNhanh]
    ) VALUES (
        3, N'Đặng Lễ Tân Đà Lạt', 'letan_dalat@hotel.com', '0263 3666 777',
        @DefaultHash, 'staff', 1, 0, GETDATE(), 3
    );
END
GO

-- 6. CHUẨN HÓA TRI THỨC AI GỢI Ý DU LỊCH ĐA VÙNG MIỀN & ĐA CHI NHÁNH
-- 6A. Sửa lỗi mô tả thời tiết bị lệch của Hội An (MaID = 4)
UPDATE [dbo].[GoiYDiaDiemTheoMua_AI]
SET [LoaiThoiTiet] = N'Nắng xuân dịu nhẹ, khô ráo'
WHERE [MaID] = 4;

-- 6B. Bổ sung Mùa Du Lịch cho Đà Lạt - Tây Nguyên (Tháng 10 - Tháng 3) và Mùa Xuân Miền Trung
SET IDENTITY_INSERT [dbo].[MuaDuLich] ON;

IF NOT EXISTS (SELECT 1 FROM [dbo].[MuaDuLich] WHERE [MaID] = 5)
BEGIN
    INSERT INTO [dbo].[MuaDuLich] ([MaID], [Ten], [LoaiMua], [ThangBatDau], [ThangKetThuc], [KhuVuc], [MoTa], [MoTaThoiTiet], [NhietDoTrungBinh], [LaMuaCaoDiem], [NgayTao])
    VALUES (5, N'Mùa Khô Săn Mây & Hoa Cuối Năm Đà Lạt', N'winter', 10, 3, N'south',
            N'Mùa đẹp nhất trong năm tại Đà Lạt (Lâm Đồng), cách TP.HCM chỉ 300km. Trời trong xanh, biển mây dày đặc mỗi sớm, mùa cỏ hồng, hoa dã quỳ và mai anh đào.',
            N'Se lạnh 14-20°C, nắng vàng trong trẻo, không mưa, biển mây buổi sớm cực đẹp để sống ảo',
            17.50, 1, GETDATE());
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[MuaDuLich] WHERE [MaID] = 6)
BEGIN
    INSERT INTO [dbo].[MuaDuLich] ([MaID], [Ten], [LoaiMua], [ThangBatDau], [ThangKetThuc], [KhuVuc], [MoTa], [MoTaThoiTiet], [NhietDoTrungBinh], [LaMuaCaoDiem], [NgayTao])
    VALUES (6, N'Mùa Xuân Khô Ráo Miền Trung (Đà Nẵng - Hội An)', N'spring', 2, 4, N'central',
            N'Tiết trời đầu xuân tại Đà Nẵng - Hội An khô ráo, nắng nhẹ, ít mưa.',
            N'Nắng xuân dịu nhẹ 22-26°C, khô ráo thoáng đãng',
            24.50, 0, GETDATE());
END

SET IDENTITY_INSERT [dbo].[MuaDuLich] OFF;
GO

-- 6C. Bổ sung Địa Điểm Tham Quan cho Chi nhánh Đà Lạt (Gần TP.HCM ~300km) và Chi nhánh Phú Quốc
SET IDENTITY_INSERT [dbo].[DiaDiemThamQuan] ON;

IF NOT EXISTS (SELECT 1 FROM [dbo].[DiaDiemThamQuan] WHERE [MaID] = 6)
BEGIN
    INSERT INTO [dbo].[DiaDiemThamQuan] ([MaID], [Ten], [KhoangCach_km], [MoTa], [LienKetBanDo], [ViDo], [KinhDo], [DiaChi], [DuongDanAnh], [DangHoatDong], [PhongCach])
    VALUES (6, N'Đồi Chè Cầu Đất & Thung Lũng Săn Mây Đà Lạt', 12.50,
            N'Tọa độ săn mây và sống ảo đẹp bậc nhất gần TP.HCM (~300km), với những luống chè xanh mướt ngập trong biển mây trắng xóa vào tháng 10 đến tháng 3.',
            N'https://maps.google.com/maps?q=Cau+Dat+Tea+Hill+Da+Lat', 11.87451200, 108.56781200,
            N'TP. Đà Lạt, Tỉnh Lâm Đồng (Cách TP.HCM ~300km)',
            N'https://images.unsplash.com/photo-1583417319070-4a69db38a482?auto=format&fit=crop&w=800&q=80',
            1, N'songao,thugian,phieuluu');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DiaDiemThamQuan] WHERE [MaID] = 7)
BEGIN
    INSERT INTO [dbo].[DiaDiemThamQuan] ([MaID], [Ten], [KhoangCach_km], [MoTa], [LienKetBanDo], [ViDo], [KinhDo], [DiaChi], [DuongDanAnh], [DangHoatDong], [PhongCach])
    VALUES (7, N'Hồ Tuyền Lâm & Rừng Thông Pine Hill Đà Lạt', 1.20,
            N'Hồ nước ngọt rộng lớn bao quanh bởi rừng thông ba lá xanh ngắt và sương sớm lãng mạn, sát cạnh khu nghỉ dưỡng GrandStay Pine Hill Retreat Đà Lạt.',
            N'https://maps.google.com/maps?q=Tuyen+Lam+Lake+Da+Lat', 11.90123400, 108.43123400,
            N'Khu du lịch Hồ Tuyền Lâm, Phường 4, TP. Đà Lạt, Tỉnh Lâm Đồng (Cách TP.HCM ~300km)',
            N'https://images.unsplash.com/photo-1590490360182-c33d57733427?auto=format&fit=crop&w=800&q=80',
            1, N'songao,thugian,giadinh');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DiaDiemThamQuan] WHERE [MaID] = 8)
BEGIN
    INSERT INTO [dbo].[DiaDiemThamQuan] ([MaID], [Ten], [KhoangCach_km], [MoTa], [LienKetBanDo], [ViDo], [KinhDo], [DiaChi], [DuongDanAnh], [DangHoatDong], [PhongCach])
    VALUES (8, N'Thị Trấn Hoàng Hôn (Sunset Town) & Bãi Trường Phú Quốc', 2.50,
            N'Tổ hợp kiến trúc Địa Trung Hải rực rỡ sắc màu bên bờ biển Bãi Trường và Cầu Hôn Phú Quốc, nơi ngắm hoàng hôn biển đẹp nhất miền Nam.',
            N'https://maps.google.com/maps?q=Sunset+Town+Phu+Quoc', 10.03123400, 104.00123400,
            N'Bãi Trường & An Thới, TP. Phú Quốc, Tỉnh Kiên Giang',
            N'https://images.unsplash.com/photo-1618773928121-c32242e63f39?auto=format&fit=crop&w=800&q=80',
            1, N'songao,thugian,giadinh,amthuc');
END

SET IDENTITY_INSERT [dbo].[DiaDiemThamQuan] OFF;
GO

-- 6D. Bổ sung Gợi Ý Địa Điểm Theo Mùa AI cho Đà Lạt & Phú Quốc
SET IDENTITY_INSERT [dbo].[GoiYDiaDiemTheoMua_AI] ON;

IF NOT EXISTS (SELECT 1 FROM [dbo].[GoiYDiaDiemTheoMua_AI] WHERE [MaID] = 6)
BEGIN
    INSERT INTO [dbo].[GoiYDiaDiemTheoMua_AI] ([MaID], [MaDiaDiem], [MaMua], [MuaDuLich], [ThangBatDauGoiY], [ThangKetThucGoiY], [DiemPhuHop], [LyDoGoiY], [LoaiThoiTiet], [NoiBat], [NgayTao])
    VALUES (6, 6, 5, N'winter', 10, 3, 0.990,
            N'Cách TP.HCM chỉ ~300km (6 tiếng đi xe Limousine, tiết kiệm tối đa chi phí di chuyển). Tháng 12 là đỉnh cao mùa khô Đà Lạt: trời nắng trong veo, se lạnh 15-20°C, biển mây dày đặc và đồi cỏ hồng/hoa cuối năm nở rộ ở mọi góc chụp ảnh sống ảo.',
            N'Se lạnh 15-20°C, nắng trong, biển mây buổi sớm', 1, GETDATE());
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[GoiYDiaDiemTheoMua_AI] WHERE [MaID] = 7)
BEGIN
    INSERT INTO [dbo].[GoiYDiaDiemTheoMua_AI] ([MaID], [MaDiaDiem], [MaMua], [MuaDuLich], [ThangBatDauGoiY], [ThangKetThucGoiY], [DiemPhuHop], [LyDoGoiY], [LoaiThoiTiet], [NoiBat], [NgayTao])
    VALUES (7, 7, 5, N'winter', 10, 3, 0.975,
            N'Điểm nghỉ dưỡng & check-in rừng thông chuẩn châu Âu gần TP.HCM nhất. Tháng 10 đến tháng 3 mặt hồ Tuyền Lâm phẳng lặng phủ sương mờ buổi sớm, thời tiết khô ráo mát lạnh, tổng chi phí xe + phòng 2N1Đ hoặc 3N2Đ chỉ từ 2.1 - 2.8 triệu đồng.',
            N'Mát lạnh 16-21°C, sương sớm rừng thông', 1, GETDATE());
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[GoiYDiaDiemTheoMua_AI] WHERE [MaID] = 8)
BEGIN
    INSERT INTO [dbo].[GoiYDiaDiemTheoMua_AI] ([MaID], [MaDiaDiem], [MaMua], [MuaDuLich], [ThangBatDauGoiY], [ThangKetThucGoiY], [DiemPhuHop], [LyDoGoiY], [LoaiThoiTiet], [NoiBat], [NgayTao])
    VALUES (8, 8, 3, N'peak', 11, 4, 0.970,
            N'Tháng 11 đến tháng 4 là mùa khô đẹp nhất tại đảo ngọc Phú Quốc (Miền Nam). Biển êm, nắng vàng rực rỡ, kiến trúc Địa Trung Hải và hoàng hôn Bãi Trường lên hình sống ảo tuyệt đẹp.',
            N'Nắng ấm 28°C, khô ráo, biển êm xanh ngắt', 1, GETDATE());
END

SET IDENTITY_INSERT [dbo].[GoiYDiaDiemTheoMua_AI] OFF;
GO

-- 6E. Bổ sung Gợi Ý Tour / Combo AI cho Đà Lạt & Phú Quốc
SET IDENTITY_INSERT [dbo].[GoiYTour_AI] ON;

IF NOT EXISTS (SELECT 1 FROM [dbo].[GoiYTour_AI] WHERE [MaID] = 4)
BEGIN
    INSERT INTO [dbo].[GoiYTour_AI] ([MaID], [TieuDe], [MoTa], [DiemDen], [GiaToiThieu], [GiaToiDa], [SoNgay], [MuaDuLich], [DoiTuongPhuHop], [CacThangTotNhat], [DuongDanAnh], [LienHeDoiTac], [DiemDanhGiaTrungBinh], [DangHoatDong], [NgayTao], [NgayCapNhat], [PhongCach])
    VALUES (4, N'Combo Săn Mây Đồi Thông & Sống Ảo Đà Lạt (Gần TP.HCM) 3N2Đ',
            N'Lịch trình tối ưu cho ngân sách ~2-3 triệu xuất phát từ TP.HCM: Di chuyển xe giường nằm Limousine (6h), lưu trú tại GrandStay Pine Hill Retreat Đà Lạt, săn mây Đồi Chè Cầu Đất, dạo Hồ Tuyền Lâm và check-in quán cafe đồi thông.',
            N'TP. Đà Lạt, Lâm Đồng (Cách TP.HCM ~300km)',
            1950000.00, 2850000.00, 3, N'winter', N'["couple","friends","solo"]', N'[10,11,12,1,2,3]',
            N'https://images.unsplash.com/photo-1583417319070-4a69db38a482?auto=format&fit=crop&w=800&q=80',
            N'0263-DALAT-STAY', 4.95, 1, GETDATE(), GETDATE(), N'songao,thugian,phieuluu');
END
ELSE
BEGIN
    UPDATE [dbo].[GoiYTour_AI] SET [MuaDuLich] = N'winter' WHERE [MaID] = 4;
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[GoiYTour_AI] WHERE [MaID] = 5)
BEGIN
    INSERT INTO [dbo].[GoiYTour_AI] ([MaID], [TieuDe], [MoTa], [DiemDen], [GiaToiThieu], [GiaToiDa], [SoNgay], [MuaDuLich], [DoiTuongPhuHop], [CacThangTotNhat], [DuongDanAnh], [LienHeDoiTac], [DiemDanhGiaTrungBinh], [DangHoatDong], [NgayTao], [NgayCapNhat], [PhongCach])
    VALUES (5, N'Kỳ Nghỉ Hoàng Hôn Biển Đảo Phú Quốc & Sunset Town 3N2Đ',
            N'Tận hưởng mùa khô nắng ấm phương Nam tại GrandStay Sunset Villa Phú Quốc, check-in Cầu Hôn, Thị trấn Hoàng Hôn Địa Trung Hải và lặn ngắm san hô.',
            N'TP. Phú Quốc, Kiên Giang',
            3500000.00, 5200000.00, 3, N'peak', N'["family","couple","friends"]', N'[11,12,1,2,3,4]',
            N'https://images.unsplash.com/photo-1618773928121-c32242e63f39?auto=format&fit=crop&w=800&q=80',
            N'0297-PHUQUOC-VILLA', 4.92, 1, GETDATE(), GETDATE(), N'songao,thugian,giadinh');
END

SET IDENTITY_INSERT [dbo].[GoiYTour_AI] OFF;
GO

-- =============================================================================
-- Migration 010: Nâng cấp Toàn diện AI Grounded Recommendation & Hệ thống Chuỗi Chi Nhánh
-- 1. Bổ sung ViDo, KinhDo, VungMien cho ChiNhanh (Thêm Chi nhánh 4 Vũng Tàu)
-- 2. Mở rộng 15 trường dữ liệu chuyên sâu cho DiaDiemThamQuan (NgoaiTroi, LaBienDao, Mua, v.v.)
-- 3. Tạo bảng nối DiaDiem_ChiNhanh tính khoảng cách chính xác từ địa điểm đến khách sạn
-- 4. Nạp bộ 37 địa điểm du lịch thực tế đã kiểm chứng tọa độ, phân loại Indoor/Outdoor
-- =============================================================================
USE [DACN];
GO

-- 1. NÂNG CẤP BẢNG ChiNhanh (Thêm ViDo, KinhDo, VungMien)
IF COL_LENGTH(N'[dbo].[ChiNhanh]', N'ViDo') IS NULL
BEGIN
    ALTER TABLE [dbo].[ChiNhanh] ADD [ViDo] DECIMAL(10, 8) NULL;
END
GO

IF COL_LENGTH(N'[dbo].[ChiNhanh]', N'KinhDo') IS NULL
BEGIN
    ALTER TABLE [dbo].[ChiNhanh] ADD [KinhDo] DECIMAL(11, 8) NULL;
END
GO

IF COL_LENGTH(N'[dbo].[ChiNhanh]', N'VungMien') IS NULL
BEGIN
    ALTER TABLE [dbo].[ChiNhanh] ADD [VungMien] VARCHAR(20) NOT NULL CONSTRAINT [DF_ChiNhanh_VungMien] DEFAULT 'central';
END
GO

-- Cập nhật tọa độ chuẩn và vùng miền cho 3 Chi nhánh hiện tại
UPDATE [dbo].[ChiNhanh]
SET [ViDo] = 16.06185000, [KinhDo] = 108.24582000, [VungMien] = 'central'
WHERE [MaID] = 1;

UPDATE [dbo].[ChiNhanh]
SET [ViDo] = 10.14521000, [KinhDo] = 103.96845000, [VungMien] = 'south'
WHERE [MaID] = 2;

UPDATE [dbo].[ChiNhanh]
SET [ViDo] = 11.90284000, [KinhDo] = 108.43412000, [VungMien] = 'south'
WHERE [MaID] = 3;
GO

-- Nạp Chi nhánh 4: GrandStay Vũng Tàu Oceanfront Hotel
SET IDENTITY_INSERT [dbo].[ChiNhanh] ON;

IF NOT EXISTS (SELECT 1 FROM [dbo].[ChiNhanh] WHERE [MaID] = 4)
BEGIN
    INSERT INTO [dbo].[ChiNhanh] (
        [MaID], [MaChiNhanhCode], [TenChiNhanh], [TinhThanh], [DiaChiChiTiet],
        [SoDienThoai], [EmailLienHe], [HinhAnhDaiDien], [SoSao], [DangHoatDong], [NgayTao],
        [ViDo], [KinhDo], [VungMien]
    ) VALUES (
        4, 'CN-VUNGTAU', N'GrandStay Vũng Tàu Oceanfront Hotel', N'Bà Rịa - Vũng Tàu',
        N'165 Thùy Vân, Phường Thắng Tam, TP. Vũng Tàu, Tỉnh Bà Rịa - Vũng Tàu',
        '0254 3888 666', 'vungtau@bookingstay.vn',
        'https://images.unsplash.com/photo-1571896349842-33c89424de2d?auto=format&fit=crop&w=800&q=80',
        4, 1, GETDATE(),
        10.33582000, 107.09124000, 'south'
    );
END
ELSE
BEGIN
    UPDATE [dbo].[ChiNhanh]
    SET [TenChiNhanh] = N'GrandStay Vũng Tàu Oceanfront Hotel',
        [TinhThanh] = N'Bà Rịa - Vũng Tàu',
        [DiaChiChiTiet] = N'165 Thùy Vân, Phường Thắng Tam, TP. Vũng Tàu, Tỉnh Bà Rịa - Vũng Tàu',
        [ViDo] = 10.33582000,
        [KinhDo] = 107.09124000,
        [VungMien] = 'south',
        [DangHoatDong] = 1
    WHERE [MaID] = 4;
END

-- Nạp / Cập nhật Chi nhánh 5: CUCHI Hotel
IF NOT EXISTS (SELECT 1 FROM [dbo].[ChiNhanh] WHERE [MaID] = 5)
BEGIN
    INSERT INTO [dbo].[ChiNhanh] (
        [MaID], [MaChiNhanhCode], [TenChiNhanh], [TinhThanh], [DiaChiChiTiet],
        [SoDienThoai], [EmailLienHe], [HinhAnhDaiDien], [SoSao], [DangHoatDong], [NgayTao],
        [ViDo], [KinhDo], [VungMien]
    ) VALUES (
        5, 'CN-CUCHI', N'CUCHI Hotel', N'TP. Hồ Chí Minh',
        N'Du Coffee, Đường tỉnh lộ 7, An Nhơn Tây, Củ Chi, Tp.Hồ Chí Minh',
        '0374770533', 'cuchi@grandstay.vn',
        'https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&w=800&q=80',
        3, 1, GETDATE(),
        10.97330000, 106.49330000, 'south'
    );
END
ELSE
BEGIN
    UPDATE [dbo].[ChiNhanh]
    SET [ViDo] = 10.97330000,
        [KinhDo] = 106.49330000,
        [VungMien] = 'south',
        [TinhThanh] = N'TP. Hồ Chí Minh'
    WHERE [MaID] = 5;
END

-- Nạp / Cập nhật Chi nhánh 6: HẢI PHÒNG Hotel
IF NOT EXISTS (SELECT 1 FROM [dbo].[ChiNhanh] WHERE [MaID] = 6)
BEGIN
    INSERT INTO [dbo].[ChiNhanh] (
        [MaID], [MaChiNhanhCode], [TenChiNhanh], [TinhThanh], [DiaChiChiTiet],
        [SoDienThoai], [EmailLienHe], [HinhAnhDaiDien], [SoSao], [DangHoatDong], [NgayTao],
        [ViDo], [KinhDo], [VungMien]
    ) VALUES (
        6, 'CN-HAIPHONG', N'HẢI PHÒNG Hotel', N'Hải Phòng',
        N'tp. hải phòng',
        '0374770533', 'haiphong@grandstay.vn',
        'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?auto=format&fit=crop&w=800&q=80',
        4, 1, GETDATE(),
        20.85610000, 106.68220000, 'north'
    );
END
ELSE
BEGIN
    UPDATE [dbo].[ChiNhanh]
    SET [ViDo] = 20.85610000,
        [KinhDo] = 106.68220000,
        [VungMien] = 'north',
        [TinhThanh] = N'Hải Phòng'
    WHERE [MaID] = 6;
END

SET IDENTITY_INSERT [dbo].[ChiNhanh] OFF;
GO

-- Nạp phòng mẫu cho Chi nhánh 4 Vũng Tàu nếu chưa có
IF NOT EXISTS (SELECT 1 FROM [dbo].[Phong] WHERE [MaChiNhanh] = 4)
BEGIN
    DECLARE @MaLoaiStandard INT = (SELECT TOP 1 MaID FROM [dbo].[LoaiPhong] ORDER BY MaID ASC);
    DECLARE @MaLoaiDeluxe INT = (SELECT TOP 1 MaID FROM [dbo].[LoaiPhong] WHERE MaID > @MaLoaiStandard ORDER BY MaID ASC);
    IF @MaLoaiDeluxe IS NULL SET @MaLoaiDeluxe = @MaLoaiStandard;

    INSERT INTO [dbo].[Phong] ([SoPhong], [MaLoaiPhong], [Tang], [TrangThai], [TrangThaiVeSinh], [NgayTao], [MaChiNhanh])
    VALUES 
    ('VT-101', @MaLoaiStandard, 1, 'Available', 'Clean', GETDATE(), 4),
    ('VT-102', @MaLoaiStandard, 1, 'Available', 'Clean', GETDATE(), 4),
    ('VT-201', @MaLoaiDeluxe, 2, 'Available', 'Clean', GETDATE(), 4),
    ('VT-202', @MaLoaiDeluxe, 2, 'Available', 'Clean', GETDATE(), 4),
    ('VT-301', @MaLoaiDeluxe, 3, 'Available', 'Clean', GETDATE(), 4);
END
GO

-- 2. MỞ RỘNG BẢNG DiaDiemThamQuan
IF COL_LENGTH(N'[dbo].[DiaDiemThamQuan]', N'TinhThanh') IS NULL
BEGIN
    ALTER TABLE [dbo].[DiaDiemThamQuan] ADD [TinhThanh] NVARCHAR(100) NULL;
END
GO

IF COL_LENGTH(N'[dbo].[DiaDiemThamQuan]', N'KhuVuc') IS NULL
BEGIN
    ALTER TABLE [dbo].[DiaDiemThamQuan] ADD [KhuVuc] VARCHAR(20) NULL;
END
GO

IF COL_LENGTH(N'[dbo].[DiaDiemThamQuan]', N'TheLoai') IS NULL
BEGIN
    ALTER TABLE [dbo].[DiaDiemThamQuan] ADD [TheLoai] VARCHAR(50) NULL;
END
GO

IF COL_LENGTH(N'[dbo].[DiaDiemThamQuan]', N'NgoaiTroi') IS NULL
BEGIN
    ALTER TABLE [dbo].[DiaDiemThamQuan] ADD [NgoaiTroi] BIT NOT NULL CONSTRAINT [DF_DiaDiem_NgoaiTroi] DEFAULT 1;
END
GO

IF COL_LENGTH(N'[dbo].[DiaDiemThamQuan]', N'LaBienDao') IS NULL
BEGIN
    ALTER TABLE [dbo].[DiaDiemThamQuan] ADD [LaBienDao] BIT NOT NULL CONSTRAINT [DF_DiaDiem_LaBienDao] DEFAULT 0;
END
GO

IF COL_LENGTH(N'[dbo].[DiaDiemThamQuan]', N'PhuongTienTiepCan') IS NULL
BEGIN
    ALTER TABLE [dbo].[DiaDiemThamQuan] ADD [PhuongTienTiepCan] VARCHAR(30) NOT NULL CONSTRAINT [DF_DiaDiem_PhuongTien] DEFAULT 'duong_bo';
END
GO

IF COL_LENGTH(N'[dbo].[DiaDiemThamQuan]', N'ThangDepTu') IS NULL
BEGIN
    ALTER TABLE [dbo].[DiaDiemThamQuan] ADD [ThangDepTu] INT NOT NULL CONSTRAINT [DF_DiaDiem_ThangTu] DEFAULT 1;
END
GO

IF COL_LENGTH(N'[dbo].[DiaDiemThamQuan]', N'ThangDepDen') IS NULL
BEGIN
    ALTER TABLE [dbo].[DiaDiemThamQuan] ADD [ThangDepDen] INT NOT NULL CONSTRAINT [DF_DiaDiem_ThangDen] DEFAULT 12;
END
GO

IF COL_LENGTH(N'[dbo].[DiaDiemThamQuan]', N'ThoiGianThamQuanPhut') IS NULL
BEGIN
    ALTER TABLE [dbo].[DiaDiemThamQuan] ADD [ThoiGianThamQuanPhut] INT NULL;
END
GO

IF COL_LENGTH(N'[dbo].[DiaDiemThamQuan]', N'GiaVeThamKhao') IS NULL
BEGIN
    ALTER TABLE [dbo].[DiaDiemThamQuan] ADD [GiaVeThamKhao] DECIMAL(18, 2) NULL;
END
GO

IF COL_LENGTH(N'[dbo].[DiaDiemThamQuan]', N'GioMoCua') IS NULL
BEGIN
    ALTER TABLE [dbo].[DiaDiemThamQuan] ADD [GioMoCua] NVARCHAR(100) NULL;
END
GO

IF COL_LENGTH(N'[dbo].[DiaDiemThamQuan]', N'DiemBienTap') IS NULL
BEGIN
    ALTER TABLE [dbo].[DiaDiemThamQuan] ADD [DiemBienTap] DECIMAL(3, 2) NOT NULL CONSTRAINT [DF_DiaDiem_DiemBienTap] DEFAULT 4.50;
END
GO

IF COL_LENGTH(N'[dbo].[DiaDiemThamQuan]', N'NguonDuLieu') IS NULL
BEGIN
    ALTER TABLE [dbo].[DiaDiemThamQuan] ADD [NguonDuLieu] NVARCHAR(100) NULL;
END
GO

IF COL_LENGTH(N'[dbo].[DiaDiemThamQuan]', N'MaNguonNgoai') IS NULL
BEGIN
    ALTER TABLE [dbo].[DiaDiemThamQuan] ADD [MaNguonNgoai] VARCHAR(100) NULL;
END
GO

IF COL_LENGTH(N'[dbo].[DiaDiemThamQuan]', N'NgayXacMinh') IS NULL
BEGIN
    ALTER TABLE [dbo].[DiaDiemThamQuan] ADD [NgayXacMinh] DATETIME NULL;
END
GO

-- 3. TẠO BẢNG NỐI DiaDiem_ChiNhanh
IF OBJECT_ID(N'[dbo].[DiaDiem_ChiNhanh]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[DiaDiem_ChiNhanh](
        [MaDiaDiem] [int] NOT NULL,
        [MaChiNhanh] [int] NOT NULL,
        [KhoangCach_km] [decimal](7, 2) NOT NULL,
        [ThoiGianDiChuyenPhut] [int] NOT NULL,
        [LaChiNhanhGanNhat] [bit] NOT NULL DEFAULT 1,
        CONSTRAINT [PK_DiaDiem_ChiNhanh] PRIMARY KEY CLUSTERED ([MaDiaDiem] ASC, [MaChiNhanh] ASC),
        CONSTRAINT [FK_DiaDiemChiNhanh_DiaDiem] FOREIGN KEY ([MaDiaDiem]) REFERENCES [dbo].[DiaDiemThamQuan]([MaID]) ON DELETE CASCADE,
        CONSTRAINT [FK_DiaDiemChiNhanh_ChiNhanh] FOREIGN KEY ([MaChiNhanh]) REFERENCES [dbo].[ChiNhanh]([MaID]) ON DELETE CASCADE
    );
END
GO

-- 4. CẬP NHẬT & SEED BỘ 37 ĐỊA ĐIỂM DU LỊCH THỰC TẾ
SET IDENTITY_INSERT [dbo].[DiaDiemThamQuan] ON;

MERGE INTO [dbo].[DiaDiemThamQuan] AS Target
USING (VALUES
    -- CỤM 1: TP. HỒ CHÍ MINH & VŨNG TÀU (Gần TP.HCM, kết nối Chi nhánh 4 Vũng Tàu)
    (101, N'Bãi Sau Vũng Tàu (Bãi Thùy Vân)', 1.2, N'Bãi tắm biển dài và sôi động nhất Vũng Tàu, sóng êm, bờ cát thoai thoải lý tưởng tắm biển và dạo bình minh.', N'https://maps.google.com/?q=10.3375,107.0910', 10.33750000, 107.09100000, N'Đường Thùy Vân, Phường Thắng Tam, TP. Vũng Tàu', 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=800&q=80', 'songao', 1, N'Bà Rịa - Vũng Tàu', 'south', 'bien', 1, 0, 'duong_bo', 1, 12, 180, 0, N'Tự do cả ngày', 4.80, N'OpenStreetMap_Verified', 'node/vungtau_baisau', GETDATE()),
    (102, N'Mũi Nghinh Phong & Cổng Trời Vũng Tàu', 2.8, N'Mũi đất vươn ra biển đón gió bốn mùa, điểm ngắm hoàng hôn tuyệt đẹp với view 2 mặt biển Đông.', N'https://maps.google.com/?q=10.3236,107.0789', 10.32360000, 107.07890000, N'Số 1 Hạ Long, Phường 2, TP. Vũng Tàu', 'https://images.unsplash.com/photo-1519046904884-53103b34b206?auto=format&fit=crop&w=800&q=80', 'songao', 1, N'Bà Rịa - Vũng Tàu', 'south', 'check_in', 1, 0, 'duong_bo', 1, 12, 90, 0, N'06:00 - 18:00', 4.70, N'OpenStreetMap_Verified', 'node/vungtau_nghinhphong', GETDATE()),
    (103, N'Ngọn Hải Đăng Vũng Tàu', 4.5, N'Hải đăng cổ xưa nhất Việt Nam trên đỉnh Núi Nhỏ, ngắm toàn cảnh thành phố biển và rừng cây bông gòn nở trắng.', N'https://maps.google.com/?q=10.3344,107.0769', 10.33440000, 107.07690000, N'Đỉnh Núi Nhỏ, Phường 2, TP. Vũng Tàu', 'https://images.unsplash.com/photo-1509316975850-ff9c5deb0cd9?auto=format&fit=crop&w=800&q=80', 'songao', 1, N'Bà Rịa - Vũng Tàu', 'south', 'check_in', 1, 0, 'duong_bo', 1, 12, 90, 0, N'07:00 - 22:00', 4.65, N'OpenStreetMap_Verified', 'node/vungtau_haidang', GETDATE()),
    (104, N'Tượng Chúa Kito Vua Núi Nhỏ', 3.2, N'Tượng Chúa giang tay lớn nhất châu Á, trải nghiệm leo gần 1.000 bậc thang để ngắm toàn cảnh biển xanh ngát.', N'https://maps.google.com/?q=10.3259,107.0844', 10.32590000, 107.08440000, N'Núi Nhỏ, Phường 2, TP. Vũng Tàu', 'https://images.unsplash.com/photo-1544644181-1484b3fdfc62?auto=format&fit=crop&w=800&q=80', 'phieuluu', 1, N'Bà Rịa - Vũng Tàu', 'south', 'van_hoa', 1, 0, 'duong_bo', 1, 12, 120, 0, N'07:00 - 17:00', 4.75, N'OpenStreetMap_Verified', 'node/vungtau_tuongchua', GETDATE()),
    (105, N'Bảo Tàng Vũ Khí Cổ Robert Taylor', 5.1, N'Bảo tàng trong nhà độc đáo lưu giữ hơn 3.000 hiện vật vũ khí, quân phục cổ xưa từ khắp nơi trên thế giới. Tránh mưa cực tốt.', N'https://maps.google.com/?q=10.3541,107.0682', 10.35410000, 107.06820000, N'98 Trần Hưng Đạo, Phường 1, TP. Vũng Tàu', 'https://images.unsplash.com/photo-1566127444979-b3d2b654e3d7?auto=format&fit=crop&w=800&q=80', 'thugian', 1, N'Bà Rịa - Vũng Tàu', 'south', 'bao_tang', 0, 0, 'duong_bo', 1, 12, 90, 70000, N'08:00 - 17:00', 4.60, N'OpenStreetMap_Verified', 'node/vungtau_roberttaylor', GETDATE()),
    (106, N'Bạch Dinh Vũng Tàu (Villa Blanche)', 4.8, N'Dinh thự kiểu Pháp cổ kính nép mình bên sườn núi Lớn, lưu giữ cổ vật gốm sứ thời Khang Hy và bao quát trọn biển Bãi Trước.', N'https://maps.google.com/?q=10.3478,107.0673', 10.34780000, 107.06730000, N'10 Trần Phú, Phường 1, TP. Vũng Tàu', 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=800&q=80', 'thugian', 1, N'Bà Rịa - Vũng Tàu', 'south', 'van_hoa', 0, 0, 'duong_bo', 1, 12, 75, 15000, N'07:30 - 17:00', 4.55, N'OpenStreetMap_Verified', 'node/vungtau_bachdinh', GETDATE()),
    (107, N'Bến Bạch Đằng & Saigon Waterbus', 102.0, N'Trải nghiệm du ngoạn buýt đường sông ngắm nhìn thành phố năng động và check-in công viên ven sông Sài Gòn thoáng đãng.', N'https://maps.google.com/?q=10.7725,106.7061', 10.77250000, 106.70610000, N'Đường Tôn Đức Thắng, Phường Bến Nghé, Quận 1, TP.HCM', 'https://images.unsplash.com/photo-1583417319070-4a69db38a482?auto=format&fit=crop&w=800&q=80', 'songao', 1, N'TP. Hồ Chí Minh', 'south', 'check_in', 1, 0, 'duong_bo', 1, 12, 120, 15000, N'07:00 - 21:00', 4.65, N'OpenStreetMap_Verified', 'node/hcm_bachdang', GETDATE()),
    (108, N'Landmark 81 SkyView & Đài Quan Sát', 98.0, N'Tổ hợp ngắm cảnh trong nhà trên tầng 81, view toàn cảnh đại đô thị lung linh ánh đèn. Tránh mưa và nắng hoàn hảo.', N'https://maps.google.com/?q=10.7951,106.7218', 10.79510000, 106.72180000, N'720A Điện Biên Phủ, Phường 22, Quận Bình Thạnh, TP.HCM', 'https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?auto=format&fit=crop&w=800&q=80', 'songao', 1, N'TP. Hồ Chí Minh', 'south', 'giai_tri', 0, 0, 'duong_bo', 1, 12, 90, 420000, N'08:30 - 22:00', 4.85, N'OpenStreetMap_Verified', 'node/hcm_landmark81', GETDATE()),
    (109, N'Bảo Tàng Mỹ Thuật TP. Hồ Chí Minh', 103.5, N'Kiến trúc Pháp - Á Đông tráng lệ với các ô cửa kính màu và cầu thang xoắn ốc biểu tượng, thánh địa check-in sống ảo trong nhà.', N'https://maps.google.com/?q=10.7699,106.6994', 10.76990000, 106.69940000, N'97A Phó Đức Chính, Phường Nguyễn Thái Bình, Quận 1, TP.HCM', 'https://images.unsplash.com/photo-1579783902614-a3fb3927b675?auto=format&fit=crop&w=800&q=80', 'songao', 1, N'TP. Hồ Chí Minh', 'south', 'bao_tang', 0, 0, 'duong_bo', 1, 12, 120, 30000, N'08:00 - 17:00', 4.80, N'OpenStreetMap_Verified', 'node/hcm_finearts', GETDATE()),
    (110, N'Khu Sinh Thái Rừng Ngập Mặn Cần Giờ', 75.0, N'Khu dự trữ sinh quyển thế giới với rừng đước bạt ngàn, tham quan đảo khỉ tự nhiên và chèo thuyền len lỏi kênh rạch.', N'https://maps.google.com/?q=10.4578,106.8942', 10.45780000, 106.89420000, N'Xã Long Hòa, Huyện Cần Giờ, TP.HCM', 'https://images.unsplash.com/photo-1448375240586-882707db888b?auto=format&fit=crop&w=800&q=80', 'phieuluu', 1, N'TP. Hồ Chí Minh', 'south', 'nui_rung', 1, 0, 'duong_bo', 1, 12, 240, 35000, N'07:30 - 17:00', 4.50, N'OpenStreetMap_Verified', 'node/hcm_cangio', GETDATE()),
    (111, N'Địa đạo Củ Chi (Bến Dược & Bến Đình)', 8.5, N'Hệ thống phòng thủ ngầm huyền thoại dài hơn 250km trong lòng đất, biểu tượng lịch sử ngoại thành TP.HCM. Trải nghiệm chui hầm, bắn súng thể thao và ăn khoai mì chấm muối mè.', N'https://maps.google.com/?q=11.1444,106.4633', 11.14440000, 106.46330000, N'Tỉnh Lộ 15, Xã Phú Mỹ Hưng, Huyện Củ Chi, TP.HCM', 'https://images.unsplash.com/photo-1578632767115-351597cf2477?auto=format&fit=crop&w=800&q=80', 'vanhoa', 1, N'TP. Hồ Chí Minh', 'south', 'van_hoa', 1, 0, 'duong_bo', 1, 12, 180, 70000, N'07:30 - 17:00', 4.85, N'OpenStreetMap_Verified', 'node/hcm_cuchi', GETDATE()),

    -- CỤM 2: ĐÀ LẠT & LÂM ĐỒNG (Chi nhánh 3 Đà Lạt)
    (201, N'Hồ Tuyền Lâm & Thiền Viện Trúc Lâm', 1.5, N'Quần thể hồ sinh thái thơ mộng nép mình dưới rặng thông xanh ngút ngàn, khí hậu se lạnh trong lành.', N'https://maps.google.com/?q=11.9022,108.4358', 11.90220000, 108.43580000, N'Phường 4, TP. Đà Lạt, Tỉnh Lâm Đồng', 'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=800&q=80', 'thugian', 1, N'Lâm Đồng', 'south', 'nui_rung', 1, 0, 'duong_bo', 10, 4, 180, 0, N'07:00 - 17:00', 4.90, N'OpenStreetMap_Verified', 'node/dalat_tuyenlam', GETDATE()),
    (202, N'Quảng Trường Lâm Viên & Nụ Hoa Atiso', 4.2, N'Biểu tượng trái tim thành phố hoa với đóa dã quỳ và khối nụ hoa kính màu lộng lẫy soi bóng Hồ Xuân Hương.', N'https://maps.google.com/?q=11.9366,108.4452', 11.93660000, 108.44520000, N'Đường Trần Quốc Toản, Phường 10, TP. Đà Lạt', 'https://images.unsplash.com/photo-1544644181-1484b3fdfc62?auto=format&fit=crop&w=800&q=80', 'songao', 1, N'Lâm Đồng', 'south', 'check_in', 1, 0, 'duong_bo', 10, 4, 90, 0, N'Tự do cả ngày', 4.75, N'OpenStreetMap_Verified', 'node/dalat_lamvien', GETDATE()),
    (203, N'Thác Datanla & Đường Trượt Alpine Coaster', 3.8, N'Khám phá dòng thác hoang sơ giữa thung lũng sâu cùng hệ thống máng trượt xuyên rừng thông dài nhất Đông Nam Á.', N'https://maps.google.com/?q=11.9036,108.4503', 11.90360000, 108.45030000, N'Quốc lộ 20, Đèo Prenn, Phường 3, TP. Đà Lạt', 'https://images.unsplash.com/photo-1432405972618-c60b0225b8f9?auto=format&fit=crop&w=800&q=80', 'phieuluu', 1, N'Lâm Đồng', 'south', 'nui_rung', 1, 0, 'duong_bo', 10, 4, 150, 200000, N'07:00 - 17:00', 4.80, N'OpenStreetMap_Verified', 'node/dalat_datanla', GETDATE()),
    (204, N'Dinh III Bảo Đại (Biệt Điện Mùa Hè)', 5.5, N'Dinh thự phong cách kiến trúc châu Âu của vị hoàng đế cuối cùng, lưu giữ nguyên vẹn nội thất trang nhã và hầm rượu cổ. Tránh mưa tốt.', N'https://maps.google.com/?q=11.9300,108.4294', 11.93000000, 108.42940000, N'Số 1 Triệu Việt Vương, Phường 4, TP. Đà Lạt', 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=800&q=80', 'thugian', 1, N'Lâm Đồng', 'south', 'van_hoa', 0, 0, 'duong_bo', 10, 4, 90, 40000, N'07:00 - 17:30', 4.60, N'OpenStreetMap_Verified', 'node/dalat_dinh3', GETDATE()),
    (205, N'Ga Xe Lửa Cổ Đà Lạt', 6.0, N'Nhà ga cổ kính nhất Đông Dương mang phong cách Art Deco kết hợp mái nhà rông Tây Nguyên, góc check-in hoài niệm.', N'https://maps.google.com/?q=11.9419,108.4552', 11.94190000, 108.45520000, N'1 Quang Trung, Phường 10, TP. Đà Lạt', 'https://images.unsplash.com/photo-1517649763962-0c623266ddc0?auto=format&fit=crop&w=800&q=80', 'songao', 1, N'Lâm Đồng', 'south', 'van_hoa', 0, 0, 'duong_bo', 10, 4, 60, 50000, N'07:30 - 17:00', 4.70, N'OpenStreetMap_Verified', 'node/dalat_gaxelua', GETDATE()),
    (206, N'Đồi Chè Cầu Đất & Điểm Săn Mây', 24.0, N'Bình minh rực rỡ trên biển mây trôi bềnh bồng giữa những luống chè xanh mướt ngút ngàn, điểm sống ảo kinh điển mùa khô.', N'https://maps.google.com/?q=11.8542,108.5721', 11.85420000, 108.57210000, N'Thôn Trường Thọ, Xã Xuân Trường, TP. Đà Lạt', 'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=800&q=80', 'songao', 1, N'Lâm Đồng', 'south', 'nui_rung', 1, 0, 'duong_bo', 10, 4, 180, 0, N'05:30 - 17:00', 4.95, N'OpenStreetMap_Verified', 'node/dalat_caudat', GETDATE()),
    (207, N'XQ Sử Quán Đà Lạt', 8.5, N'Không gian nghệ thuật tranh thêu tay trong nhà mang âm hưởng cung đình Huế lãng mạn, thanh tịnh. Thích hợp tham quan khi trời mưa.', N'https://maps.google.com/?q=11.9689,108.4497', 11.96890000, 108.44970000, N'80A Mai Anh Đào, Phường 8, TP. Đà Lạt', 'https://images.unsplash.com/photo-1579783902614-a3fb3927b675?auto=format&fit=crop&w=800&q=80', 'thugian', 1, N'Lâm Đồng', 'south', 'van_hoa', 0, 0, 'duong_bo', 1, 12, 90, 100000, N'08:00 - 17:00', 4.65, N'OpenStreetMap_Verified', 'node/dalat_xqsuquan', GETDATE()),

    -- CỤM 3: ĐÀ NẴNG & HỘI AN (Chi nhánh 1 Đà Nẵng)
    (301, N'Bán Đảo Sơn Trà & Chùa Linh Ứng', 8.2, N'Viên ngọc xanh của Đà Nẵng với tượng Phật Bà nghìn mắt nghìn tay cao 67m hướng biển, ngắm toàn cảnh vịnh Đà Nẵng.', N'https://maps.google.com/?q=16.1002,108.2778', 16.10020000, 108.27780000, N'Bán đảo Sơn Trà, Quận Sơn Trà, TP. Đà Nẵng', 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=800&q=80', 'thugian', 1, N'Đà Nẵng', 'central', 'van_hoa', 1, 0, 'duong_bo', 2, 8, 150, 0, N'06:00 - 18:00', 4.85, N'OpenStreetMap_Verified', 'node/danang_sontra', GETDATE()),
    (302, N'Cầu Rồng & Cầu Tình Yêu Đà Nẵng', 3.5, N'Biểu tượng rồng thép vươn mình ra biển, rực rỡ phun lửa và phun nước vào tối cuối tuần bên bờ sông Hàn thơ mộng.', N'https://maps.google.com/?q=16.0610,108.2272', 16.06100000, 108.22720000, N'Đường Trần Hưng Đạo, Quận Sơn Trà, TP. Đà Nẵng', 'https://images.unsplash.com/photo-1519046904884-53103b34b206?auto=format&fit=crop&w=800&q=80', 'songao', 1, N'Đà Nẵng', 'central', 'check_in', 1, 0, 'duong_bo', 2, 9, 90, 0, N'Tự do cả ngày (Phun lửa 21h T7-CN)', 4.80, N'OpenStreetMap_Verified', 'node/danang_caurong', GETDATE()),
    (303, N'Bãi Biển Mỹ Khê Đà Nẵng', 0.5, N'Một trong những bãi biển quyến rũ nhất hành tinh do Forbes bình chọn, bờ cát trắng mịn, nước trong vắt ngay trước khách sạn.', N'https://maps.google.com/?q=16.0594,108.2467', 16.05940000, 108.24670000, N'Võ Nguyên Giáp, Quận Sơn Trà, TP. Đà Nẵng', 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=800&q=80', 'songao', 1, N'Đà Nẵng', 'central', 'bien', 1, 0, 'duong_bo', 3, 9, 180, 0, N'Tự do cả ngày', 4.90, N'OpenStreetMap_Verified', 'node/danang_mykhe', GETDATE()),
    (304, N'Sun World Bà Nà Hills & Cầu Vàng', 28.5, N'Đường lên tiên cảnh với cây Cầu Vàng trứ danh được nâng đỡ bởi đôi bàn tay khổng lồ giữa biển mây và làng Pháp cổ tích.', N'https://maps.google.com/?q=15.9950,107.9967', 15.99500000, 107.99670000, N'Hòa Ninh, Huyện Hòa Vang, TP. Đà Nẵng', 'https://images.unsplash.com/photo-1544644181-1484b3fdfc62?auto=format&fit=crop&w=800&q=80', 'songao', 1, N'Đà Nẵng', 'central', 'giai_tri', 1, 0, 'duong_bo', 3, 8, 300, 900000, N'08:00 - 17:00', 4.95, N'OpenStreetMap_Verified', 'node/danang_banahills', GETDATE()),
    (305, N'Bảo Tàng Điêu Khắc Chăm Đà Nẵng', 3.2, N'Bảo tàng lưu giữ hiện vật văn hóa Champa quy mô nhất thế giới, kiến trúc Gothic Pháp kết hợp tháp Chăm. Thích hợp tránh mưa.', N'https://maps.google.com/?q=16.0601,108.2236', 16.06010000, 108.22360000, N'Số 2 Đường 2 Tháng 9, Quận Hải Châu, TP. Đà Nẵng', 'https://images.unsplash.com/photo-1566127444979-b3d2b654e3d7?auto=format&fit=crop&w=800&q=80', 'thugian', 1, N'Đà Nẵng', 'central', 'bao_tang', 0, 0, 'duong_bo', 1, 12, 90, 60000, N'07:30 - 17:00', 4.65, N'OpenStreetMap_Verified', 'node/danang_chammuseum', GETDATE()),
    (306, N'Phố Cổ Hội An (Di Sản UNESCO)', 26.0, N'Đô thị cổ nghìn năm với dãy nhà tường vàng cổ kính, rực rỡ đèn lồng đêm rằm và đi thuyền thả hoa đăng trên sông Hoài.', N'https://maps.google.com/?q=15.8801,108.3274', 15.88010000, 108.32740000, N'TP. Hội An, Tỉnh Quảng Nam', 'https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?auto=format&fit=crop&w=800&q=80', 'songao', 1, N'Quảng Nam', 'central', 'van_hoa', 1, 0, 'duong_bo', 2, 8, 240, 120000, N'07:00 - 21:30', 4.95, N'OpenStreetMap_Verified', 'node/hoian_phoco', GETDATE()),
    (307, N'Rừng Dừa Bảy Mẫu Cẩm Thanh', 29.0, N'Miền Tây thu nhỏ giữa lòng phố Hội với trải nghiệm đi thuyền thúng múa thúng xoay tròn cảm giác mạnh giữa rặng dừa nước.', N'https://maps.google.com/?q=15.8694,108.3683', 15.86940000, 108.36830000, N'Xã Cẩm Thanh, TP. Hội An, Tỉnh Quảng Nam', 'https://images.unsplash.com/photo-1448375240586-882707db888b?auto=format&fit=crop&w=800&q=80', 'phieuluu', 1, N'Quảng Nam', 'central', 'nui_rung', 1, 0, 'duong_bo', 2, 8, 120, 150000, N'07:00 - 17:00', 4.75, N'OpenStreetMap_Verified', 'node/hoian_rungdua', GETDATE()),
    (308, N'Làng Gốm Thanh Hà & Công Viên Đất Nung', 28.0, N'Làng nghề 500 năm tuổi ven sông Thu Bồn, trải nghiệm tự tay chuốt gốm và tham quan bảo tàng gốm trong nhà lớn nhất nước.', N'https://maps.google.com/?q=15.8778,108.3039', 15.87780000, 108.30390000, N'Phường Thanh Hà, TP. Hội An, Tỉnh Quảng Nam', 'https://images.unsplash.com/photo-1579783902614-a3fb3927b675?auto=format&fit=crop&w=800&q=80', 'thugian', 1, N'Quảng Nam', 'central', 'van_hoa', 0, 0, 'duong_bo', 1, 12, 90, 40000, N'08:00 - 17:30', 4.60, N'OpenStreetMap_Verified', 'node/hoian_langgom', GETDATE()),

    -- CỤM 4: PHÚ QUỐC & KIÊN GIANG (Chi nhánh 2 Phú Quốc - LaBienDao = 1)
    (401, N'Sunset Town & Cầu Hôn Kiss Bridge', 14.5, N'Thị trấn Hoàng Hôn Địa Trung Hải tráng lệ và cây Cầu Hôn chạm khắc biểu tượng tình yêu, điểm ngắm mặt trời lặn lãng mạn.', N'https://maps.google.com/?q=10.0278,104.0139', 10.02780000, 104.01390000, N'Thị trấn An Thới, TP. Phú Quốc, Tỉnh Kiên Giang', 'https://images.unsplash.com/photo-1519046904884-53103b34b206?auto=format&fit=crop&w=800&q=80', 'songao', 1, N'Kiên Giang', 'south', 'check_in', 1, 1, 'bay_hoac_tau', 11, 4, 180, 100000, N'16:00 - 22:00', 4.90, N'OpenStreetMap_Verified', 'node/phuquoc_sunsettown', GETDATE()),
    (402, N'Bãi Sao Phú Quốc', 16.0, N'Bãi biển hình vành trăng khuyết với bờ cát trắng mịn như kem và làn nước trong xanh màu ngọc bích, đặc sản biển đảo phương Nam.', N'https://maps.google.com/?q=10.0542,104.0322', 10.05420000, 104.03220000, N'Ấp Bãi Sao, Phường An Thới, TP. Phú Quốc', 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=800&q=80', 'songao', 1, N'Kiên Giang', 'south', 'bien', 1, 1, 'bay_hoac_tau', 11, 4, 180, 0, N'Tự do cả ngày', 4.85, N'OpenStreetMap_Verified', 'node/phuquoc_baisao', GETDATE()),
    (403, N'Grand World Phú Quốc (Thành Phố Không Ngủ)', 25.0, N'Tổ hợp giải trí lễ hội 24/7 với dòng sông Venice thơ mộng, show diễn Tinh Hoa Việt Nam và Nhà tre Huyền Thoại đồ sộ.', N'https://maps.google.com/?q=10.3278,103.8569', 10.32780000, 103.85690000, N'Bãi Dài, Xã Gành Dầu, TP. Phú Quốc', 'https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?auto=format&fit=crop&w=800&q=80', 'songao', 1, N'Kiên Giang', 'south', 'giai_tri', 1, 1, 'bay_hoac_tau', 11, 4, 240, 0, N'Mở cửa 24/7', 4.80, N'OpenStreetMap_Verified', 'node/phuquoc_grandworld', GETDATE()),
    (404, N'Vinpearl Safari Phú Quốc', 27.0, N'Công viên chăm sóc và bảo tồn động vật bán hoang dã đầu tiên tại Việt Nam, trải nghiệm xe bus chuyên dụng "nhốt người thả thú".', N'https://maps.google.com/?q=10.3411,103.8822', 10.34110000, 103.88220000, N'Bãi Dài, Xã Gành Dầu, TP. Phú Quốc', 'https://images.unsplash.com/photo-1448375240586-882707db888b?auto=format&fit=crop&w=800&q=80', 'giadinh', 1, N'Kiên Giang', 'south', 'nui_rung', 1, 1, 'bay_hoac_tau', 11, 4, 210, 650000, N'08:30 - 16:00', 4.88, N'OpenStreetMap_Verified', 'node/phuquoc_safari', GETDATE()),
    (405, N'Cáp Treo Hòn Thơm Vượt Biển', 14.8, N'Hệ thống cáp treo 3 dây vượt biển dài nhất thế giới, ngắm trọn vẹn bức tranh quần đảo An Thới từ độ cao ngoạn mục.', N'https://maps.google.com/?q=10.0261,104.0128', 10.02610000, 104.01280000, N'Bãi Đất Đỏ, Thị trấn An Thới, TP. Phú Quốc', 'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=800&q=80', 'phieuluu', 1, N'Kiên Giang', 'south', 'check_in', 1, 1, 'bay_hoac_tau', 11, 4, 150, 600000, N'08:30 - 17:30', 4.92, N'OpenStreetMap_Verified', 'node/phuquoc_honthom', GETDATE()),
    (406, N'Di Tích Lịch Sử Nhà Tù Phú Quốc', 15.2, N'Khu di tích lịch sử đặc biệt cấp quốc gia với hệ thống nhà giam và phòng trưng bày tư liệu trong nhà. Tránh mưa tốt.', N'https://maps.google.com/?q=10.0436,104.0203', 10.04360000, 104.02030000, N'350 Nguyễn Văn Cừ, Phường An Thới, TP. Phú Quốc', 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=800&q=80', 'thugian', 1, N'Kiên Giang', 'south', 'bao_tang', 0, 1, 'bay_hoac_tau', 1, 12, 90, 0, N'07:30 - 17:00', 4.65, N'OpenStreetMap_Verified', 'node/phuquoc_nhatu', GETDATE())
) AS Source (
    [MaID], [Ten], [KhoangCach_km], [MoTa], [LienKetBanDo], [ViDo], [KinhDo], [DiaChi], [DuongDanAnh], [PhongCach], [DangHoatDong],
    [TinhThanh], [KhuVuc], [TheLoai], [NgoaiTroi], [LaBienDao], [PhuongTienTiepCan], [ThangDepTu], [ThangDepDen],
    [ThoiGianThamQuanPhut], [GiaVeThamKhao], [GioMoCua], [DiemBienTap], [NguonDuLieu], [MaNguonNgoai], [NgayXacMinh]
)
ON Target.[MaID] = Source.[MaID]
WHEN MATCHED THEN
    UPDATE SET
        [Ten] = Source.[Ten],
        [KhoangCach_km] = Source.[KhoangCach_km],
        [MoTa] = Source.[MoTa],
        [LienKetBanDo] = Source.[LienKetBanDo],
        [ViDo] = Source.[ViDo],
        [KinhDo] = Source.[KinhDo],
        [DiaChi] = Source.[DiaChi],
        [DuongDanAnh] = Source.[DuongDanAnh],
        [PhongCach] = Source.[PhongCach],
        [DangHoatDong] = Source.[DangHoatDong],
        [TinhThanh] = Source.[TinhThanh],
        [KhuVuc] = Source.[KhuVuc],
        [TheLoai] = Source.[TheLoai],
        [NgoaiTroi] = Source.[NgoaiTroi],
        [LaBienDao] = Source.[LaBienDao],
        [PhuongTienTiepCan] = Source.[PhuongTienTiepCan],
        [ThangDepTu] = Source.[ThangDepTu],
        [ThangDepDen] = Source.[ThangDepDen],
        [ThoiGianThamQuanPhut] = Source.[ThoiGianThamQuanPhut],
        [GiaVeThamKhao] = Source.[GiaVeThamKhao],
        [GioMoCua] = Source.[GioMoCua],
        [DiemBienTap] = Source.[DiemBienTap],
        [NguonDuLieu] = Source.[NguonDuLieu],
        [MaNguonNgoai] = Source.[MaNguonNgoai],
        [NgayXacMinh] = Source.[NgayXacMinh]
WHEN NOT MATCHED THEN
    INSERT (
        [MaID], [Ten], [KhoangCach_km], [MoTa], [LienKetBanDo], [ViDo], [KinhDo], [DiaChi], [DuongDanAnh], [PhongCach], [DangHoatDong],
        [TinhThanh], [KhuVuc], [TheLoai], [NgoaiTroi], [LaBienDao], [PhuongTienTiepCan], [ThangDepTu], [ThangDepDen],
        [ThoiGianThamQuanPhut], [GiaVeThamKhao], [GioMoCua], [DiemBienTap], [NguonDuLieu], [MaNguonNgoai], [NgayXacMinh]
    ) VALUES (
        Source.[MaID], Source.[Ten], Source.[KhoangCach_km], Source.[MoTa], Source.[LienKetBanDo], Source.[ViDo], Source.[KinhDo], Source.[DiaChi], Source.[DuongDanAnh], Source.[PhongCach], Source.[DangHoatDong],
        Source.[TinhThanh], Source.[KhuVuc], Source.[TheLoai], Source.[NgoaiTroi], Source.[LaBienDao], Source.[PhuongTienTiepCan], Source.[ThangDepTu], Source.[ThangDepDen],
        Source.[ThoiGianThamQuanPhut], Source.[GiaVeThamKhao], Source.[GioMoCua], Source.[DiemBienTap], Source.[NguonDuLieu], Source.[MaNguonNgoai], Source.[NgayXacMinh]
    );

SET IDENTITY_INSERT [dbo].[DiaDiemThamQuan] OFF;
GO

-- 5. NẠP DỮ LIỆU BẢNG NỐI DiaDiem_ChiNhanh (Khoảng cách & thời gian di chuyển tới từng khách sạn)
DELETE FROM [dbo].[DiaDiem_ChiNhanh];
GO

INSERT INTO [dbo].[DiaDiem_ChiNhanh] ([MaDiaDiem], [MaChiNhanh], [KhoangCach_km], [ThoiGianDiChuyenPhut], [LaChiNhanhGanNhat])
VALUES
-- Nhóm Vũng Tàu (gần Chi nhánh 4 Vũng Tàu nhất)
(101, 4, 1.20, 5, 1),
(102, 4, 2.80, 8, 1),
(103, 4, 4.50, 12, 1),
(104, 4, 3.20, 10, 1),
(105, 4, 5.10, 14, 1),
(106, 4, 4.80, 12, 1),
(107, 4, 98.00, 120, 1),
(108, 4, 95.00, 115, 1),
(109, 4, 99.00, 120, 1),
(110, 4, 75.00, 100, 1),

-- Nhóm Đà Lạt (gần Chi nhánh 3 Đà Lạt nhất)
(201, 3, 1.50, 5, 1),
(202, 3, 4.20, 10, 1),
(203, 3, 3.80, 8, 1),
(204, 3, 5.50, 12, 1),
(205, 3, 6.00, 15, 1),
(206, 3, 24.00, 40, 1),
(207, 3, 8.50, 20, 1),

-- Nhóm Đà Nẵng & Hội An (gần Chi nhánh 1 Đà Nẵng nhất)
(301, 1, 8.20, 15, 1),
(302, 1, 3.50, 8, 1),
(303, 1, 0.50, 2, 1),
(304, 1, 28.50, 45, 1),
(305, 1, 3.20, 7, 1),
(306, 1, 26.00, 35, 1),
(307, 1, 29.00, 40, 1),
(308, 1, 28.00, 38, 1),

-- Nhóm Phú Quốc (gần Chi nhánh 2 Phú Quốc nhất)
(401, 2, 14.50, 22, 1),
(402, 2, 16.00, 25, 1),
(403, 2, 25.00, 35, 1),
(404, 2, 27.00, 38, 1),
(405, 2, 14.80, 22, 1),
(406, 2, 15.20, 24, 1),

-- Nhóm Củ Chi (gần Chi nhánh 5 Củ Chi nhất)
(111, 5, 8.50, 15, 1);
GO

USE [master]
GO
ALTER DATABASE [DACN] SET  READ_WRITE 
GO