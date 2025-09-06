--Chuyển đổi dữ liệu
--0. Convert [NGAYGIAODICH] từ varchar sang date
--1. Định dạng lại cột [NGAYGIAODICH]
--2. Thêm Giá trần = Giá tham chiếu x (100% + Biên độ dao động)
--3. Thêm Giá sàn = Giá tham chiếu x (100% - Biên độ dao động)
--4. Tỷ lệ tăng giảm trong ngày: TILETRONGNGAY = ([GIADONGCUA] - [GIAMOCUA]) * 100 / [GIAMOCUA]
--5. Insert tất cả các dòng vào table GIAODICH_FINAL
SELECT
		[ID]
		, [MaCK]
		, FORMAT(CONVERT(DATETIME,[NGAYGIAODICH]),'d','us') AS NGAYGIAODICH
		, [GIAMOCUA]
		, [GIACAONHAT]
		, [GIATHAPNHAT]
		, [GIADONGCUA]
		, [KHOILUONGGIAODICH]
		, FORMAT([GIAMOCUA] * (1 + [BIENDODAODONG]), 'F', 'en-us') AS GIATRAN
		, FORMAT([GIAMOCUA] * (1 - [BIENDODAODONG]), 'F', 'en-us') AS GIASAN
		, FORMAT(([GIADONGCUA] - [GIAMOCUA]) * 100 / [GIAMOCUA], 'F', 'en-us') AS TILETRONGNGAY
		, [TENNHOMNGANH]
		, [MANHOMNGANH]
		, [THONGTINCONGTY]
		, [SAN]
		, [CONGTY]
		, [TENSAN_VIET], [TENSAN_ANH]
		, [BIENDODAODONG]
		, [DuplicateRow]
INTO [Staging].[dbo].[GIAODICH_FINAL]
FROM [Staging].[dbo].[GIAODICH_CLEAN_2]