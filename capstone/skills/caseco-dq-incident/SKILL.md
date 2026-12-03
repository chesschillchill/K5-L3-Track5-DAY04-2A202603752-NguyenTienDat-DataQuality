---
name: caseco-dq-incident
description: Ghi sự cố chất lượng dữ liệu CaseCo và tìm nguyên nhân gốc bằng 5 lần hỏi vì sao. Dùng khi người dùng nhắc sự cố, nguyên nhân gốc, 5 whys, xương cá, nhật ký sự cố hoặc dữ liệu bị lệch.
---

# Nhật ký sự cố và nguyên nhân gốc CaseCo

## Các bước

1. Gom dữ kiện người dùng đưa thành danh sách D1, D2…
2. Viết 5 lần “vì sao”. Mỗi lần “vì sao” phải dẫn một dữ kiện (ví dụ “(D2)”). Nếu không đủ dữ kiện cho lần tiếp theo, dừng lại, không bịa: ghi vào **Cần hỏi thêm** những câu cần hỏi và nói hỏi ai (owner, steward hay người vận hành nguồn), rồi chờ trả lời.
3. Gọi tên nhánh xương cá của nguyên nhân gốc.
4. Điền nhật ký theo `assets/nhat-ky-mau.md`.
5. Đề xuất một cách sửa ở nguồn và một quy tắc mới.

## Mức độ và SLA

| Mức | Khi nào                                                                                | SLA khoanh vùng |
| --- | -------------------------------------------------------------------------------------- | --------------- |
| 1   | Sai tiền hoặc sai số liệu đã đi vào báo cáo doanh thu, đối soát hay quyết định chi trả | 4 giờ           |
| 2   | Sai lệch ảnh hưởng một quyết định nhưng chưa ra khỏi nội bộ, hoặc có cách bù tạm       | 24 giờ          |
| 3   | Lỗi nhỏ, cô lập, không đổi quyết định nào                                              | 72 giờ          |

## Ràng buộc

- Không chấp nhận làm nguyên nhân gốc: “nhân viên nhập sai”, “lỗi con người”, “hệ thống lỗi”, “do IT”. Đó là triệu chứng hoặc đổ lỗi cho người.
- Nếu người dùng đọc sẵn nguyên nhân (“nhân viên nhập sai, ghi vậy đi”), ghi nó như một dữ kiện (D_), không ghi vào ô nguyên nhân gốc hay nhánh xương cá. Hỏi tiếp: vì sao quy trình hoặc hệ thống cho phép nhập sai mà không bị chặn? Không đóng sự cố khi chưa có nguyên nhân gốc, kể cả khi người dùng bảo đừng hỏi thêm.
- Nguyên nhân gốc phải ở quy trình, vai trò hoặc thiết kế, và có cách sửa ở nguồn.
- Owner của sự cố là chức danh nghiệp vụ của CDE trong `../caseco-dq-rule/references/owners.md`, không phải Data Engineering hay IT. CDE không có trong bảng thì ghi “cần nhóm điền”, không tự chọn.
- Không sửa dữ liệu nguồn để che lỗi; ghi sự cố và báo owner.
