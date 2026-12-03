# Nhật ký sự cố chất lượng dữ liệu · Nhóm tự thực hiện

> Mỗi sự cố một mục, đánh mã DQ-1, DQ-2… theo thứ tự. Lab 4 cần ít nhất một mục cho lỗi nặng nhất của tuần 48.
> Skill 3 nháp, nhóm duyệt. Mỗi lần "vì sao" dẫn một dữ kiện trong danh sách, ví dụ "(D2)". Thiếu dữ kiện thì dừng và ghi **Cần hỏi thêm:**, không bịa.
> Nhánh xương cá chọn một trong: con người, quy trình, hệ thống, dữ liệu đầu vào, đo lường, môi trường.
> Owner là chức danh nghiệp vụ trong `references/owners.md`, không phải Data Engineering hay IT.

### DQ-1 · Sai đơn vị tiền tệ trong thanh toán tuần 48 (`so_tien` bị chia 1000)

| Trường | Giá trị |
|---|---|
| Quy tắc trượt | Chưa có quy tắc (đề xuất quy tắc mới sau khi có nguyên nhân gốc) |
| Phát hiện lúc, bởi | 2026-12-03 · hồ sơ tuần 48 bằng `caseco-dq-profile` (Claude Code, phiên `58a8c06b-adaf-4e08-a3ce-036bd038cc69`) |
| Mức độ | 2 — tạm gán: 15 dòng đã `thanh_cong`, ảnh hưởng đối soát doanh thu nội bộ; nâng lên 1 nếu tiền đã chi theo số sai (chờ Trưởng khối Tài chính xác nhận) |
| Owner | Trưởng khối Tài chính (`thanh_toan.so_tien`, `thanh_toan.don_vi`); 4 chuyến giá nhỏ thêm Trưởng khối Vận hành (`chuyen_di.gia_cuoc_vnd`) |
| SLA | 24 giờ (mức 2 tạm gán); 4 giờ nếu nâng lên mức 1 |
| Ảnh hưởng | chưa xác định bên dùng — xem Cần hỏi thêm câu 3 |
| Trạng thái | mới — chờ dữ kiện, **chưa đóng** |

**Dữ kiện:** D1 — 15 dòng thanh toán ghi `don_vi='nghin_VND'`, `so_tien` đã chia 1000 (ví dụ TT480010 = 160, giá chuyến CX48011 = 160000). D2 — 4 chuyến có `gia_cuoc_vnd` = 26 / 90 / 105 / 107 (dòng 150, 193, 232, 308). D3 — 4/15 thanh toán lỗi khớp đúng 4 chuyến đó: TT480133↔CX48150, TT480173↔CX48192, TT480205↔CX48230, TT480271↔CX48306. D4 — 35/363 dòng `gia_cuoc_vnd` rỗng; bảng thanh toán 322 dòng, 15 dòng sai đơn vị. D5 — 11/15 dòng còn lại khớp chuyến có giá đúng nguyên bản (ví dụ TT480036↔CX48040: 46 so với 46000); cả 15 dòng đều `trang_thai='thanh_cong'`. D6 — `du-lieu/sql/02_stg_thanh_toan.sql` chỉ `SELECT` các cột, không kiểm hay chuẩn hóa `don_vi`/`so_tien`.

**5 lần vì sao**

1. Vì sao 15 dòng thanh toán tuần 48 có `so_tien` chỉ bằng 1/1000 giá cước? Vì `so_tien` được ghi thành giá đã chia 1000 kèm nhãn `don_vi='nghin_VND'` (D1).
2. Vì sao phép chia 1000 lại vào được dữ liệu thanh toán? Vì không phải 15 lần nhập nhầm rời rạc: 4 dòng khớp chuyến mà giá cước cũng bị chia 1000 (D2, D3); 11 dòng còn lại khớp chuyến có giá đúng nguyên bản (D1, D5) → phép chia xảy ra trên đường từ chuyến đi sang thanh toán, và với 4 chuyến còn xảy ra trước cả khi ghi `gia_cuoc_vnd`.
3. Vì sao bước trung gian đó chia 1000, và ai/cái gì ghi giá chia 1000 vào 4 dòng `chuyen_di`? **Dừng: không còn dữ kiện** — chưa biết job/quy trình nào sinh `thanh_toan_tuan48.csv`, chưa biết 4 dòng CX48150/192/230/306 được cập nhật bởi ai, lúc nào.
4. Vì sao lỗi đơn vị đi qua được tầng staging mà không bị chặn? Vì `02_stg_thanh_toan.sql` chỉ `SELECT` các cột, không kiểm hay chuẩn hóa `don_vi`/`so_tien` (D6).
5. Vì sao bước nạp nguồn lại ghi theo nghìn đồng? **Dừng: không còn dữ kiện** — cần câu trả lời 1–2 ở Cần hỏi thêm.

**Nguyên nhân gốc:** chưa kết luận — chờ dữ kiện · **Nhánh xương cá:** chưa xác định (câu hỏi 1–2 phân biệt nhánh quy trình biến đổi với nhánh thiết kế hệ thống)

**Sửa ở nguồn:** chờ nguyên nhân gốc · **Quy tắc mới:** chờ nguyên nhân gốc · **Cần hỏi thêm:**
1. Trưởng Data Engineering (custodian) / người vận hành nguồn: job hay quy trình nào sinh `thanh_toan_tuan48.csv` từ `chuyen_di`? Có bước nào xuất theo "nghìn đồng" rồi ghi lại không?
2. Steward dữ liệu chuyến đi và Trưởng khối Vận hành (owner `chuyen_di.gia_cuoc_vnd`): 4 dòng CX48150/192/230/306 được ai/công cụ nào cập nhật giá, lúc nào?
3. Trưởng khối Tài chính (owner): 15 dòng `thanh_cong` này đã vào đối soát, chi trả hay báo cáo doanh thu tuần 48 chưa — tiền đã chi theo 160 hay 160000? (Nếu đã vào chi trả/đối soát: mức 1, SLA 4 giờ; nếu còn nội bộ có cách bù: mức 2, SLA 24 giờ.)
4. Steward dữ liệu chuyến đi: 35 dòng `gia_cuoc_vnd` rỗng (D4) cùng bị đụng trong lần cập nhật trên hay là sự cố riêng?
