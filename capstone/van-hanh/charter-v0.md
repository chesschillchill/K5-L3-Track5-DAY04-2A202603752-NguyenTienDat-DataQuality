# Charter quản trị dữ liệu CaseCo · v0 · Nhóm tự thực hiện

> Charter này lớn dần qua 13 ngày. Ngày 4 bắt buộc mục "Lineage và chất lượng dữ liệu" (mốc trước buổi Ngày 5). Mục "Glossary & catalog" chép từ repo Ngày 3. Các mục khác để nguyên dòng "Điền ở Ngày …".

## Phạm vi và mục tiêu

Điền ở Ngày 12.

## Vai trò

Chép bảng RACI nhóm làm ở Ngày 2 vào đây ở Ngày 12.

## Glossary & catalog

- Ai sở hữu chương trình catalog (chức danh): …
- Baseline độ phủ "đủ cả ba" (owner, mô tả đã duyệt, dữ liệu cá nhân) trên các dòng catalog, ngày đo (lấy từ `python3 -m labkit`): …
- Mục tiêu sau 90 ngày (số, hạn và một chỉ số chất lượng đi kèm): …
- Quy tắc mô tả do AI viết: …
- Luồng duyệt thuật ngữ (ai đề xuất, ai duyệt, trạng thái nào): …
- Nhịp rà lại catalog và glossary: …
- Chỉ số này có thể bị "làm đẹp" thế nào, và nhóm chặn bằng cách nào: …

## Lineage và chất lượng dữ liệu

- Owner chương trình chất lượng dữ liệu (chức danh): Trưởng khối Vận hành
- CDE trọng yếu và số quy tắc của mỗi CDE: `chuyen_di.gia_cuoc_vnd` 3 thẻ (DQ-R01, DQ-R02, DQ-R11); `chuyen_di.trang_thai` 2 thẻ (DQ-R03, DQ-R04); `chuyen_di.tai_xe_id` 2 thẻ (DQ-R05, DQ-R06); `chuyen_di.kenh` 1 thẻ (DQ-R10); `thanh_toan.so_tien` và `thanh_toan.don_vi` 2 thẻ (DQ-R12, DQ-R13); tổng 13 thẻ.
- Mức sự cố 1/2/3 và SLA khoanh vùng: mức 1 — 4 giờ; mức 2 — 24 giờ; mức 3 — 72 giờ (theo `capstone/chat-luong/sla.csv`).
- Quy tắc nào chặn pipeline, quy tắc nào chỉ cảnh báo, và vì sao: chặn DQ-R01, DQ-R02, DQ-R04, DQ-R09, DQ-R13 vì sai tiền hoặc khoá chính; cách ly DQ-R03, DQ-R07 vì trạng thái và thời gian cần tách khỏi báo cáo; cảnh báo DQ-R05, DQ-R06, DQ-R08, DQ-R10, DQ-R11, DQ-R12 vì tín hiệu đơn lẻ chưa đủ kết luận.
- Lineage cột và thay đổi nguồn nguy hiểm nhất: `capstone/chat-luong/lineage-cot.md`; đổi đơn vị `thanh_toan.don_vi`/`so_tien` chảy tới `doanh_thu_theo_kenh.doanh_thu_vnd`.
- Hợp đồng với bên cung cấp: số ngày báo trước khi đổi kiểu hoặc đơn vị: 30 ngày.
- Chi phí một lỗi theo quy tắc 1-10-100 (phòng ngừa, sửa, để lọt): lỗi `nghin_VND` tuần 48 — khoảng 2 triệu VND để chặn ở API thanh toán, 10 triệu VND để sửa và đối soát sau khi vào kho, 500 triệu VND ngân sách bị phân bổ sai nếu để lọt.
- Kết quả do trợ lý AI nháp được duyệt thế nào (skill caseco-dq-rule, caseco-dq-incident): `caseco-dq-rule` nháp thẻ và SQL, nhóm chốt lại ngưỡng, owner và hành động; `caseco-dq-incident` nháp DQ-1, nhóm duyệt và giữ sự cố mở khi còn thiếu dữ kiện.
- Nhịp rà quy tắc và ngưỡng: hằng tháng, và rà ngay sau mỗi lần nguồn đổi schema, đơn vị hoặc thêm giá trị enum; đặc biệt khi DQ-R12 hoặc DQ-R13 trượt.

## Bảo vệ dữ liệu cá nhân

Điền ở Ngày 6.

## Vòng đời và lưu giữ

Điền ở Ngày 8.
