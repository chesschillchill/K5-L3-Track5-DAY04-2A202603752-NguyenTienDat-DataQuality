# Hợp đồng chất lượng dữ liệu · nguồn chuyến đi và thanh toán · Nhóm tự thực hiện

> Mốc: trước buổi Ngày 5. Hợp đồng là cam kết giữa bên sinh dữ liệu (ứng dụng, hệ thống thanh toán) và bên dùng
> (Data Engineering, báo cáo doanh thu, mô hình tài xế). Mỗi cột ghi kiểu, đơn vị hoặc định dạng, miền giá trị hợp lệ,
> mã quy tắc trong `quy-tac-cde.md` kiểm cột đó, và chiều theo chuẩn ODCS (Open Data Contract Standard):
> `accuracy`, `completeness`, `conformity`, `consistency`, `coverage`, `timeliness`, `uniqueness` (có thể ghi nhiều, cách nhau dấu phẩy).

**Bên cung cấp:** Ứng dụng đặt xe CaseCo và hệ thống thanh toán CaseCo.
**Bên sử dụng:** Data Engineering, báo cáo doanh thu theo kênh, nhóm Khoa học dữ liệu (mô hình chấm điểm tài xế).
**Owner hợp đồng (chức danh):** Trưởng khối Tài chính.

| Cột | Kiểu | Đơn vị hoặc định dạng | Miền giá trị hợp lệ | Quy tắc (mã) | Chiều ODCS |
|---|---|---|---|---|---|
| chuyen_di.gia_cuoc_vnd | INTEGER | VND | 1.000–10.000.000; 0 chỉ khi có mã khuyến mãi | DQ-R01, DQ-R02, DQ-R11 | completeness, conformity, accuracy |
| chuyen_di.trang_thai | TEXT | enum | hoan_thanh, huy | DQ-R03, DQ-R04 | conformity, completeness |
| chuyen_di.tai_xe_id | TEXT | `TX` + 4 chữ số | khớp `^TX[0-9]{4}$` | DQ-R05, DQ-R06 | completeness, conformity |
| chuyen_di.kenh | TEXT | enum | doi_tac, ung_dung, doanh_nghiep | DQ-R10 | conformity, completeness |
| thanh_toan.so_tien | INTEGER | VND | 1.000–10.000.000; lệch giá cước không quá 1.000 | DQ-R12, DQ-R13 | accuracy, consistency, completeness |
| thanh_toan.don_vi | TEXT | enum | VND | DQ-R13 | conformity, consistency |

## Thay đổi và vi phạm

**Số ngày báo trước khi đổi kiểu hoặc đơn vị:** 30
**Khi bên cung cấp vi phạm hợp đồng, ai quyết định chặn pipeline:** Trưởng khối Tài chính, sau khi Trưởng khối Vận hành xác nhận phạm vi ảnh hưởng.
**dbt contract có bắt được đổi đơn vị không:** Không. dbt contract chỉ kiểm tên cột và kiểu dữ liệu lúc build; `so_tien` vẫn là số nguyên khi đổi sang nghìn đồng. Chỉ quy tắc miền giá trị và đơn vị DQ-R13 cùng đối chiếu hai bảng DQ-R12 mới bắt được.

> Gợi ý cho câu cuối: dbt model contract kiểm tên cột và kiểu dữ liệu lúc build. Nếu `so_tien` vẫn là số nguyên
> nhưng tính theo nghìn đồng thì sao? Phần nào của hợp đồng ở trên mới bắt được?
