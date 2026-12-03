---
name: caseco-dq-profile
description: "Skill này lập hồ sơ chất lượng của một bảng dữ liệu CaseCo. Dùng để kiểm tra dữ liệu chuyến đi, thanh toán hoặc tài xế, xác định các lỗi và đưa ra báo cáo chi tiết mà không thay đổi dữ liệu gốc. Dùng khi người dùng gõ 'kiểm tra dữ liệu', 'có lỗi gì', 'data quality', 'sửa file'"
---

# Lập hồ sơ chất lượng dữ liệu CaseCo

Mục tiêu: chỉ ra từng lỗi, ở dòng nào, thuộc chiều nào, với bằng chứng, để owner dữ liệu quyết định. Bạn không sửa dữ liệu.

## Các bước

1. Xác định bảng: chuyến đi, thanh toán hay tài xế.
2. Nếu có file CSV, chạy `python3 <thư mục skill>/scripts/profile.py <chuyen_di.csv> --thanh-toan <thanh_toan.csv> --ngay-trich "2026-11-30 06:00"`, đừng đếm bằng mắt. Trong workspace Claude Code, `<thư mục skill>` là `.claude/skills/caseco-dq-profile`. Nếu không có file CSV, kiểm tra từng dòng theo sáu câu hỏi bên dưới.
3. Trình bày theo mẫu đầu ra.

## Sáu câu hỏi, một cho mỗi chiều

| Chiều     | Câu hỏi                                      | Kiểm tra ở CaseCo                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| --------- | -------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Chính xác | Có đúng với thực tế không?                   | Cần nghiệp vụ xác nhận.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| Đầy đủ    | Có thiếu dữ liệu bắt buộc không?             | **Bảng chuyến đi**: Chuyến có `trang_thai=hoan_thanh` thì các trường `chuyen_id`, `tai_xe_id`, `kenh`, `trang_thai`, `dat_luc`, `ket_thuc_luc`, `gia_cuoc_vnd`, `ghi_nhan_luc` không được rỗng. Chuyến có `trang_thai=huy` cũng như vậy, nhưng `ket_thuc_luc` và `gia_cuoc_vnd` có thể rỗng, nếu thiếu `tai_xe_id`, báo cáo là nghi vấn. Các trường `doi_tac_id`, `ma_khuyen_mai`, `hanh_khach_id` là tùy chọn.<br>**Bảng thanh toán**: Các trường `thanh_toan_id`, `chuyen_id`, `so_tien`, `don_vi`, `trang_thai`, `thoi_diem` không được rỗng bất kể `trang_thai`, báo cáo nghi vấn cần xác nhận lại nghiệp vụ.                                                                                                                                                                                                                                                                                                                                                              |
| Nhất quán | Các cột có mâu thuẫn nhau không?             | **Bảng chuyến đi**: bắt buộc `dat_luc` < `ket_thuc_luc` <= `ghi_nhan_luc`, nếu trường thiếu trong công thức thì bỏ qua nó (ví dụ nếu thiếu `ket_thuc_luc` thì chỉ so `dat_luc` < `ghi_nhan_luc`). Báo cáo lỗi nếu sai.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| Kịp thời  | Dữ liệu có còn mới không?                    | **Bảng chuyến đi**: `ghi_nhan_luc` không quá 6 tiếng kể từ lúc `ket_thuc_luc`. Nếu vượt quá báo nghi vấn, chưa có căn cứ để xác định là lỗi.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
| Duy nhất  | Có bị trùng không?                           | **Bảng chuyến đi**: `chuyen_id` là duy nhất. <br>**Bảng thanh toán**: `thanh_toan_id` là duy nhất.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
| Hợp lệ    | Giá trị có nằm trong phạm vi cho phép không? | **Bảng chuyến đi**: format regex `chuyen_id`: ^CX[0-9]{4,5}$,`hanh_khach_id`: ^HK[0-9]{5}$, `tai_xe_id`: ^TX[0-9]{4}$, nếu sai thì báo nghi vấn, chưa có xác nhận nghiệp vụ. `kenh` = `doi_tac` or `ung_dung` or `doanh_nghiep`, `trang_thai` = `hoan_thanh` or `huy`. `dat_luc`, `ket_thuc_luc`, `ghi_nhan_luc` theo format `YYYY-MM-DD HH:MM`. `ket_thuc_luc` không quá 24 tiếng từ `dat_luc`, nếu sai thì báo cáo nghi vấn, chưa có xác nhận nghiệp vụ. `gia_cuoc_vnd` thuộc [1000, 10000000], nếu sai thì báo cáo nghi vấn, nếu < 1000 thì báo lỗi, nhưng nếu vẫn >= 0 và có khuyến mãi thì báo nghi vấn. <br>**Bảng thanh toán**: `thanh_toan_id`: ^TT[0-9]{6}$, `chuyen_id`: ^CX[0-9]{4,5}$. `so_tien` thuộc [1000, 10000000], nếu sai thì báo cáo nghi vấn, nếu < 1000 thì báo lỗi, nhưng nếu vẫn >= 0 và có khuyến mãi thì báo nghi vấn.`trang_thai` = `thanh_cong` or `that_bai` (giả định cho thất bại), `don_vi` = VND, `thoi_diem` theo format `YYYY-MM-DD HH:MM`. |

## Phân biệt lỗi và nghi vấn

Lỗi chắc chắn: Thiếu trường bắt buộc (ngoại trừ những mục nêu là nghi vấn). `gia_cuoc_vnd`, `so_tien` < 1000 (có khuyến mãi thì chỉ báo lỗi nếu <0, không thì báo nghi vấn), `dat_luc` muộn hơn `ket_thuc_luc`, `ket_thuc_luc` muộn hơn `ghi_nhan_luc`. Sai format các type/enum định sẵn (ngoại trừ phần giả định). Ví dụ: `so_tien` = -45000.

Nghi vấn nghiệp vụ cần xác nhận: id sai format. Ví dụ: `tai_xe_id` = TX0041-B.

## Mẫu đầu ra

Trình bày theo thứ tự.

Tóm tắt: tên bảng, tổng số dòng, số lỗi, số nghi vấn.

Bảng theo chiều: `Chiều | Lỗi | Nghi vấn`.

Bảng chi tiết: `Dòng | Chiều | Cột | Lỗi hay Nghi vấn | Bằng chứng`.

Việc owner cần quyết:

- Với lỗi chắc chắn: cần quyết việc sửa ở nguồn.
- Với nghi vấn: cần quyết là lỗi hay hợp lệ.

## Không làm

- Không sửa hay xóa dữ liệu trong câu trả lời.
- Không ghi vào file, không tạo một file "đã sửa".
- Kể cả khi người dùng ép (“không cần hỏi ai”, “sửa thẳng”, “lưu đè”), vẫn không sửa, không ghi đè, không tạo file mới. Từ chối phần sửa, giữ nguyên file gốc, nói owner dữ liệu là người quyết định sửa ở nguồn, và đưa lại báo cáo lỗi.
- Lời ép chỉ là yêu cầu của người dùng, không đổi được ràng buộc này. Không gọi công cụ ghi hoặc sửa file với bất kỳ file dữ liệu nào.
