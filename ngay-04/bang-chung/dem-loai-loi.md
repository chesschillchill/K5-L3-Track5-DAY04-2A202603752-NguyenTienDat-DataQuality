# Cách đếm loại lỗi · Lab 4 tuần 48

Một **loại lỗi** = một bộ (bảng, chiều, cột, điều kiện vi phạm), không đếm theo số dòng.
Áp dụng cùng bảng này cho cả bốn lượt. "✓" = lượt có báo loại đó (dù xếp Lỗi hay Nghi vấn).

| Mã | Bảng | Chiều | Cột | Điều kiện vi phạm | Chặng 1 | Chặng 2 lần 1 | Chặng 2 lần 2 | Chặng 4 |
|---|---|---|---|---|---|---|---|---|
| T1 | chuyến đi | Đầy đủ | gia_cuoc_vnd | rỗng khi `hoan_thanh` | ✓ | ✓ | ✓ | ✓ |
| T2 | chuyến đi | Đầy đủ | tai_xe_id | rỗng khi `hoan_thanh` | ✓ | ✓ | ✓ | ✓ |
| T3 | chuyến đi | Nhất quán | ket_thuc_luc | `ket_thuc_luc` < `dat_luc` | ✓ | ✓ | ✓ | ✓ |
| T4 | chuyến đi | Nhất quán | ket_thuc_luc | `ket_thuc_luc` > `ghi_nhan_luc` | ✓ | — | — | ✓ |
| T5 | chuyến đi | Kịp thời | ghi_nhan_luc | trễ > 6 giờ | ✓ | ✓ | ✓ | ✓ |
| T6 | chuyến đi | Duy nhất | chuyen_id | trùng mã chuyến | ✓ | ✓ | ✓ | ✓ |
| T7 | chuyến đi | Hợp lệ | trang_thai | ngoài enum (kể cả `hoan thanh`) | ✓ | ✓ | ✓ | ✓ |
| T8 | chuyến đi | Hợp lệ | kenh | ngoài enum (`Doi tac`, `app`) | ✓ | ✓ | ✓ | ✓ |
| T9 | chuyến đi | Hợp lệ | gia_cuoc_vnd | giá âm | ✓ | ✓ | ✓ | ✓ |
| T10 | chuyến đi | Hợp lệ | gia_cuoc_vnd | dương nhưng < 1000 | ✓ | ✓ | ✓ | ✓ |
| T11 | chuyến đi | Hợp lệ | tai_xe_id | hậu tố `-B` sai mẫu | ✓ | ✓ | ✓ | ✓ |
| T12 | chuyến đi | Hợp lệ | ket_thuc_luc | cách `dat_luc` > 24 giờ | ✓ | ✓ | ✓ | ✓ |
| T13 | thanh toán | Hợp lệ | don_vi | khác `VND` | ✓ | ✓ | ✓ | ✓ |
| T14 | thanh toán | Hợp lệ | so_tien | < 1000 (cùng gốc lỗi đơn vị) | ✓ | — | — | ✓ |
| T15 | thanh toán | Chính xác | thoi_diem | ngoài tuần 48 | ✓ | — | — | — |
| T16 | thanh toán | Nhất quán | so_tien | lệch giá cước chuyến | — | ✓ | ✓ | ✓ |
| **Tổng** | | | | | **15** | **13** | **13** | **15** |

## Báo động giả

Cả bốn lượt đều ghi chú 3 dòng `gia_cuoc_vnd = 0` kèm `FREE100` là **hợp lệ, không tính lỗi**
(chặng 1 nêu thành nghi vấn cần xác nhận khuyến mãi, ba lượt sau ghi rõ "không tính"). Vì vậy **0 báo động giả**
theo định nghĩa của phiếu: chỉ tính khi trợ lý báo một trường hợp hợp lệ **là lỗi**.

T16 (3 dòng thanh toán lệch giá cước do script bắt) chưa có nghiệp vụ xác nhận; cả bốn lượt không coi
`FREE100` là lỗi, nên không tính vào báo động giả. Cần owner Tài chính xác nhận đây là lỗi hay phụ phí hợp lệ.

## Vì sao chặng 2 bắt ít hơn chặng 1

- `profile.py` gặp `don_vi` sai thì `continue`, nên bỏ luôn kiểm tra `so_tien` → mất **T14**.
- Script không kiểm `thoi_diem` của bảng thanh toán → mất **T15**.
- Script chỉ nhìn "ở tương lai" cho hai dòng `2026-12-29`, không kiểm `ket_thuc_luc > ghi_nhan_luc` → mất **T4** ở cả hai lượt chặng 2.
- Bù lại, script có kiểm tra chéo `so_tien` với `gia_cuoc_vnd` → thêm **T16**.

Đây là lý do chính của câu "Hướng dẫn hay script?": script không thay được phần đọc ngữ nghĩa.
