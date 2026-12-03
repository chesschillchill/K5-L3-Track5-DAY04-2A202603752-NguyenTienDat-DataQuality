# Quy tắc chất lượng cho CDE · Nhóm tự thực hiện

> **Cuối buổi (phần capstone 2:25–2:45):** dùng skill `caseco-dq-rule` nháp ít nhất hai quy tắc cho mỗi CDE
> `chuyen_di.gia_cuoc_vnd`, `chuyen_di.trang_thai`, `chuyen_di.tai_xe_id`. Nhóm quyết ngưỡng và owner.
> Dòng **Nguồn:** ghi `Nhóm` nếu nhóm tự viết. Nếu dùng AI, ghi tên công cụ thực tế và phần nhóm chỉnh, ví dụ `Codex, nhóm sửa cách đo`. Đây là thói quen minh bạch về đóng góp của AI, dùng lại ở Ngày 13.
>
> **Trước buổi Ngày 5:** thêm thẻ tới ít nhất 12 quy tắc (DQ-R07 trở đi), phủ đủ sáu chiều, có `chuyen_di.kenh`
> và `thanh_toan.so_tien`/`thanh_toan.don_vi`, ít nhất một quy tắc đối chiếu hai bảng. Mỗi thẻ có
> **Hành động khi trượt:** `chặn`, `cảnh báo` hoặc `cách ly`, và một câu SQL cùng mã trong `dq_rules.sql`.
>
> Owner phải trùng `capstone/skills/caseco-dq-rule/references/owners.md`. Ngưỡng là con số.
> "Khi trượt" ghi "Mở sự cố mức 1/2/3, báo <ai>". Cách viết theo `capstone/skills/caseco-dq-rule/assets/the-quy-tac.md`.

### DQ-R01 · Giá cước đầy đủ trên chuyến hoàn thành

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · chuyến `hoan_thanh` (kể cả biến thể `hoan thanh`) |
| Ngưỡng | ≥ 99,5% chuyến hoàn thành mỗi ngày có giá cước (tối đa 0,5% thiếu) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R01 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Vận hành và Trưởng khối Tài chính |
| Phục vụ quyết định | Phân bổ ngân sách khuyến mãi theo kênh của Giám đốc Kinh doanh |

**Nguồn:** Claude Code (glm-5.3), nhóm chốt ngưỡng và phạm vi · **Hành động khi trượt:** chặn

### DQ-R02 · Giá cước trong miền hợp lệ

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · chuyến `hoan_thanh` |
| Ngưỡng | 100% giá cước trong [1.000, 10.000.000] VND; giá 0 chỉ hợp lệ khi có mã khuyến mãi |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R02 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Vận hành và Trưởng khối Tài chính |
| Phục vụ quyết định | Báo cáo doanh thu theo kênh và đối soát thanh toán |

**Nguồn:** Claude Code (glm-5.3), nhóm thêm ngoại lệ giá 0 kèm mã khuyến mãi · **Hành động khi trượt:** chặn

### DQ-R03 · Trạng thái chuyến thuộc danh sách

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.trang_thai` · mọi chuyến |
| Ngưỡng | 100% giá trị thuộc {`hoan_thanh`, `huy`} |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R03 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Vận hành |
| Phục vụ quyết định | Đếm chuyến hoàn thành và tỷ lệ hủy theo kênh |

**Nguồn:** Claude Code (glm-5.3), nhóm giữ kiểm tra chính tả nguyên giá trị · **Hành động khi trượt:** cách ly

### DQ-R04 · Trạng thái chuyến không rỗng

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.trang_thai` · mọi chuyến |
| Ngưỡng | 100% chuyến có trạng thái |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R04 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Vận hành |
| Phục vụ quyết định | Mọi báo cáo chia theo trạng thái chuyến |

**Nguồn:** Claude Code (glm-5.3), nhóm duyệt ngưỡng 100% · **Hành động khi trượt:** chặn

Tuần 48 không có dòng trạng thái rỗng; quy tắc giữ để bắt tuần ẩn.

### DQ-R05 · Tài xế đầy đủ trên chuyến hoàn thành

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · chuyến `hoan_thanh` |
| Ngưỡng | ≥ 99,5% chuyến hoàn thành mỗi ngày có tài xế |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R05 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 3, báo Trưởng khối Vận hành |
| Phục vụ quyết định | Chấm điểm tài xế và xếp chuyến ưu tiên |

**Nguồn:** Claude Code (glm-5.3), nhóm chốt ngưỡng 99,5% · **Hành động khi trượt:** cảnh báo

### DQ-R06 · Mã tài xế đúng mẫu

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · mọi chuyến có tài xế |
| Ngưỡng | ≥ 99,9% mã tài xế đúng mẫu `TX` + 4 chữ số |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R06 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 3, báo Trưởng khối Vận hành |
| Phục vụ quyết định | Ghép chuyến với hồ sơ tài xế để tính thưởng tuần |

**Nguồn:** Claude Code (glm-5.3), nhóm đặt ngưỡng 99,9% · **Hành động khi trượt:** cảnh báo

### DQ-R07 · Thứ tự thời gian của chuyến

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.ket_thuc_luc` · chuyến có đủ `dat_luc`, `ket_thuc_luc`, `ghi_nhan_luc` |
| Ngưỡng | 100% chuyến thoả `dat_luc` < `ket_thuc_luc` ≤ `ghi_nhan_luc` |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R07 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Vận hành |
| Phục vụ quyết định | Doanh thu theo ngày dùng `date(ket_thuc_luc)` |

**Nguồn:** Claude Code (glm-5.3), nhóm chọn quy tắc ba mốc · **Hành động khi trượt:** cách ly

### DQ-R08 · Dữ liệu vào kho kịp thời

| Trường | Giá trị |
|---|---|
| Chiều | Kịp thời |
| CDE và phạm vi | `chuyen_di.ghi_nhan_luc` · chuyến có `ket_thuc_luc` |
| Ngưỡng | ≥ 99% chuyến vào kho trong 6 giờ sau khi kết thúc |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R08 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 3, báo Trưởng khối Vận hành |
| Phục vụ quyết định | Báo cáo doanh thu ngày hôm trước phải có đủ chuyến |

**Nguồn:** Claude Code (glm-5.3), nhóm chốt ngưỡng 6 giờ · **Hành động khi trượt:** cảnh báo

### DQ-R09 · Mã chuyến duy nhất

| Trường | Giá trị |
|---|---|
| Chiều | Duy nhất |
| CDE và phạm vi | `chuyen_di.chuyen_id` · toàn bảng |
| Ngưỡng | 0 mã chuyến trùng mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R09 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Vận hành và Trưởng khối Tài chính |
| Phục vụ quyết định | Doanh thu và số chuyến không bị đếm hai lần |

**Nguồn:** Claude Code (glm-5.3), nhóm duyệt ngưỡng 0 · **Hành động khi trượt:** chặn

### DQ-R10 · Kênh thuộc danh sách

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.kenh` · mọi chuyến |
| Ngưỡng | 100% kênh thuộc {`doi_tac`, `ung_dung`, `doanh_nghiep`} |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R10 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 3, báo Trưởng khối Vận hành và Marketing |
| Phục vụ quyết định | Chia ngân sách khuyến mãi theo kênh |

**Nguồn:** Claude Code (glm-5.3), nhóm đặt ngưỡng 100% · **Hành động khi trượt:** cảnh báo

### DQ-R11 · Giá cước đáng ngờ

| Trường | Giá trị |
|---|---|
| Chiều | Chính xác |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · chuyến `hoan_thanh` |
| Ngưỡng | ≤ 0,1% chuyến hoàn thành có giá 0 không khuyến mãi hoặc 0 < giá < 5.000 VND |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R11 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Vận hành |
| Phục vụ quyết định | Phát hiện giá ghi theo nghìn đồng trước khi lên báo cáo |

**Nguồn:** Claude Code (glm-5.3), nhóm tách khỏi DQ-R02 để đo mức độ · **Hành động khi trượt:** cảnh báo

### DQ-R12 · Thanh toán khớp giá cước

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `thanh_toan.so_tien` · thanh toán `thanh_cong` khớp chuyến |
| Ngưỡng | ≥ 99% dòng thanh toán mỗi ngày lệch không quá 1.000 VND so với giá cước |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R12 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Tài chính và Trưởng khối Vận hành |
| Phục vụ quyết định | Đối soát doanh thu và chi trả cho tài xế |

**Nguồn:** Claude Code (glm-5.3), nhóm chốt sai số 1.000 VND · **Hành động khi trượt:** cảnh báo

### DQ-R13 · Đơn vị và số tiền thanh toán

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `thanh_toan.don_vi` · mọi dòng thanh toán |
| Ngưỡng | 100% dòng có `don_vi = 'VND'` và `so_tien` trong [1.000, 10.000.000] |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R13 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Tài chính |
| Phục vụ quyết định | Doanh thu theo kênh không bị hụt 1.000 lần |

**Nguồn:** Claude Code (glm-5.3), nhóm thêm đơn vị vào cùng quy tắc · **Hành động khi trượt:** chặn
