# Phiếu săn lỗi · 10 dòng · Chu trình 1 · Nhóm tự thực hiện

> File: `du-lieu/chuyen_di_10_dong.csv`. Làm theo cặp trong 8 phút, rồi đổi phiếu với cặp bên cạnh để chấm chéo.
> Mỗi dòng ghi đúng một trong ba chữ: **Lỗi** (chắc chắn sai theo một quy tắc đã biết), **Nghi vấn** (bất thường, cần nghiệp vụ xác nhận), **Sạch**.
> Dòng Lỗi hoặc Nghi vấn ghi một trong sáu chiều: Chính xác, Đầy đủ, Nhất quán, Kịp thời, Duy nhất, Hợp lệ. Bằng chứng là cột và giá trị cụ thể, không viết "trông lạ".
> Cột "Phe thấy đau nhất" ghi Marketing, Tài chính hoặc Data Science: lỗi này làm hỏng quyết định của ai.

| Dòng | Chuyến | Lỗi hay nghi vấn | Chiều     | Bằng chứng                                                     | Phe thấy đau nhất |
| ---- | ------ | ---------------- | --------- | -------------------------------------------------------------- | ----------------- |
| 1    | CX1001 | Sạch             | _         | _                                                              | _                 |
| 2    | CX1002 | Lỗi              | Đầy đủ    | `gia_cuoc_vnd` rỗng dù `trang_thai = hoan_thanh`               | Tài chính         |
| 3    | CX1003 | Lỗi              | Hợp lệ    | `kenh = 'Doi tac'`, sai format (so với các dòng khác)          | Marketing         |
| 4    | CX1004 | Lỗi              | Nhất quán | `ket_thuc_luc` < `dat_luc`                                     | Data Science      |
| 5    | CX1005 | Nghi vấn         | Kịp thời  | `ghi_nhan_luc = 2026-11-25 10:15` sau 3 ngày từ `ket_thuc_luc` | Data Science      |
| 6    | CX1005 | Lỗi              | Duy nhất  | `chuyen_id` trùng với dòng 5 (dòng này đáng tin hơn)           | Data Science      |
| 7    | CX1007 | Lỗi              | Hợp lệ    | `gia_cuoc_vnd` = 47                                            | Tài chính         |
| 8    | CX1008 | Nghi vấn         | Hợp lệ    | `tai_xe_id = TX0023-B` lệch format với các dòng khác           | Data Science      |
| 9    | CX1009 | Lỗi              | Hợp lệ    | `ket_thuc_luc` sau 30 ngày từ `dat_luc`                        | Data Science      |
| 10   | CX1010 | Lỗi              | Hợp lệ    | `gia_cuoc_vnd = -45000` < 0                                    | Tài chính         |

**Cặp chấm chéo là:** 2A202603767

**Một dòng hai cặp ghi khác nhau, và nhóm chốt thế nào:**

- Dòng 3 bạn chọn Chiều: Nhất quán -> Thống nhất kịp thời.
- Dòng 9 bạn chọn Chiều: Nhất quán -> Không chốt, vẫn giữ mỗi người (bài cá nhân).
