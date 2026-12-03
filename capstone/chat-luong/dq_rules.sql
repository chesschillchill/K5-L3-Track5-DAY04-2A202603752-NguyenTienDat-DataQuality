-- Quy tắc chất lượng chạy được · CaseCo · Nhóm tự thực hiện
-- Mốc: trước buổi Ngày 5. Chạy thử: python3 -m labkit --chay-luat
--
-- Quy ước (handout 10):
--   * Mỗi quy tắc mở đầu bằng MỘT dòng tiêu đề:  -- DQ-R01 | Chiều | bang.cot
--   * Sau tiêu đề là đúng MỘT câu SELECT trả về MỘT số: số dòng vi phạm.
--   * Bảng có sẵn: chuyen_di, thanh_toan. :ngay_trich là '2026-11-30 06:00'.
--   * Chỉ đọc. Câu INSERT, UPDATE, DELETE, CREATE bị chặn.
--   * Quy tắc bắt LOẠI lỗi, không bắt từng mã chuyến.

-- DQ-R01 | Đầy đủ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*) FROM chuyen_di
WHERE lower(replace(trim(trang_thai), ' ', '_')) = 'hoan_thanh'
  AND gia_cuoc_vnd IS NULL

-- DQ-R02 | Hợp lệ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*) FROM chuyen_di
WHERE lower(replace(trim(trang_thai), ' ', '_')) = 'hoan_thanh'
  AND gia_cuoc_vnd IS NOT NULL
  AND (gia_cuoc_vnd < 1000 OR gia_cuoc_vnd > 10000000)
  AND NOT (gia_cuoc_vnd = 0 AND trim(coalesce(ma_khuyen_mai, '')) <> '')

-- DQ-R03 | Hợp lệ | chuyen_di.trang_thai
SELECT COUNT(*) FROM chuyen_di
WHERE trang_thai IS NULL OR trim(trang_thai) = ''
   OR lower(trim(trang_thai)) NOT IN ('hoan_thanh', 'huy')

-- DQ-R04 | Đầy đủ | chuyen_di.trang_thai
SELECT COUNT(*) FROM chuyen_di
WHERE trang_thai IS NULL OR trim(trang_thai) = ''

-- DQ-R05 | Đầy đủ | chuyen_di.tai_xe_id
SELECT COUNT(*) FROM chuyen_di
WHERE lower(replace(trim(trang_thai), ' ', '_')) = 'hoan_thanh'
  AND (tai_xe_id IS NULL OR trim(tai_xe_id) = '')

-- DQ-R06 | Hợp lệ | chuyen_di.tai_xe_id
SELECT COUNT(*) FROM chuyen_di
WHERE tai_xe_id IS NOT NULL AND trim(tai_xe_id) <> ''
  AND tai_xe_id NOT GLOB 'TX[0-9][0-9][0-9][0-9]'

-- DQ-R07 | Nhất quán | chuyen_di.ket_thuc_luc
SELECT COUNT(*) FROM chuyen_di
WHERE dat_luc IS NOT NULL AND ket_thuc_luc IS NOT NULL
  AND (datetime(ket_thuc_luc) < datetime(dat_luc)
       OR (ghi_nhan_luc IS NOT NULL AND datetime(ket_thuc_luc) > datetime(ghi_nhan_luc)))

-- DQ-R08 | Kịp thời | chuyen_di.ghi_nhan_luc
SELECT COUNT(*) FROM chuyen_di
WHERE ghi_nhan_luc IS NOT NULL AND ket_thuc_luc IS NOT NULL
  AND (julianday(ghi_nhan_luc) - julianday(ket_thuc_luc)) * 24 > 6

-- DQ-R09 | Duy nhất | chuyen_di.chuyen_id
SELECT COUNT(*) FROM (
  SELECT chuyen_id FROM chuyen_di
  WHERE chuyen_id IS NOT NULL
  GROUP BY chuyen_id
  HAVING COUNT(*) > 1
)

-- DQ-R10 | Hợp lệ | chuyen_di.kenh
SELECT COUNT(*) FROM chuyen_di
WHERE kenh IS NULL OR trim(kenh) = ''
   OR lower(trim(kenh)) NOT IN ('doi_tac', 'ung_dung', 'doanh_nghiep')

-- DQ-R11 | Chính xác | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*) FROM chuyen_di
WHERE lower(replace(trim(trang_thai), ' ', '_')) = 'hoan_thanh'
  AND gia_cuoc_vnd IS NOT NULL
  AND (
    (gia_cuoc_vnd = 0 AND trim(coalesce(ma_khuyen_mai, '')) = '')
    OR (gia_cuoc_vnd > 0 AND gia_cuoc_vnd < 5000)
  )

-- DQ-R12 | Nhất quán | thanh_toan.so_tien
SELECT COUNT(*) FROM thanh_toan AS t
JOIN chuyen_di AS c ON c.chuyen_id = t.chuyen_id
WHERE t.don_vi = 'VND'
  AND t.so_tien IS NOT NULL AND c.gia_cuoc_vnd IS NOT NULL
  AND c.gia_cuoc_vnd >= 5000
  AND abs(t.so_tien - c.gia_cuoc_vnd) > 1000

-- DQ-R13 | Hợp lệ | thanh_toan.don_vi
SELECT COUNT(*) FROM thanh_toan
WHERE don_vi IS NULL OR trim(don_vi) <> 'VND'
   OR so_tien IS NULL OR so_tien < 1000 OR so_tien > 10000000
