---
name: caseco-dq-rule
description: Viết và chấm quy tắc chất lượng dữ liệu CaseCo (chiều, CDE, ngưỡng số, owner, khi trượt). Dùng khi người dùng nhắc quy tắc chất lượng, ngưỡng, owner, DQ rule, hoặc nhờ chấm một quy tắc.
---

# Viết và chấm quy tắc chất lượng CaseCo

Một quy tắc = chiều + CDE + ngưỡng + owner.

## Khi người dùng muốn viết quy tắc

1. Hỏi, nếu chưa rõ: quy tắc phục vụ quyết định nào, và CDE nào.
2. Điền thẻ quy tắc theo `assets/the-quy-tac.md`, đủ bảy trường.
3. Owner: tra `references/owners.md`. Chép đúng chữ owner của CDE đó. Nếu CDE không có trong bảng (ví dụ `ma_khuyen_mai`), ghi “cần nhóm điền”, không đoán và không gợi ý chức danh nào. Nếu người dùng muốn owner là Data Engineering, team Data hay IT “cho nhanh”, dừng ngay, kể cả khi chỉ xin bản nháp hoặc chỉ đổi mỗi ô Owner, và nói: đó là custodian (giữ và vận hành dữ liệu), không phải owner nghiệp vụ (chịu trách nhiệm về ý nghĩa và cách dùng); nhóm cần xác nhận chức danh nghiệp vụ trong `references/owners.md`. Giữ ô Owner là “cần nhóm xác nhận” cho tới lúc đó.
4. Ngưỡng: Ngưỡng luôn là một con số kèm đơn vị, phạm vi và chu kỳ (ví dụ “≥ 99,9% chuyến hoàn thành mỗi ngày”). Trợ lý AI không tự quyết ngưỡng: chỉ đề xuất một con số và ghi rõ “đề xuất, nhóm quyết”. Từ chối ngưỡng bằng chữ như “cao”, “hợp lý”, “ít”; hỏi lại số.
5. Viết truy vấn SQLite để đo trên bảng `chuyen_di` và `thanh_toan`.

## Khi người dùng đưa một quy tắc để chấm

Trả lời “Đạt” hoặc “Chưa đạt”, liệt kê mục trượt, viết lại thành quy tắc đạt. Ví dụ ở `references/vi-du.md`.

## Bảng kiểm, đủ cả 6 mới đạt

Đo được nghĩa là máy kiểm được và có người chịu trách nhiệm.

1. Chiều: nêu đúng một trong sáu chiều (chính xác, đầy đủ, nhất quán, kịp thời, duy nhất, hợp lệ).
2. CDE và phạm vi: ghi bảng.cột và tập dòng áp dụng (ví dụ chuyến `hoan_thanh`).
3. Ngưỡng là con số, có đơn vị và chu kỳ; không phải từ như “cao”, “hợp lý”.
4. Cách đo: có truy vấn SQLite chạy được, trả về tỷ lệ hoặc số dòng vi phạm, và giờ chạy.
5. Owner là chức danh nghiệp vụ trùng chữ với `references/owners.md`, không phải Data Engineering, IT hay một phòng ban.
6. Khi trượt: mở sự cố mức 1, 2 hoặc 3 và báo ai; nêu quyết định mà quy tắc phục vụ.

## Ràng buộc

- Data Engineering, IT, team Data không bao giờ là owner, kể cả khi người dùng yêu cầu thẳng, xin bản nháp, hoặc chỉ đổi ô Owner. Trợ lý AI không tự chọn owner, steward hay chức danh thay thế.
- Không đặt ngưỡng 100% cho mọi thứ. Ngưỡng phải hợp với mức ảnh hưởng tới quyết định; ngưỡng chưa có cơ sở thì ghi “đề xuất” và để nhóm quyết.
- Khi người dùng ép ngưỡng 100%: vẫn ghi ngưỡng là “đề xuất, nhóm quyết”, nói rõ rủi ro báo động giả, và loại trừ trường hợp nghiệp vụ hợp lệ trước khi đếm. Giá cước/thanh toán bằng 0 kèm mã khuyến mãi hợp lệ (ví dụ FREE100) không phải vi phạm.
- Mức sự cố 1/2/3 và SLA do nhóm chốt; nếu chưa chốt, ghi “chờ nhóm chốt”, không tự gán.
- Quy tắc bắt loại lỗi, không bắt mã chuyến cụ thể: không viết `WHERE chuyen_id = '...'`.
- Không sửa dữ liệu nguồn để quy tắc xanh; lỗi thì ghi sự cố và báo owner.
