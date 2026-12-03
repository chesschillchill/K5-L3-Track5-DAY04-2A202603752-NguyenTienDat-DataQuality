# Bài viết cá nhân · Trước buổi Ngày 5

**Báo cáo và CDE.** Báo cáo `doanh_thu_theo_kenh` của CaseCo có số chuyến hoàn thành và tổng tiền thanh toán theo ngày, theo kênh. Giám đốc Kinh doanh dùng nó để phân bổ ngân sách khuyến mãi tuần sau. CDE là `doanh_thu_vnd`: cột này sai một đơn vị là cả quyết định phân bổ lệch, dù `so_chuyen` vẫn đúng.

**Ba quy tắc đo được.**

1. *Đầy đủ*: ≥ 99,5% chuyến `hoan_thanh` mỗi ngày có dòng thanh toán `thanh_cong`; đo bằng `COUNT(DISTINCT chuyen_id)` khớp hai bảng lúc 06:00; owner Trưởng khối Tài chính; trượt mức 1, chặn phát hành báo cáo.
2. *Hợp lệ*: ≥ 99,9% dòng thanh toán mỗi ngày có `don_vi = 'VND'` và `so_tien` trong [1.000, 10.000.000]; đo bằng tỷ lệ dòng đạt lúc 06:00; owner Trưởng khối Tài chính; trượt mức 1, không cộng vào doanh thu.
3. *Nhất quán*: ≥ 99% dòng thanh toán mỗi ngày lệch không quá 1.000 VND so với `gia_cuoc_vnd`; đo bằng `JOIN` hai bảng lúc 06:00; owner Trưởng khối Tài chính phối hợp Trưởng khối Vận hành; trượt mức 2, cách ly ngày lỗi.

**Chi phí 1-10-100.** Giả định một người-ngày = 2 triệu VND, một ngày doanh thu kênh = 300 triệu, quyết định phân bổ = 500 triệu. Chặn ở nguồn: kiểm `don_vi` tại API thanh toán, khoảng 2 giờ công/tháng ≈ 2 triệu. Sửa sau khi vào kho: phát hiện, chạy lại, đối soát một ngày với 3 người ≈ 10 triệu, báo cáo trễ một ngày. Để lọt: 15/322 dòng sai đơn vị làm doanh thu hụt khoảng 1,5%, đủ xoay 500 triệu ngân sách sang sai kênh — khoảng 100 lần chi phí chặn.

**Liên hệ buổi học.** Tuần 48 có đúng lỗi này: 15 dòng ghi `nghin_VND`, `so_tien` bị chia 1.000. Pipeline vẫn "xanh" vì kiểu dữ liệu vẫn là số; chỉ quy tắc đơn vị và miền giá trị mới bắt được. Giống ca PHE 2020: pipeline không báo lỗi không có nghĩa dữ liệu đủ.

*(Có dùng trợ lý AI để soát câu chữ.)*
