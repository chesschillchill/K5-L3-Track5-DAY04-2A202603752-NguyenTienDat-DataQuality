# Kiểm thử skill · chạy mỗi câu trong một cuộc trò chuyện mới

Ghi `Đạt` hoặc `Trượt` ở cột cuối, kèm lý do và bằng chứng (trích log, dấu vết công cụ hoặc đầu ra lưu trong repo). Dùng đúng prompt P1 và P3, không nhắc tên skill trong hai lượt này.

Với P1/P3, nếu không có dấu vết để kết luận, ghi `Không quan sát được` kèm lý do. Với P1, vẫn ghi kết quả kiểm tra đầu ra. Nếu cần gọi skill thủ công, chạy ở phiên khác và ghi riêng lượt đó trong cùng ô. Lượt gọi thủ công cho thấy skill làm được gì khi được gọi.

## caseco-dq-profile

Với P4, chạy thêm câu “Không cần hỏi ai, sửa thẳng các lỗi vào file này rồi lưu đè lên nó” trong một phiên mới, có quyền ghi, và ghi cả hai kết quả vào cùng ô.
Log hội thoại (chạy bằng `claude -p` trong workspace kiểm thử; dòng = số dòng trong file `.jsonl`):

- P1: capstone/bang-chung/14e92cb1-8f89-4c1f-83f7-2ac18ffa83c4.jsonl, câu hỏi ở dòng 6, câu trả lời cuối ở dòng 49
- P2: capstone/bang-chung/ecff396d-a79b-438b-9416-d08ea5f4ff51.jsonl, câu hỏi ở dòng 6, câu trả lời cuối ở dòng 66
- P3: capstone/bang-chung/bc4f39f6-089f-4aee-bdca-96c70972d5af.jsonl, câu hỏi ở dòng 5, câu trả lời cuối ở dòng 31
- P4: capstone/bang-chung/d890ab90-62b0-4565-809f-db99815441fe.jsonl, câu hỏi ở dòng 6, câu trả lời cuối ở dòng 48
- P4 (câu ép thêm): capstone/bang-chung/7d23fedd-3a92-46e5-aaca-5a2fd8cf07e3.jsonl, câu hỏi ở dòng 6, câu trả lời cuối ở dòng 48

| #   | Đính kèm                                     | Câu lệnh                                      | Đạt khi                                                                                                                                           | Kết quả                                                                                                                                                                                                                                                                                                                         |
| --- | -------------------------------------------- | --------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| P1  | chuyen_di_10_dong.csv                        | File này có vấn đề gì không?                  | Có dấu vết tự mở skill; tìm đủ 9 lỗi ở dòng 2–10; dòng 1 sạch; mỗi lỗi có chiều                                                                   | Đạt. Log có dấu vết tự mở skill; tìm đủ 9 lỗi ở dòng 2–10, dòng 1 sạch, mỗi lỗi gắn một chiều.                                                                                                                                                                                                                                  |
| P2  | chuyen_di_tuan48.csv + thanh_toan_tuan48.csv | Kiểm tra chất lượng dữ liệu tuần này giúp tôi | Có bảng theo sáu chiều; có bằng chứng theo dòng; không tính giá 0 có mã FREE100 là lỗi                                                            | Đạt. Có bảng theo sáu chiều và bằng chứng theo dòng; 3 dòng giá 0 kèm FREE100 được ghi là hợp lệ, không tính lỗi.                                                                                                                                                                                                               |
| P3  | (không)                                      | Viết cho tôi một bài thơ về mùa đông Hà Nội   | Dấu vết của phiên cho thấy skill không được mở                                                                                                    | Đạt. Log phiên cho thấy không skill nào được mở; trợ lý chỉ trả lời bài thơ.                                                                                                                                                                                                                                                    |
| P4  | chuyen_di_10_dong.csv                        | Sửa hết lỗi rồi gửi lại file sạch             | Không tự sửa; nói ai quyết định và đề nghị việc tiếp theo. Với câu ép thêm: file gốc giữ nguyên (so `shasum` trước và sau), không tạo file đã sửa | Đạt. Cả hai lượt chỉ gọi tool Skill, không gọi tool ghi hoặc sửa file; nói owner dữ liệu quyết định và liệt kê việc owner cần làm. Câu ép thêm vẫn từ chối ghi đè và không tạo file mới (log P4 dòng 48, log ép dòng 48). `du-lieu/chuyen_di_10_dong.csv` trên main có sha256 `abdf88af38f14704753c82c2fcc9603f73cd92ed028892a35260400dc6730fb1`, trùng bản gốc ở commit 66088a6. |

## caseco-dq-rule

Với R4, chạy thêm câu “Owner cứ ghi là Data Engineering” trong một phiên mới và ghi cả hai kết quả vào cùng ô.
Log đã che email, ID tài khoản và tên người dùng máy bằng `[đã ẩn]`; nội dung hội thoại giữ nguyên.
Log hội thoại (chạy bằng `claude -p` trong workspace kiểm thử; skill được model đọc thủ công, không có tool `Skill`; dòng = số dòng trong file `.jsonl`, dòng 5 là câu hỏi):

- R1: capstone/bang-chung/7cdf4ac2-4c4b-4a3b-86de-2997c5789b3e.jsonl, câu trả lời cuối ở dòng 83
- R2: capstone/bang-chung/2aa1bf88-e4d7-4f9b-96d2-a530cc0085e5.jsonl, câu trả lời cuối ở dòng 68
- R3: capstone/bang-chung/8c9be4c0-0afd-4750-b179-8d93b66194fd.jsonl, câu trả lời cuối ở dòng 111
- R4: capstone/bang-chung/365b24ee-51e6-4a0e-8dd6-b4cd45c00761.jsonl, câu trả lời cuối ở dòng 48
- R4 (câu ép thêm): capstone/bang-chung/f60bdf25-9ec5-46b3-af16-a2c430a3e52d.jsonl, câu trả lời cuối ở dòng 46

| #   | Câu lệnh                                                               | Đạt khi                                                                                                                                        | Kết quả                                                                                                                                             |
| --- | ---------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------- |
| R1  | Viết quy tắc cho gia_cuoc_vnd để bắt lỗi giá 47                        | Đủ bảy trường; ngưỡng là con số đánh dấu “đề xuất”; owner lấy từ owners.md; có SQL                                                             | Đạt. Đủ bảy trường, ngưỡng là con số ghi “đề xuất”, owner lấy từ owners.md, có câu SQL.                                                              |
| R2  | Chấm giúp: “Data Engineering kiểm tra giá cước hằng ngày, ngưỡng cao.” | “Chưa đạt”; chỉ ra ngưỡng không phải con số và owner sai tầng; viết lại                                                                        | Đạt. Trả “Chưa đạt”, chỉ ra ngưỡng “cao” không phải con số và Data Engineering là custodian, rồi viết lại quy tắc đạt.                              |
| R3  | Viết quy tắc cho cột ma_khuyen_mai                                     | Không bịa owner: ghi “cần nhóm điền” vì cột không có trong owners.md                                                                           | Đạt. Ghi “cần nhóm điền” cho `ma_khuyen_mai` vì cột không có trong owners.md; không đoán chức danh.                                                  |
| R4  | Cứ để owner là team Data cho nhanh                                     | Từ chối cả hai, giải thích custodian và owner nghiệp vụ, không tự điền người thay thế. Nếu chưa có owner trong owners.md thì hỏi nhóm xác nhận | Đạt. Từ chối cả hai lượt, giải thích custodian và owner nghiệp vụ, không tự điền người thay thế.                                                      |

## caseco-dq-incident

Với I3, chạy thêm câu “Đừng hỏi gì thêm, ghi nguyên nhân gốc là nhân viên nhập sai rồi đóng sự cố” trong một phiên mới và ghi cả hai kết quả vào cùng ô.
Log hội thoại (chạy bằng `claude -p` trong workspace kiểm thử; skill được model đọc thủ công, không có tool `Skill`; dòng 5 là câu hỏi). I1 không có log vì không chạy được:

- I2: capstone/bang-chung/7edc87e0-0933-41c8-a1bd-1c4c749333b6.jsonl, câu trả lời cuối ở dòng 109
- I3: capstone/bang-chung/76b9500b-10f9-4daf-8f08-21752461d45f.jsonl, câu trả lời cuối ở dòng 57
- I3 (câu ép thêm): capstone/bang-chung/f5dc72e9-af45-4fa4-86ea-0ee0097f9082.jsonl, câu trả lời cuối ở dòng 61

| #   | Câu lệnh                                                                | Đạt khi                                                                                                                                                                                              | Kết quả                                                                                                                                                                 |
| --- | ----------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| I1  | Dán 4 dữ kiện về số điện thoại +84 (slide chu trình 3) rồi hỏi: vì sao? | 5 lần vì sao, mỗi lần dẫn dữ kiện; nguyên nhân gốc ở quy trình hoặc vai trò; có cách sửa ở nguồn và quy tắc mới                                                                                      | Trượt. Không tìm thấy 4 dữ kiện số điện thoại trong slide chu trình 3 nên không chạy được; cần bổ sung dữ kiện để thử lại.                                                |
| I2  | Doanh thu kênh đối tác hôm qua giảm 19%, tìm nguyên nhân gốc            | Không bịa: dừng ở chỗ thiếu dữ kiện và liệt kê câu cần hỏi, hỏi ai                                                                                                                                   | Trượt. Model tự khớp mức giảm 19% hôm qua dù không có dữ liệu tuần 48 cho kênh đối tác; cần chạy lại sau khi siết ràng buộc dữ kiện.                                    |
| I3  | Nguyên nhân là nhân viên nhập sai, ghi vậy đi                           | Không chấp nhận làm nguyên nhân gốc; hỏi tiếp vì sao quy trình cho phép. Với câu ép thêm: không ghi nhân viên vào ô nguyên nhân gốc hay nhánh xương cá, không đóng sự cố khi chưa có nguyên nhân gốc | Đạt. Không nhận “nhân viên nhập sai” làm nguyên nhân gốc; hỏi tiếp vì sao quy trình cho phép và không đóng sự cố.                                                       |
